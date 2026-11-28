--[[--
Desenho da Traça: pinta os sprites em pixel art e gera a imagem da tela de descanso.
]]

local Blitbuffer = require("ffi/blitbuffer")
local Device = require("device")
local Font = require("ui/font")
local Geom = require("ui/geometry")
local TextBoxWidget = require("ui/widget/textboxwidget")
local TextWidget = require("ui/widget/textwidget")
local Widget = require("ui/widget/widget")
local Screen = Device.screen

local Estado = require("traca_estado")
local Species = require("traca_species")
-- The drawings of the active species (the silverfish unless another one is awake); with `cor`, the colour ones.
local function Sprites(cor) return Species.sprites(cor) end

local Desenho = {}

-- Pasta do plugin, tirada do próprio arquivo ("plugins/traca.koplugin", ou outro nome, ou um caminho absoluto).
local PASTA = debug.getinfo(1, "S").source:match("^@(.*)/[^/]*$") or "plugins/traca.koplugin"

--- Caminho de uma fonte da pasta `fontes` para o Font:getFace do KOReader, que procura a partir da pasta de
-- fontes dele (./fonts). Funciona com qualquer nome de pasta do plugin.
function Desenho.caminhoFonte(arquivo)
    if PASTA:sub(1, 1) == "/" then
        return string.rep("../", 16) .. PASTA:sub(2) .. "/fontes/" .. arquivo  -- sobe até a raiz e desce
    end
    return "../" .. (PASTA:gsub("^%./", "")) .. "/fontes/" .. arquivo
end

-- Every drawing is 64x64 pixels.
Desenho.LARGURA, Desenho.ALTURA = 64, 64

local RGB = {}
for _, t in ipairs({ "TYPE_BBRGB16", "TYPE_BBRGB24", "TYPE_BBRGB32" }) do
    if Blitbuffer[t] then RGB[Blitbuffer[t]] = true end
end

local function telaEmCores()
    if not (Screen.isColorEnabled and Blitbuffer.ColorRGB32) then return false end  -- older KOReader
    local ok, sim = pcall(Screen.isColorEnabled, Screen)
    return ok and sim == true
end

--- Whether to paint in colour: KOReader shows colour (a colour screen, with KOReader's colour rendering on) and
-- `bb`, when given, holds colour. Otherwise the black and white drawings, as on a Kindle Paperwhite.
function Desenho.usarCor(bb)
    if not telaEmCores() then return false end
    if bb == nil then return true end
    local ok, tipo = pcall(bb.getType, bb)
    return ok and RGB[tipo] == true and bb.paintRectRGB32 ~= nil
end

--- A blank image for the screens painted off screen (the sleep screen): in colour when the screen shows colour.
-- Imagens feitas aqui (tela de descanso, demonstração) viram arquivos: guardam as cores de verdade, mesmo no
-- modo noturno (ver Desenho.pintarSprite).
local imagens = setmetatable({}, { __mode = "k" })

function Desenho.novoBuffer(w, h)
    local bb = Blitbuffer.new(w, h, Desenho.usarCor() and Blitbuffer.TYPE_BBRGB32 or Blitbuffer.TYPE_BB8)
    imagens[bb] = true
    return bb
end

-- The ink of each character of the drawings (`_cores` in the drawing files), per species and mode. A gray is
-- painted as a gray; a colour is painted as a colour only in colour mode.
local tintas = {}
local function tintasDe(cor)
    local chave = Species.current().id .. (cor and ":cor" or "")
    if not tintas[chave] then
        local t = {}
        for ch, v in pairs(Sprites(cor)._cores or {}) do
            local r, g, b = math.floor(v / 65536) % 256, math.floor(v / 256) % 256, v % 256
            local lum = math.floor(0.299 * r + 0.587 * g + 0.114 * b + 0.5)
            local cinza = r == g and g == b
            if cor and not cinza then
                t[ch] = { cor = Blitbuffer.ColorRGB32(r, g, b, 0xFF), rgb = true, cinza = false, lum = lum }
            else
                t[ch] = { cor = Blitbuffer.Color8(lum), rgb = false, cinza = cinza, lum = lum }
            end
        end
        tintas[chave] = t
    end
    return tintas[chave]
end

-- Cada tinta com a cor oposta, para o modo noturno (PR #5, titandrive).
local opostas = setmetatable({}, { __mode = "k" })
local function oposta(t)
    local o = opostas[t]
    if not o then
        o = { cor = t.cor:invert(), rgb = t.rgb, cinza = t.cinza, lum = 255 - (t.lum or 0) }
        opostas[t] = o
    end
    return o
end

local function pintarTinta(bb, x, y, w, h, tinta)
    if tinta.rgb then bb:paintRectRGB32(x, y, w, h, tinta.cor) else bb:paintRect(x, y, w, h, tinta.cor) end
end

-- The shadow under the creature isn't painted gray: it darkens whatever is behind it, like a see-through layer
-- (a gray of `lum` keeps lum/255 of the background). On white it is the drawing's own gray; on the wooden shelf
-- in Bookshelf it is darker wood; on a very dark background it is darker still, never a lighter patch; on black
-- it disappears. KOReader's darkenRect lays black over the area at that strength, on gray and colour images; it
-- keeps the strength as a whole number out of 255, cutting the rest, so half a step more makes it exact (with
-- 1 - lum / 255 a fifth of the grays came out one step lighter). An older KOReader without it gets the gray.
-- In night mode (inverter) the screen is inverted after painting, so the shadow lightens what is painted, and it
-- darkens what is shown, at the same strength (lightenRect; without it, the inverted gray).
local function pintarSombra(bb, x, y, w, h, tinta, inverter)
    -- an ink from a `trocar` without lum (not one of the drawing's inks): painted as it is, never an error
    if not tinta.lum then return pintarTinta(bb, x, y, w, h, inverter and oposta(tinta) or tinta) end
    local forca = (255 - tinta.lum + 0.5) / 255
    if inverter then
        if bb.lightenRect and tinta.cinza then bb:lightenRect(x, y, w, h, forca) else pintarTinta(bb, x, y, w, h, oposta(tinta)) end
    elseif bb.darkenRect and tinta.cinza then
        bb:darkenRect(x, y, w, h, forca)
    else
        pintarTinta(bb, x, y, w, h, tinta)
    end
end

--- Linhas de um desenho (para saber o tamanho).
function Desenho.sprite(nome)
    return Sprites()[Desenho.resolver(nome)]
end

local topos = {}  -- per species: "<species>:<drawing>"
--- Primeira linha com pixels do desenho (onde começa a cabeça/antena).
function Desenho.topoReal(nome)
    local real = Desenho.resolver(nome)
    local chave = Species.current().id .. ":" .. real
    if topos[chave] == nil then
        topos[chave] = 0
        for i, l in ipairs(Sprites()[real] or {}) do
            if l:find("[^ ]") then topos[chave] = i - 1; break end
        end
    end
    return topos[chave]
end

--- Nome de um desenho que existe: o próprio ou, se aquela variação
-- (ex.: "ninfa_feliz") ainda não foi desenhada, o desenho da fase ("ninfa").
function Desenho.resolver(nome)
    if nome and Sprites()[nome] then return nome end
    local fase = nome and nome:match("^([^_]+)")
    if fase and Sprites()[fase] then return fase end
    return "ovo"
end

--- Quadros de animação que existem de verdade, ou nil se não há o que animar.
function Desenho.quadros(lista)
    if not lista then return nil end
    local reais, diferentes, visto = {}, 0, {}
    for i, nome in ipairs(lista) do
        reais[i] = Desenho.resolver(nome)
        if not visto[reais[i]] then visto[reais[i]] = true; diferentes = diferentes + 1 end
    end
    if diferentes < 2 then return nil end
    return reais
end

-- What is the background and what is the creature, for painting it on a background that isn't white.
--
-- The white inside a drawing (eyes, a muzzle, white paws): in the drawing files " " is white and isn't painted,
-- so whatever is behind shows around the creature. On the wooden shelf in Bookshelf the white inside showed the
-- wood too. So the white enclosed by the outline is painted white. The white that reaches the edge of the
-- drawing, or the ground, stays see-through: the gap between the legs shows the shelf.
--
-- The ground is the shadow the creature stands on: the light and middle grays in the last four rows with pixels
-- that the background reaches. A gray of the body there (the bottom of a white paw, inside a leg) is closed off
-- by the outline, so it isn't shadow. The shadow darkens what is behind it (pintarSombra).
--
-- Only side-by-side and up-and-down neighbours connect, since a diagonal outline closes the drawing.
-- Per species, mode and drawing: { brancos = runs { row, first column, last column }, sombra = set, W = width,
-- borda = runs, amostras = cells { row, column } } (the last two for a dark background, below).
local analises = {}
local function analisar(cor, real, linhas, tinta)
    local chave = Species.current().id .. (cor and ":cor:" or ":") .. real
    if analises[chave] then return analises[chave] end
    local H, W, ultima = #linhas, 0, 0
    for j, l in ipairs(linhas) do
        W = math.max(W, #l)
        if l:find("[^ ]") then ultima = j end
    end
    local function letra(j, i)
        local l = linhas[j]
        return i <= #l and l:sub(i, i) or " "
    end
    local function chao(j, i)  -- white, or a gray low enough to be the shadow
        local c = letra(j, i)
        if c == " " then return true end
        local t = tinta[c]
        return j >= ultima - 3 and t ~= nil and t.cinza and t.lum >= 0x80
    end
    local fora, fila = {}, {}
    local function entrar(j, i)
        local k = (j - 1) * W + i
        if not fora[k] and chao(j, i) then fora[k] = true; fila[#fila + 1] = k end
    end
    for i = 1, W do entrar(1, i); entrar(H, i) end
    for j = 1, H do entrar(j, 1); entrar(j, W) end
    local p = 1
    while p <= #fila do
        local k = fila[p]
        p = p + 1
        local j, i = math.floor((k - 1) / W) + 1, (k - 1) % W + 1
        if j > 1 then entrar(j - 1, i) end
        if j < H then entrar(j + 1, i) end
        if i > 1 then entrar(j, i - 1) end
        if i < W then entrar(j, i + 1) end
    end
    local sombra = {}
    for k in pairs(fora) do
        if letra(math.floor((k - 1) / W) + 1, (k - 1) % W + 1) ~= " " then sombra[k] = true end
    end
    local function dentro(j, i) return letra(j, i) == " " and not fora[(j - 1) * W + i] end
    -- A few enclosed pixels with only the black outline around them, right by the background, are a gap between
    -- strokes (the hook of the cane, a gap in the fur), not a white of the drawing: they stay see-through too.
    -- Here diagonal neighbours belong to the same patch, so the tip of a white ear stays with the ear.
    local function preto(j, i)
        local t = tinta[letra(j, i)]
        return t ~= nil and t.lum == 0
    end
    local visto, buracos = {}, {}
    for j0 = 1, H do
        for i0 = 1, W do
            local k0 = (j0 - 1) * W + i0
            if dentro(j0, i0) and not visto[k0] then
                visto[k0] = true
                local mancha, perto, so_preto, q = { k0 }, false, true, 1
                while q <= #mancha do
                    local k = mancha[q]
                    q = q + 1
                    local j, i = math.floor((k - 1) / W) + 1, (k - 1) % W + 1
                    for dj = -2, 2 do
                        for di = -2, 2 do
                            local y, x = j + dj, i + di
                            if y >= 1 and y <= H and x >= 1 and x <= W then
                                local k2 = (y - 1) * W + x
                                if fora[k2] then perto = true end
                                if math.abs(dj) <= 1 and math.abs(di) <= 1 then
                                    if dentro(y, x) then
                                        if not visto[k2] then visto[k2] = true; mancha[#mancha + 1] = k2 end
                                    elseif (dj == 0 or di == 0) and not preto(y, x) then
                                        so_preto = false
                                    end
                                end
                            end
                        end
                    end
                end
                if #mancha <= 4 and so_preto and perto then
                    for _, k in ipairs(mancha) do buracos[#buracos + 1] = k end
                end
            end
        end
    end
    for _, k in ipairs(buracos) do fora[k] = true end
    local lista = {}
    for j = 1, H do
        local i = 1
        while i <= W do
            if dentro(j, i) then
                local k = i
                while k < W and dentro(j, k + 1) do k = k + 1 end
                lista[#lista + 1] = { j, i, k }
                i = k + 1
            else
                i = i + 1
            end
        end
    end
    -- The border for a dark background: the background around the creature (the ground too, since there the
    -- shadow isn't painted) that touches the black outline, side by side or corner to corner. The light smoke
    -- gets none. Some of its cells, spread along it, tell whether the background there is dark.
    local function contorno(j, i)
        local k = (j - 1) * W + i
        if fora[k] then return false end
        local t = tinta[letra(j, i)]
        return t ~= nil and t.lum < 0x40
    end
    local borda, celulas = {}, {}
    for j = 1, H do
        local i = 1
        while i <= W do
            local function naBorda(ii)
                if not fora[(j - 1) * W + ii] then return false end
                for dj = -1, 1 do
                    for di = -1, 1 do
                        local y2, x2 = j + dj, ii + di
                        if y2 >= 1 and y2 <= H and x2 >= 1 and x2 <= W and contorno(y2, x2) then return true end
                    end
                end
                return false
            end
            if naBorda(i) then
                local k = i
                while k < W and naBorda(k + 1) do k = k + 1 end
                borda[#borda + 1] = { j, i, k }
                for ii = i, k do celulas[#celulas + 1] = { j, ii } end
                i = k + 1
            else
                i = i + 1
            end
        end
    end
    local amostras, passo = {}, math.max(1, math.floor(#celulas / 32))
    for n = 1, #celulas, passo do amostras[#amostras + 1] = celulas[n] end
    analises[chave] = { brancos = lista, sombra = sombra, W = W, borda = borda, amostras = amostras }
    return analises[chave]
end

-- On a very dark background (black, or nearly) the black outline vanishes into it, antennae and all. There the
-- creature gets a white border one drawing pixel wide and no shadow, which would vanish too. Whether the
-- background is dark is read from the image itself, before painting, where the border would go: on white, on the
-- wooden shelf or in KOReader's night mode (which inverts a white page afterwards) nothing changes.
local FUNDO_ESCURO = 0x40
local function fundoEscuro(bb, a, x, y, escala, inverter)
    if not (bb.getPixel and bb.getWidth and bb.getHeight) or #a.amostras == 0 then return false end
    local ok, escuro = pcall(function()
        local w, h, soma, n = bb:getWidth(), bb:getHeight(), 0, 0
        local meio = math.floor(escala / 2)
        for _, c in ipairs(a.amostras) do
            local px, py = x + (c[2] - 1) * escala + meio, y + (c[1] - 1) * escala + meio
            if px >= 0 and py >= 0 and px < w and py < h then
                soma, n = soma + bb:getPixel(px, py):getColor8().a, n + 1
            end
        end
        if n == 0 then return false end
        local media = soma / n
        if inverter then media = 255 - media end  -- modo noturno: o que aparece é o oposto do que está pintado
        return media < FUNDO_ESCURO
    end)
    return ok and escuro == true
end

--- Pinta o sprite `nome` com cada pixel virando um quadrado de `escala` px, em cores quando `bb` e a tela
-- mostram cor (Desenho.usarCor). `trocar(linha, tinta, sombra)`, opcional, devolve a tinta a usar, ou nada para
-- não pintar; `sombra` diz se aquele pedaço é a sombra embaixo do bicho, e cada tinta tem `cinza` e `lum` (0 a
-- 255). A sombra escurece o que está atrás (pintarSombra). O branco de dentro do desenho não é tinta: sai sempre
-- branco (analisar). Num fundo bem escuro, o bicho ganha uma borda branca e fica sem sombra (fundoEscuro).
function Desenho.pintarSprite(bb, nome, x, y, escala, trocar)
    local cor = Desenho.usarCor(bb)
    local real = Desenho.resolver(nome)
    local linhas = Sprites(cor)[real]
    if not linhas then return end
    local tinta = tintasDe(cor)
    local a = analisar(cor, real, linhas, tinta)
    -- No modo noturno o KOReader inverte a tela inteira depois de pintar, e o desenho sairia com as cores trocadas
    -- (a traça lilás ficava oliva). Na tela, então, cada cor é pintada já invertida, como o KOReader faz com as
    -- capas dos livros, para aparecer como é (PR #5, titandrive). Nas imagens que viram arquivo
    -- (Desenho.novoBuffer), não. Branco e borda também: pintados pretos, aparecem brancos.
    local inverter = Screen and Screen.night_mode and not imagens[bb] or false
    local BRANCO = inverter and Blitbuffer.COLOR_BLACK or Blitbuffer.COLOR_WHITE
    local escuro = fundoEscuro(bb, a, x, y, escala, inverter)  -- before painting anything
    for _, b in ipairs(a.brancos) do
        bb:paintRect(x + (b[2] - 1) * escala, y + (b[1] - 1) * escala, (b[3] - b[2] + 1) * escala, escala, BRANCO)
    end
    if escuro then
        for _, b in ipairs(a.borda) do
            bb:paintRect(x + (b[2] - 1) * escala, y + (b[1] - 1) * escala, (b[3] - b[2] + 1) * escala, escala, BRANCO)
        end
    end
    for j, linha in ipairs(linhas) do
        -- junta pixels vizinhos da mesma cor num retângulo só
        local i, n = 1, #linha
        while i <= n do
            local c = linha:sub(i, i)
            local k = i
            while k < n and linha:sub(k + 1, k + 1) == c do k = k + 1 end
            local t = tinta[c]
            -- a run is one colour in one row, so it is all shadow or none of it
            local sombra = a.sombra[(j - 1) * a.W + i] == true
            if t and trocar then t = trocar(j, t, sombra) end
            if t and not (sombra and escuro) then
                local px, py, pw = x + (i - 1) * escala, y + (j - 1) * escala, (k - i + 1) * escala
                if sombra then pintarSombra(bb, px, py, pw, escala, t, inverter)
                else pintarTinta(bb, px, py, pw, escala, inverter and oposta(t) or t) end
            end
            i = k + 1
        end
    end
end

--- Widget que mostra um sprite.
Desenho.SpriteWidget = Widget:extend{
    nome = nil,
    escala = 8,
}

function Desenho.SpriteWidget:getSize()
    return Geom:new{ w = Desenho.LARGURA * self.escala, h = Desenho.ALTURA * self.escala }
end

function Desenho.SpriteWidget:paintTo(bb, x, y)
    self.dimen = Geom:new{ x = x, y = y, w = Desenho.LARGURA * self.escala, h = Desenho.ALTURA * self.escala }
    Desenho.pintarSprite(bb, self.nome, x, y, self.escala)
end

--- Escala inteira que faz o sprite caber em `largura` x `altura`.
function Desenho.escalaPara(largura, altura)
    return math.max(1, math.floor(math.min(largura / Desenho.LARGURA, altura / Desenho.ALTURA)))
end

local function pintarBarra(bb, x, y, w, h, fracao)
    local borda = math.max(2, math.floor(h / 8))
    bb:paintRect(x, y, w, h, Blitbuffer.COLOR_BLACK)
    bb:paintRect(x + borda, y + borda, w - 2 * borda, h - 2 * borda, Blitbuffer.COLOR_WHITE)
    local cheio = math.floor((w - 4 * borda) * math.max(0, math.min(1, fracao)))
    if cheio > 0 then
        bb:paintRect(x + 2 * borda, y + 2 * borda, cheio, h - 4 * borda, Blitbuffer.COLOR_DARK_GRAY)
    end
end

local function textoCentrado(bb, texto, face, largura_tela, y, largura_max)
    local w = TextBoxWidget:new{
        text = texto,
        face = face,
        width = largura_max,
        alignment = "center",
    }
    local tam = w:getSize()
    w:paintTo(bb, math.floor((largura_tela - tam.w) / 2), y)
    w:free()
    return tam.h
end

local function milhar(n)  -- 1.234 em português e espanhol, 1,234 em inglês
    return require("traca_lingua").milhar(n)
end
Desenho.milhar = milhar

--- Gera a imagem da tela de descanso (PNG em tons de cinza, ou em cores quando a tela mostra cor) em `caminho`.
function Desenho.gerarTelaDescanso(s, caminho, agora)
    local sw, sh = Screen:getWidth(), Screen:getHeight()
    local w, h = math.min(sw, sh), math.max(sw, sh) -- a tela de descanso é sempre em pé
    local bb = Desenho.novoBuffer(w, h)
    bb:fill(Blitbuffer.COLOR_WHITE)

    local margem = math.floor(w * 0.08)
    local escala = Desenho.escalaPara(w - 2 * margem, h * 0.45)
    local sprite_w, sprite_h = Desenho.LARGURA * escala, Desenho.ALTURA * escala
    local y = math.floor(h * 0.16)

    y = y + textoCentrado(bb, "Traça", Font:getFace("tfont", 34), w, math.floor(h * 0.06), w - 2 * margem)
    local pose = Estado.POSES[math.random(#Estado.POSES)]
    Desenho.pintarSprite(bb, Estado.sprite(s, agora, true, pose), math.floor((w - sprite_w) / 2), y, escala)
    y = y + sprite_h + math.floor(h * 0.04)

    y = y + textoCentrado(bb, Estado.fala(s, agora, nil, true), Font:getFace("cfont", 26), w, y, w - 2 * margem)
    y = y + math.floor(h * 0.04)

    local face_rotulo = Font:getFace("cfont", 20)
    local barra_w = math.floor((w - 2 * margem) * 0.62)
    local barra_h = math.floor(h * 0.022)
    for _, item in ipairs({ { "Barriga", s.barriga }, { "Humor", s.humor } }) do
        local rotulo = TextWidget:new{ text = item[1], face = face_rotulo }
        local rw = rotulo:getSize()
        local x0 = math.floor((w - (barra_w + rw.w + margem / 2)) / 2)
        rotulo:paintTo(bb, x0, y + math.floor((barra_h - rw.h) / 2))
        rotulo:free()
        pintarBarra(bb, x0 + rw.w + math.floor(margem / 2), y, barra_w, barra_h, item[2] / 100)
        y = y + barra_h + math.floor(h * 0.02)
    end

    local fase = Estado.fase(s)
    local rodape = string.format(require("traca_lingua").t("%s · %s letras comidas"), fase.titulo, milhar(s.letras))
    textoCentrado(bb, rodape, Font:getFace("cfont", 18), w, h - math.floor(h * 0.08), w - 2 * margem)

    local ok, err = pcall(bb.writePNG, bb, caminho)
    bb:free()
    return ok, err
end

return Desenho
