--[[--
Integração com o Simple UI: um cartão da Traça na tela inicial e um botão de
ação rápida com a carinha dela. Usa a API pública do Simple UI para plugins
(moduleregistry e sui_quickactions); se o Simple UI não estiver instalado,
nada acontece.
]]

local Device = require("device")
local Font = require("ui/font")
local Geom = require("ui/geometry")
local GestureRange = require("ui/gesturerange")
local HorizontalGroup = require("ui/widget/horizontalgroup")
local HorizontalSpan = require("ui/widget/horizontalspan")
local InputContainer = require("ui/widget/container/inputcontainer")
local LeftContainer = require("ui/widget/container/leftcontainer")
local ProgressWidget = require("ui/widget/progresswidget")
local TextBoxWidget = require("ui/widget/textboxwidget")
local TextWidget = require("ui/widget/textwidget")
local UIManager = require("ui/uimanager")
local VerticalGroup = require("ui/widget/verticalgroup")
local VerticalSpan = require("ui/widget/verticalspan")
local Blitbuffer = require("ffi/blitbuffer")
local logger = require("logger")
local Widget = require("ui/widget/widget")
local Screen = Device.screen

local Desenho = require("traca_desenho")
local T = require("traca_lingua").t
local Estado = require("traca_estado")

local Integracao = {}

local MODULO_ID = "traca_cartao"
local ACAO_ID = "traca_abrir"

--- Ícone SVG da fase atual (ovo, ninfa, jovem, adulta ou anciã).
function Integracao.icone(traca)
    return traca.path .. "/icones/" .. Estado.fase(traca.estado).nome .. ".svg"
end

-- Cartão da tela inicial --------------------------------------------------------

-- Texto do balão: o pensamento dela (as mesmas falas da tela principal). Fica o mesmo até
-- ela comer, dormir/acordar ou passarem 20 minutos, para não trocar a cada redesenho da Home.
local TROCA_SEGUNDOS = 20 * 60
local MAX_LINHAS = 2        -- o balão do cartão é pequeno: no máximo 2 linhas
local TENTATIVAS = 12       -- quantas falas ela sorteia procurando uma que caiba (12 desde a Etapa 4 da voz:
                            -- as falas que combinam com ela são as variantes, um pouco mais longas)
local cartao_cache = {}

-- Em quantas linhas o texto quebra nessa fonte e largura (o próprio TextBoxWidget diz).
local function contarLinhas(texto, face, largura)
    local ok, n = pcall(function()
        local c = TextBoxWidget:new{ text = texto, face = face, width = largura, alignment = "center" }
        local n = c.vertical_string_list and #c.vertical_string_list or math.huge
        c:free()
        return n
    end)
    return ok and n or math.huge
end

-- linhas(texto): quantas linhas a fala ocupa no balão. Devolve o texto e as linhas.
local function textoDoCartao(traca, linhas)
    local s, agora = traca.estado, os.time()
    local e = Estado.expressao(s, agora)
    local marca = table.concat({ Estado.fase(s).nome, tostring(e == "dormindo" or e == "casulo"), s.paginas or 0 }, ":")
    if cartao_cache.texto and cartao_cache.marca == marca and agora - cartao_cache.t < TROCA_SEGUNDOS then
        -- a mesma fala, se ainda couber (num módulo mais estreito pode não caber: aí sorteia outra)
        local n = linhas(cartao_cache.texto)
        if n <= MAX_LINHAS then return cartao_cache.texto, n end
    end
    local texto, n = Estado.falaQueCabe(s, agora, linhas, MAX_LINHAS, TENTATIVAS)
    cartao_cache.texto, cartao_cache.marca, cartao_cache.t = texto, marca, agora
    return texto, n
end

local function fonte(tam_px)
    local fator = Screen:scaleBySize(1000) / 1000
    local ok, f = pcall(Font.getFace, Font, Desenho.caminhoFonte("Silkscreen-Regular.ttf"), tam_px / fator)
    if ok and f then return f end
    return Font:getFace("cfont", tam_px / fator)
end

-- Cartão: a Traça à esquerda e um balão de pixels (rabinho apontando para ela) à direita.
-- O cartão segue o Tiny Critter do Simple UI (modules/critter/module_critter.lua): a altura é a da escala do
-- módulo (o que a pessoa escolhe no Simple UI, vezes o fator de paisagem), o bicho ocupa no máximo 40% da
-- largura, e o balão tem uma largura fixa para aquela coluna, que não muda de uma fala para outra (o bicho não
-- pula de lugar). Num módulo de 1/2 ou 2/3 da linha o bicho diminui; num tão estreito que o balão não daria
-- para ler, fica só o bicho, no meio. Em 100%, na linha inteira, é o cartão de sempre.
local BICHO_FRACAO = 0.40      -- parte da largura que o bicho pode ocupar
local BALAO_FRACAO = 0.55      -- largura do balão numa linha larga, em fração da tela (vezes a escala)
local MIN_LETRAS = 24          -- o balão só aparece se couberem pelo menos estas letras nas suas 2 linhas

--- A escala do módulo no Simple UI (1 = 100%), com o fator de paisagem.
local function escalaDoModulo(ctx)
    local pfx = ctx and ctx.pfx or "simpleui_hs_"
    local ok, Config = pcall(require, "infra/sui_config")
    local e = ok and type(Config) == "table" and Config.getModuleScale and tonumber(Config.getModuleScale(MODULO_ID, pfx))
    return (e and e > 0 and e or 1) * (ctx and tonumber(ctx.landscape_factor) or 1)
end

--- Altura do cartão (a da linha): o lado do desenho em pixels inteiros, para ele sair nítido.
local function alturaDoCartao(escala)
    return math.max(1, math.floor(Screen:getHeight() * 0.16 * escala / Desenho.ALTURA)) * Desenho.ALTURA
end

local Cartao = Widget:extend{ traca = nil, largura = 0, ctx = nil }

function Cartao:init()
    local e = escalaDoModulo(self.ctx)
    self.u = math.max(2, math.floor(Screen:getWidth() / 618 * 3 * e + 0.5))   -- "pixel" do balão (3 pontos do Figma)
    self.altura = alturaDoCartao(e)
    -- o bicho: o maior tamanho em pixels inteiros que cabe na altura e em 40% da largura
    self.escala = math.max(1, math.floor(math.min(self.altura, math.floor(self.largura * BICHO_FRACAO)) / Desenho.ALTURA))
    self.lado = self.escala * Desenho.ALTURA
    -- o balão: o que sobra ao lado do bicho, até a largura de uma linha larga
    local u = self.u
    local livre = self.largura - self.lado - 6 * u        -- rabinho, folga e sombra
    self.bw = math.max(0, math.min(math.floor(Screen:getWidth() * BALAO_FRACAO * e), livre))
    self.pad = 4 * u
    self.faces = { fonte(5 * u), fonte(4 * u) }
    -- letras que cabem nas 2 linhas (largura média de uma letra da Silkscreen: 3/4 do tamanho)
    local function letras(tam) return math.floor((self.bw - 2 * self.pad) / (tam * 0.75)) * MAX_LINHAS end
    if letras(5 * u) >= MIN_LETRAS then self.face_min = 1
    elseif letras(4 * u) >= MIN_LETRAS then self.face_min = 2
    else
        -- estreito demais para o balão: só o bicho, que pode usar a largura toda
        self.bw = 0
        self.escala = math.max(1, math.floor(math.min(self.altura, self.largura) / Desenho.ALTURA))
        self.lado = self.escala * Desenho.ALTURA
    end
end

function Cartao:getSize()
    return Geom:new{ w = self.largura, h = self.altura }
end

function Cartao:paintTo(bb, x, y)
    self.dimen = Geom:new{ x = x, y = y, w = self.largura, h = self.altura }
    local s, agora = self.traca.estado, os.time()
    Estado.passarTempo(s, agora)
    if self.bw <= 0 then
        -- só o bicho, no meio, em pé no chão do cartão
        Desenho.pintarSprite(bb, Estado.sprite(s, agora), x + math.floor((self.largura - self.lado) / 2),
            y + self.altura - self.lado, self.escala)
        return
    end
    Desenho.pintarSprite(bb, Estado.sprite(s, agora), x, y + self.altura - self.lado, self.escala)

    local u, PRETO, BRANCO = self.u, Blitbuffer.COLOR_BLACK, Blitbuffer.COLOR_WHITE
    local bx = x + self.lado + 4 * u          -- começo do balão (o rabinho fica antes)
    local bw, pad = self.bw, self.pad
    -- texto: pensamento dela, centralizado no balão, em no máximo 2 linhas. Sorteia uma fala que caiba; se
    -- nenhuma couber, fonte um pouco menor e, por último, "…". O balão não muda de largura.
    local face = self.faces[self.face_min]
    local largura = bw - 2 * pad
    local ok, texto, n = pcall(textoDoCartao, self.traca, function(t) return contarLinhas(t, face, largura) end)
    if not ok then
        logger.warn("Traça: falha ao escolher o texto do cartão:", texto)
        texto, n = "…", 1
    end
    if (n or 0) > MAX_LINHAS and face == self.faces[1] then
        if contarLinhas(texto, self.faces[2], largura) <= MAX_LINHAS then face = self.faces[2] end
    end
    local bh = math.floor(self.altura * 0.62)
    local by = y + math.floor((self.altura - bh) / 2)
    local function r(rx, ry, rw, rh, cor) bb:paintRect(rx, ry, rw, rh, cor) end
    -- sombra, fundo e borda com cantos recortados
    r(bx + 3 * u, by + 2 * u, bw - 2 * u, bh, PRETO)
    r(bx + 2 * u, by + 3 * u, bw, bh - 2 * u, PRETO)
    r(bx + u, by + u, bw - 2 * u, bh - 2 * u, BRANCO)
    r(bx + u, by, bw - 2 * u, u, PRETO)
    r(bx + u, by + bh - u, bw - 2 * u, u, PRETO)
    r(bx, by + u, u, bh - 2 * u, PRETO)
    r(bx + bw - u, by + u, u, bh - 2 * u, PRETO)
    -- rabinho apontando para a Traça
    local ty = by + math.floor(bh / 2) - u
    r(bx, ty - u, u, 4 * u, BRANCO)
    r(bx - u, ty - u, u, u, PRETO)
    r(bx - 2 * u, ty, u, u, PRETO)
    r(bx - 3 * u, ty + u, u, u, PRETO)
    r(bx - 2 * u, ty + 2 * u, u, u, PRETO)
    r(bx - u, ty + 2 * u, u, u, PRETO)
    r(bx - u, ty, u, 2 * u, BRANCO)
    r(bx - 2 * u, ty + u, u, u, BRANCO)
    local caixa = TextBoxWidget:new{
        text = texto,
        face = face,
        width = largura,
        height = bh - 2 * pad,
        height_overflow_show_ellipsis = true,
        alignment = "center",
    }
    local th = caixa:getSize().h
    caixa:paintTo(bb, bx + pad, by + math.max(pad, math.floor((bh - th) / 2)))
    caixa:free()
end

-- Proteção: se o cartão falhar ao desenhar, a Home continua (o cartão fica em branco).
require("traca_guarda").padrao:envolver(Cartao, { "paintTo" })

local function criarModulo(traca)
    local M = {}
    M.id = MODULO_ID
    M.name = T"Traça"
    M.label = nil
    M.enabled_key = "traca_cartao_enabled"
    M.default_on = true

    function M.build(w, ctx)
        local ok, cartao = pcall(function()
            local c = Cartao:new{ traca = traca, largura = w, ctx = ctx }
            local ic = InputContainer:new{ dimen = Geom:new{ w = w, h = c.altura }, c }
            ic.ges_events = {
                TapTraca = { GestureRange:new{ ges = "tap", range = function() return c.dimen end } },
            }
            function ic:onTapTraca()
                traca:onMostrarTraca()
                return true
            end
            return ic
        end)
        if not ok then
            logger.warn("Traça: falha ao montar o cartão do Simple UI:", cartao)
            return nil
        end
        return cartao
    end

    function M.getHeight(ctx)
        return alturaDoCartao(escalaDoModulo(ctx))
    end

    function M.getMenuItems(_ctx_menu)
        return nil
    end

    return M
end

-- Registro ------------------------------------------------------------------------

-- O botão do Simple UI (ação rápida, que também pode virar aba da barra). true se registrou.
local function registrarBotao(traca)
    local ok_qa, QA = pcall(require, "features/sui_quickactions")
    if not (ok_qa and type(QA) == "table" and QA.register) then return false end
    local ok, err = pcall(QA.register, {
        id = ACAO_ID,
        label = T"Traça",
        icon = traca.path .. "/icones/ovo.svg",
        get_icon = function() return Integracao.icone(traca) end,
        is_in_place = true,
        is_async_in_place = true,
        execute = function(_ctx) traca:onMostrarTraca() end,
    })
    if not ok then logger.warn("Traça: falha ao registrar o botão no Simple UI:", err) end
    return ok
end

function Integracao.registrar(traca)
    local ok_reg, Registry = pcall(require, "modules/moduleregistry")
    if ok_reg and type(Registry) == "table" and Registry.register then
        local ok, err = pcall(Registry.register, criarModulo(traca))
        if not ok then logger.warn("Traça: falha ao registrar o cartão no Simple UI:", err) end
    end

    -- O botão entra já agora, e não no próximo tique (2.0.1): ao iniciar, o Simple UI apaga da barra de abas toda
    -- ação que ainda não foi registrada (QA.sanitizeQASlots) e grava a barra sem ela. Os plugins iniciam em ordem
    -- alfabética da pasta (silverfish.koplugin antes de simpleui.koplugin): registrado aqui, o botão já existe
    -- quando o Simple UI confere a barra, e a aba não some mais a cada reinício. Registrar de novo é inofensivo.
    if not registrarBotao(traca) then
        -- o Simple UI ainda não está ao alcance: tenta de novo quando tudo tiver carregado
        UIManager:nextTick(function() registrarBotao(traca) end)
    end
end

return Integracao
