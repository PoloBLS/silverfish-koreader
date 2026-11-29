--[[--
Silverfish loads its own files, and only its own (2.0.2).

Many of its modules are loaded only when first needed (`pcall(require, "traca_influencias")` deep inside a line).
KOReader resolves those through one search path shared by every plugin, and it keeps what it has loaded until it
restarts. So a 2.0.1 on a Kobo (29/11/2026) ran a new `traca_estado.lua` with an old `traca_influencias.lua` and
tripped on every screen. Four ways to get there, all handled here:

1. another file with the same name earlier in the search path (an old copy, a stray file in KOReader's folder):
   a loader of our own, tried before the search path, serves our module names from this plugin's folder only;
2. two Silverfish folders in `plugins/`: the newest version runs, the others never start (KOReader is asked not to
   create them) and the reader is told which folder to delete;
3. an update while KOReader is open (Storefront's "Restart later", a copy over USB with KOReader running): the
   sizes of our files are taken when KOReader starts; a file that changed since is not loaded into the running
   session (what is loaded stays as it is) and the reader is asked to restart;
4. an update that did not finish, or a folder copied over an older one: the release carries `traca_arquivos.lua`,
   every file with its size (written by `traca/ferramentas/empacotar_versao.sh`); a file missing or of another size
   at start asks the reader to install Silverfish again.

Pure Lua apart from `libs/libkoreader-lfs` and `pluginloader`, both optional (tests run without them).
main.lua runs this with dofile, before any `require` of ours, and gets back:
  { raiz, versao, desligar (this copy must not run), outras (copies turned off), faltando (files that don't match),
    mudou (set when a file changed after start), ao_mudar (callback main.lua sets) }
]]

local NOSSOS = { "^traca_", "^gato_banco%." }  -- traca_*.lua, traca_banco/*.lua and gato_banco/*.lua

local function nosso(nome)
    for _, p in ipairs(NOSSOS) do if nome:find(p) then return true end end
    return false
end

local okL, lfs = pcall(require, "libs/libkoreader-lfs")
if not okL then lfs = nil end

local function tamanho(caminho)
    if lfs then return lfs.attributes(caminho, "size") end
    local f = io.open(caminho, "rb")
    if not f then return nil end
    local t = f:seek("end")
    f:close()
    return t
end

local function existe(caminho)
    if lfs then return lfs.attributes(caminho, "mode") == "file" end
    local f = io.open(caminho, "rb")
    if f then f:close() end
    return f ~= nil
end

-- "2.0.10" > "2.0.9"; a copy without a number is the oldest
local function partes(v)
    local t = {}
    for n in tostring(v or "0"):gmatch("%d+") do t[#t + 1] = tonumber(n) end
    return t
end
local function maisNova(a, b)
    local x, y = partes(a), partes(b)
    for i = 1, math.max(#x, #y) do
        if (x[i] or 0) ~= (y[i] or 0) then return (x[i] or 0) > (y[i] or 0) end
    end
    return false
end

-- the version of a Silverfish folder, read as text (never run: it may be anything)
local function versaoDe(raiz)
    for _, arq in ipairs({ "traca_versao.lua", "_meta.lua" }) do
        local f = io.open(raiz .. "/" .. arq, "rb")
        if f then
            local txt = f:read("*a")
            f:close()
            local v = txt:match('numero%s*=%s*"([^"]+)"') or txt:match('version%s*=%s*"([^"]+)"')
            if v then return v end
        end
    end
    return "0"
end

-- the same folder, by inode where lfs can tell (a relative and an absolute path to the same place)
local function mesmaPasta(a, b)
    if a == b then return true end
    if lfs then
        local ia, ib = lfs.attributes(a), lfs.attributes(b)
        if ia and ib and ia.ino and ia.ino ~= 0 then return ia.ino == ib.ino and ia.dev == ib.dev end
    end
    return false
end

-- other Silverfish folders where KOReader looks for plugins: next to this one, and in its extra plugin paths
local function outrasCopias(raiz)
    local achadas = {}
    if not lfs then return achadas end
    local lugares = { raiz:match("^(.*)/[^/]+$") or "." }
    local g = rawget(_G, "G_reader_settings")
    local extras = g and g.readSetting and g:readSetting("extra_plugin_paths")
    for _, p in ipairs(type(extras) == "table" and extras or {}) do lugares[#lugares + 1] = (tostring(p):gsub("/+$", "")) end
    for _, lugar in ipairs(lugares) do
        local ok, iter, dir = pcall(lfs.dir, lugar)
        if ok and iter then
            for entrada in iter, dir do
                local pasta = lugar .. "/" .. entrada
                if entrada:sub(-9) == ".koplugin" and lfs.attributes(pasta, "mode") == "directory"
                        and existe(pasta .. "/traca_estado.lua") and not mesmaPasta(pasta, raiz) then
                    local repetida = false
                    for _, a in ipairs(achadas) do if mesmaPasta(a.pasta, pasta) then repetida = true end end
                    if not repetida then achadas[#achadas + 1] = { pasta = pasta, versao = versaoDe(pasta) } end
                end
            end
        end
    end
    return achadas
end

return function(raiz)
    raiz = raiz or "."
    local C = { raiz = raiz, versao = versaoDe(raiz), outras = {}, faltando = {} }

    -- 2. other copies: the newest runs (a tie goes to the first path, so exactly one runs)
    for _, o in ipairs(outrasCopias(raiz)) do
        if maisNova(o.versao, C.versao) or (o.versao == C.versao and o.pasta < raiz) then
            C.desligar = true
        else
            C.outras[#C.outras + 1] = o
        end
    end
    if C.desligar then return C end
    if #C.outras > 0 then
        local okP, PL = pcall(require, "pluginloader")
        if okP and type(PL) == "table" and PL.createPluginInstance and not PL.traca_original then
            PL.traca_original = PL.createPluginInstance
            PL.traca_desligadas = {}
            PL.createPluginInstance = function(self, plugin, attr)
                local caminho = type(plugin) == "table" and plugin.path
                for _, pasta in ipairs(PL.traca_desligadas) do
                    if caminho and mesmaPasta(caminho, pasta) then
                        return nil, "an older copy of Silverfish, turned off by " .. raiz
                    end
                end
                return PL.traca_original(self, plugin, attr)
            end
        end
        if okP and type(PL) == "table" and PL.traca_desligadas then
            for _, o in ipairs(C.outras) do PL.traca_desligadas[#PL.traca_desligadas + 1] = o.pasta end
        end
    end

    -- 4. the release's list of files: what is missing or of another size now, at start
    local okA, lista = pcall(dofile, raiz .. "/traca_arquivos.lua")
    local manifesto = okA and type(lista) == "table" and lista or nil
    if manifesto then
        for rel, t in pairs(manifesto) do
            if tamanho(raiz .. "/" .. rel) ~= t then C.faltando[#C.faltando + 1] = rel end
        end
        table.sort(C.faltando)
    end
    -- 3. the sizes as they are now, at start (not the list's: a file already wrong at start still loads, and the
    -- reader is told to reinstall), to notice a file that changes while KOReader is open
    local inicio = {}
    local function foto(rel) inicio[rel] = tamanho(raiz .. "/" .. rel) or false end
    if manifesto then
        for rel in pairs(manifesto) do foto(rel) end
    elseif lfs then
        for _, sub in ipairs({ "", "traca_banco/", "gato_banco/" }) do
            local ok, iter, dir = pcall(lfs.dir, raiz .. "/" .. sub)
            if ok and iter then
                for e in iter, dir do if e:sub(-4) == ".lua" then foto(sub .. e) end end
            end
        end
    end
    local function tamanhoNoInicio(rel)
        if inicio[rel] == nil then foto(rel) end  -- no list and no lfs (tests): from the first time it is loaded
        return inicio[rel]
    end

    -- 1. our loader, before KOReader's search path; whatever another copy loaded under our names is forgotten
    local function carregar(nome)
        if not nosso(nome) then return nil end
        local rel = nome:gsub("%.", "/") .. ".lua"
        local caminho = raiz .. "/" .. rel
        if not existe(caminho) then return "\n\tno file '" .. caminho .. "' (Silverfish)" end
        local antes = tamanhoNoInicio(rel)
        if antes and tamanho(caminho) ~= antes then
            if not C.mudou then
                C.mudou = rel
                if C.ao_mudar then pcall(C.ao_mudar, rel) end
            end
            -- a loader that fails, not a "not found": otherwise the search path would find the same changed file
            local msg = "'" .. caminho .. "' changed after KOReader started (Silverfish waits for a restart)"
            return function() error(msg, 0) end
        end
        local f, err = loadfile(caminho)
        if not f then error(err, 0) end
        return f
    end
    local loaders = package.loaders or package.searchers
    for i = #loaders, 1, -1 do if loaders[i] == rawget(_G, "traca_carregador_ativo") then table.remove(loaders, i) end end
    table.insert(loaders, 2, carregar)
    rawset(_G, "traca_carregador_ativo", carregar)
    for nome in pairs(package.loaded) do
        if type(nome) == "string" and nosso(nome) then package.loaded[nome] = nil end
    end
    return C
end
