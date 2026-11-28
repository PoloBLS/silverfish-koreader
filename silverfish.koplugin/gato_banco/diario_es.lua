--[[--
The Ash Cat's diary bank, NOTAS DEL SÓTANO (Spanish), adapted from gato_banco/diario_pt.lua (the original):
batches 5b-1, 5b-2 and 5b-3 (traca/cartoes/rascunhos/cat/choices-5b1.md, choices-5b2.md, choices-5b3.md).
Same format as traca_banco/diario_pt.lua; what goes by stage has filhote, adulto and velho.
]]

local B = { dia = {}, inicio = {}, fim = {}, obsessao = {}, lembranca = {} }

-- The reading day (5b-1)
B.dia.magro = { "{n} páginas de “{livro}”. Un pedazo pequeño. Igual es un pedazo.", "{n} páginas de “{livro}”, guardadas en el pañuelo." }
B.dia.normal = { "{n} páginas de “{livro}” archivadas.", "“{livro}” entregó {n} páginas hoy.", "Hoy: “{livro}”, {n} páginas, nada de humo." }
B.dia.banquete = { "{n} páginas de “{livro}”. Voy a necesitar otra pared.", "Llevé {n} páginas de “{livro}” al sótano." }
B.dia.enorme = { "{n} páginas. No leíste “{livro}”, lo contrabandeaste.", "{n} páginas de “{livro}”. Nadie guarda tanto. Lo guardamos." }
B.dia.dois_livros = { "{n} páginas, repartidas entre “{livro}” y “{livro2}”. Dos escondites.", "{n} páginas. “{livro}” se quedó con la mayoría. “{livro2}”, con el resto." }
B.dia.horario = { madrugada = { "Casi todo después de medianoche. Menos ojos." }, manha = { "Todo antes del almuerzo. Nada que esconder." }, noite = { "Luz baja, páginas pasando." } }
B.dia.fala = { filhote = { "{nome} dijo “{fala}”. Me lo aprendí." }, adulto = { "{nome} dijo “{fala}”. Lo archivé como prueba." }, velho = { "“{fala}”, dijo {nome}. Se lo voy a enseñar a un gatito." } }
B.dia.novo = { "Conocí a {nome}. Revisando las salidas.", "Apareció {nome}. Problemas, probablemente." }
B.dia.novos2 = { "Aparecieron {nome} y {nome2}. Alguien ahí esconde algo." }
B.dia.evento = {
    morte = { "Alguien murió. Guardé la última página." },
    casamento = { "Hubo boda. Promesas archivadas, para revisar después." },
    viagem = { "Gente yendo y viniendo todo el día. Demasiadas salidas." },
    carta = { "Alguien escribió lo que no debía. Lo guardé." },
    tempestade = { "Tormenta todo el día. Buen disfraz." },
    doenca = { "Alguien en cama todo el día. Me quedé de guardia." },
    festa = { "Hubo baile. Todos mirando, nadie vigilando." },
    briga = { "Hubo pelea. Las paredes oyen; hoy oyeron bastante." },
    fuga = { "Alguien huyó. Buena salida." },
    crime = { "Sangre y preguntas. Me gustan las preguntas." },
}
B.dia.tema = { "Carpeta del día: {tema}.", "Otra vez {tema}. Alguien sigue poniendo eso ahí." }
B.dia.pesado = { "Página que deja hollín." }
B.dia.leve = { "Un día suave de papel. Desconfío." }
B.dia.fecho = { filhote = { "Se lo voy a contar a la abuela en sueños.", "" }, adulto = { "Puerta cerrada.", "" }, velho = { "Otra noche guardada.", "" } }
B.dia.fecho_escuro = { filhote = { "Dormí con una oreja levantada.", "" }, adulto = { "Dormí encima del libro. Por si acaso.", "" }, velho = { "Hay páginas que preferiría no guardar. Las guardo igual.", "" } }
B.dia.fecho_leve = { filhote = { "Ronroneé en sueños. No lo cuentes.", "" }, adulto = { "Noche tranquila. No me fío.", "" }, velho = { "Por noches así guardamos los libros.", "" } }

-- Start and end of a book, the obsession (5b-2)
B.inicio.generico = { "Llegó “{livro}”. Nadie vino detrás. Perfecto.", "“{livro}”. Olí el lomo primero. Manía vieja.", "Empezamos “{livro}”. Yo me quedo con las notas al pie." }
B.inicio.autor = { "{autor}, mucho gusto. No te voy a quitar el ojo de encima." }
B.inicio.mesmo_autor = { "De vuelta a {autor}. Misma letra, páginas nuevas." }
B.inicio.largou = { "Dejamos “{anterior}” a la mitad. Regla 1, cómplice. Regla 1." }
B.inicio.relendo = { "Releyendo “{livro}”. Bien. Una página guardada dos veces está más segura." }
B.fim.abertura = { "Última página de “{livro}”. Guardada.", "“{livro}” pasó. Entero." }
B.fim.nome = { "Archivado como: {nome}." }
B.fim.protagonista = { filhote = { "Quiero ser como {nome} cuando sea grande. Tal vez." }, adulto = { "{nome} se va a quedar conmigo un tiempo. Bajo el piso." }, velho = { "{nome} me recordó a la abuela." } }
B.fim.mais_escuro = { "Hizo que “{outro}” pareciera un picnic." }
B.fim.mais_leve = { "Después de “{outro}”, este me dejó dormir." }
B.fim.serie = { "{ordinal} libro seguido {de_tema}. Veo un patrón. Ellos también podrían verlo." }
B.fim.traco = {
    amarga = { "Este libro se llevó un poco de esperanza. La voy a recuperar." },
    otimista = { "Salí creyendo que los libros ganan. Otra vez." },
    medrosa = { "Voy a dormir con la luz encendida unos días." },
    corajosa = { "Este libro me dio un pelaje más grueso." },
    cinica = { "Ahora confío menos en el narrador. Y en el autor." },
    romantica = { "Se me ablandó el corazón. No lo cuentes." },
    popular = { "Me gustó. Estoy investigando por qué." },
    erudita = { "Salí con olor a edición antigua." },
}
B.fim.nota = { filhote = { "{n} patitas de 5." }, adulto = { "{n} ladrillos sueltos de 5." }, velho = { "{n} brasas de 5." } }
B.obsessao.nova = { "No dejo de pensar {tema}. Alguien plantó esto." }
B.obsessao.troca = { "Adentro, {agora_s}. Afuera, {antes_s}. Sin ruido, como contrabando." }

-- Memories (5b-3); the mood ones (sombrio_desde…) are switched off in traca_lembrancas.lua
B.lembranca.autor = { "{autor} otra vez: el {n}.º libro. Ya sabemos dónde esconde {autor} las puertas." }
B.lembranca.aniversario = { "Hace un año terminamos “{livro}”. Todavía me sé mi pedazo." }
B.lembranca.personagem = { "{nome} otra vez… tengo una carpeta sobre este personaje desde “{livro}”." }
B.lembranca.recorde_longo = { "Nunca cargué nada tan grande como “{livro}”. Mi espalda lo confirma." }
B.lembranca.recorde_rapido = { "“{livro}” fue el más rápido de todos. Fuga limpia." }
B.lembranca.serie_tema = { "Otro libro {de_tema}: {n} seguidos. ¿Qué estás buscando, cómplice?" }

-- More since 07/11/2026 (parity with the silverfish, phase 3): gato_banco/diario_mais_es.lua, written by hand,
-- is appended to the lists above.
do
    local function juntar(a, b)
        for k, v in pairs(b) do
            if type(v) == "table" and type(a[k]) == "table" then
                if type(v[1]) == "string" then
                    for _, x in ipairs(v) do a[k][#a[k] + 1] = x end
                else
                    juntar(a[k], v)
                end
            elseif a[k] == nil then
                a[k] = v
            end
        end
    end
    local ok, M = pcall(require, "gato_banco.diario_mais_es")
    if ok and type(M) == "table" then juntar(B, M) end
end

return B
