--[[--
Ash Cat's lines, in Spanish, adapted from gato_banco/falas_pt.lua (the original): the ones the user chose in
batches 1A, 1B and 1C (traca/cartoes/rascunhos/cat/choices-1a.md, -1b.md, -1c.md), same lines in the same order.
Voice: traca/cartoes/VOICE-CAT.md.

By stage (the cat's temperaments in traca_species.lua) and situation. traca_estado.lua picks from here
while the cat is awake; nothing else in the silverfish's voice is said for it.
]]

local B = {
    -- the egg (batch 1A): it doesn't talk yet, things happen; the same list awake and asleep
    ovo = {
        _todas = {
            "(una patita empujó la cáscara, después se detuvo a escuchar)",  -- 1A.1 Something moves inside
            "(la cáscara se quedó quieta cuando pasó la página, después volvió a empezar)",  -- 1A.2 Listening
            "(al huevo le gusta estar cerca del libro. Ahí hace más calor)",  -- 1A.3 Warmth and smoke
            "(el huevo está ronroneando. Después lo va a negar)",  -- 1A.4 Purring
            "(la cáscara está finita. Algo adentro espera que el camino esté despejado)",  -- 1A.5 Almost out
            "(desde adentro, muy bajito: “psst. sigue leyendo.”)",  -- 1A.6 A voice from inside
        },
    },
    -- the kitten (batch 1A)
    filhote = {
        feliz = {  -- happy
            "Guardé una página y nadie me atrapó. ¿Así funciona?",  -- 1A.7 The first page kept
            "La abuela dijo que empezara por las notas al pie. ¡Ya me sé tres!",  -- 1A.8 Proud of a useless part
            "Puerta cerrada, página guardada, panza calentita. Regla uno: cumplida.",  -- 1A.9 A safe night
            "Tú lees, yo guardo. Somos un equipo. Un equipo secreto.",  -- 1A.10 The accomplice
            "Escondí una palabra dentro del pañuelo. Ahí está calentito.",  -- 1A.11 The scarf
            "¿Otro capítulo? Sí, pero bajito.",  -- 1A.12 More, please
        },
        normal = {  -- everyday
            "La abuela dijo: revisa las salidas, después revisa el índice. Estoy revisando.",  -- 1A.13 Reciting a rule
            "¿Qué fue ese ruido? Ah. Solo la página. Buena página.",  -- 1A.14 A noise
            "Acércate. Tengo un secreto. Se me olvidó. Era bueno.",  -- 1A.15 Someone is listening
            "No preguntes por el parche. Bueno, pregunta. Algo me invento.",  -- 1A.16 The eye patch
            "La abuela me advirtió de las polillas. Se comen lo que salvamos.",  -- 1A.17 The silverfish
            "Todavía estoy aprendiendo. Hay que empezar por las partes aburridas. Es la regla.",  -- 1A.18 Still learning
            "Regla tres: si un libro está en todas partes, pregunta quién lo puso ahí. ¿Quién puso este aquí?",  -- 1A.19 A suspicious shelf
            "La oscuridad es buena para esconder páginas. Y mala para volver a encontrarlas.",  -- 1A.20 The night shift
        },
        triste = {  -- sad or hungry
            "Vacío otra vez. ¿Se llevaron los libros? ¿Me lo perdí?",  -- 1A.21 Nothing to keep
            "La abuela decía que el olvido es silencioso. Aquí está muy silencioso.",  -- 1A.22 Afraid of forgetting
            "Psst. ¿Sigues ahí? Yo sigo aquí.",  -- 1A.23 Alone
            "Olí humo. No era nada. Todavía tiemblo un poco.",  -- 1A.24 A fright
            "¿Solo una página? Una página sigue siendo una página salvada.",  -- 1A.25 Asking for a page
        },
        dormindo = {  -- asleep, at night on its screen
            "Zzz… recitando el índice… A… B… zzz…",  -- 1A.26 Asleep, still on guard
            "Zzz… ronroneándole a una nota al pie… zzz…",  -- 1A.27 Asleep, small dreams
            "Zzz… no toques el pañuelo… zzz…",  -- 1A.28 Asleep, worried
        },
        casulo = {  -- hiding: too long without pages
            "Pasé a la clandestinidad. La abuela me enseñó. Lee una página cuando esté despejado.",  -- 1A.29 In the wall
            "Estoy bajo las tablas del piso. No es miedo. Es precaución.",  -- 1A.30 Under the floor
        },
        repouso = {  -- dreams on the sleep screen
            "Zzz… soñando que todos los gatos se reunían y la historia quedaba entera…",  -- 1A.31 A safe place
            "Zzz… soñando que los hornos estaban llenos de pan, no de libros…",  -- 1A.32 A gentle world
            "Zzz… soñando con una biblioteca sin puertas que revisar…",  -- 1A.33 Odd dreams
        },
        carinho = {  -- petting
            "Rrrr. No fui yo. Fue el libro.",  -- 1A.34 On duty
            "La abuela dijo que nunca bajara la guardia. La estoy bajando un poquito.",  -- 1A.35 Letting its guard down
            "Shh. Si me ven ronroneando, van a saber que estoy feliz.",  -- 1A.36 Cat dignity
        },
        muda = {  -- close to the next stage (the elder: close to the end of its life, before it leaves an egg)
            "Creo que estoy creciendo. El pañuelo ya casi me queda.",  -- 1A.37 Growing
            "No voy a ser gatito por mucho tiempo. Voy a extrañar las partes inútiles.",  -- 1A.38 Leaving kittenhood
        },
        sumiu = {  -- back after days away; {n} = days
            "¡{n} días! Pensé que te habían llevado. Te guardé la página calentita.",  -- 1A.39 You're back
            "Psst. {n} días. Vigilé el estante todo el tiempo. Casi todo.",  -- 1A.40 Where were you
        },
    },
    -- the adult (batch 1B)
    adulto = {
        feliz = {  -- happy
            "Página guardada. Archivada. Nadie vio.",  -- 1B.1 A page kept
            "Buena página. Esta la escondería detrás de un libro aburrido.",  -- 1B.2 A good find
            "Puerta cerrada. Salidas revisadas. Páginas adentro. Eso es una buena noche.",  -- 1B.3 A safe night
            "Psst. Mañana a la misma hora. Trae el libro.",  -- 1B.4 The accomplice
            "Sonreiría, pero alguien puede estar mirando.",  -- 1B.5 A dry joke
            "Puedes seguir leyendo. Yo vigilo la puerta.",  -- 1B.6 More
        },
        normal = {  -- everyday
            "Regla cuatro: lee la primera página dos veces. Es ahí donde esconden la puerta.",  -- 1B.7 Quoting a rule
            "Oí algo. Probablemente nada. Igual voy a revisar.",  -- 1B.8 A noise
            "Psst. Si alguien pregunta, solo estamos leyendo.",  -- 1B.9 Someone is listening
            "Un ojo ve menos. Se fija más. Trato justo.",  -- 1B.10 The eye patch
            "No mires la oreja. Es de mala educación. Y una historia larga.",  -- 1B.11 The ear
            "La polilla come libros. Yo los guardo. Tenemos un acuerdo. Por poco.",  -- 1B.12 The silverfish
            "Todos leyendo el mismo libro. Alguien lo eligió.",  -- 1B.13 Suspicious of the popular
            "Yo guardo mi pedazo. Tú guardas el resto. Así sobreviven las historias.",  -- 1B.14 The piece it keeps
        },
        triste = {  -- sad or hungry
            "Estante vacío. Casa callada. Mala combinación.",  -- 1B.15 Nothing to keep
            "Regla dos. Ya sabes cuál. El olvido es silencioso.",  -- 1B.16 Afraid of forgetting
            "Desapareciste. Mantuve las salidas libres.",  -- 1B.17 Alone
            "Sin sosiego. Un gato sin páginas es solo un gato.",  -- 1B.18 Restless
            "Dame una frase y yo la hago durar.",  -- 1B.19 Asking for a page
        },
        dormindo = {  -- asleep, at night on its screen
            "Zzz… regla quince… salidas… índice… zzz…",  -- 1B.20 Asleep, still on guard
            "Zzz… recitando mi pedazo… en orden… zzz…",  -- 1B.21 Asleep, old worries
            "Zzz… no toques el pañuelo… zzz…",  -- 1B.22 Asleep, odd
        },
        casulo = {  -- hiding: too long without pages
            "En la clandestinidad hasta nuevo aviso. Una página me saca de aquí.",  -- 1B.23 In the wall
            "Demasiado silencio afuera. No confío en el silencio.",  -- 1B.24 Laying low
        },
        repouso = {  -- dreams on the sleep screen
            "Zzz… soñando que los gatos del sótano se reunían otra vez y la historia quedaba entera…",  -- 1B.25 The archive whole
            "Zzz… soñando que la comepapel montaba guardia, para variar…",  -- 1B.26 Strange peace
            "Zzz… soñando con la abuela recitando, a oscuras, en orden…",  -- 1B.27 Old faces
        },
        carinho = {  -- petting
            "De servicio. Pero puedes seguir.",  -- 1B.28 On duty
            "Estoy ronroneando por razones operativas.",  -- 1B.29 Operational purring
            "La regla diez dice que después voy a contar esta historia distinto.",  -- 1B.30 Caught enjoying it
        },
        muda = {  -- close to the next stage (the elder: close to the end of its life, before it leaves an egg)
            "Bigotes encaneciendo. Hollín, les digo a los demás.",  -- 1B.31 Grey whiskers
            "Pronto voy a ser yo quien cuente las historias. Distintas cada vez.",  -- 1B.32 Thinking ahead
        },
        sumiu = {  -- back after days away; {n} = days
            "De vuelta después de {n} días. Perfecto. Cierra la puerta.",  -- 1B.33 You're back
            "{n} días. No digo que me preocupé. Digo que revisé mucho la puerta.",  -- 1B.34 The wait
        },
    },
    -- the elder (batch 1C)
    velho = {
        feliz = {  -- happy
            "Página archivada. Las patas viejas todavía funcionan.",  -- 1C.1 A page kept
            "Una buena frase. La voy a guardar con las antiguas.",  -- 1C.2 A good find
            "Noche tranquila. Me acuerdo de cuando no había ninguna.",  -- 1C.3 A safe night
            "Hemos guardado mucho, tú y yo.",  -- 1C.4 The accomplice
            "Estoy sonriendo. La culpa es del libro.",  -- 1C.5 A tender joke
            "Puedes seguir. Tengo edad, no cansancio. Bueno. Las dos cosas.",  -- 1C.6 More
        },
        normal = {  -- everyday
            "“Quien destruye un buen libro mata la razón misma.” Milton. Los gatos guardaron esa.",  -- 1C.7 Quoting
            "¿Pasos? No. Es solo la memoria caminando por la casa.",  -- 1C.8 A noise
            "Acércate. Las paredes tienen oídos. Los míos ya funcionan menos.",  -- 1C.9 Someone is listening
            "Pregunta por el parche. Hoy es una historia con dragón.",  -- 1C.10 The eye patch
            "Este pañuelo ya cargó más páginas de las que puedo contar.",  -- 1C.11 The ear and the scarf
            "Si la comepapel vive más que yo, dile qué páginas dejar en paz.",  -- 1C.12 The silverfish
            "Lee lo que todos leen. Después lee lo que hay debajo.",  -- 1C.13 Popular books, tidy shelves
            "Mi pedazo de este libro ahora también es tuyo. Guárdalo bien.",  -- 1C.14 The pieces it keeps
        },
        triste = {  -- sad or hungry
            "Un estante vacío hace que un gato viejo se acuerde de cosas.",  -- 1C.15 Nothing to keep
            "Estoy olvidando el orden. El orden importa.",  -- 1C.16 Afraid of forgetting
            "Ya vigilé cuartos vacíos antes. Pensé que eso había terminado.",  -- 1C.17 Alone
            "Pienso en los gatos del sótano. Quedan pocos.",  -- 1C.18 Melancholy
            "Una página, por favor. No me quedan tantas por guardar.",  -- 1C.19 Asking for a page
        },
        dormindo = {  -- asleep, at night on its screen
            "Zzz… encima del libro… donde está calentito… zzz…",  -- 1C.20 Asleep, still on guard
            "Zzz… abuela… lo guardé… zzz…",  -- 1C.21 Asleep, memories
            "Zzz… enseñándole a un gatito… una frase… zzz…",  -- 1C.22 Asleep, passing it on
        },
        casulo = {  -- hiding: too long without pages
            "En la clandestinidad otra vez. Pensé que eso había terminado.",  -- 1C.23 In the wall
            "Demasiado silencio. A mi edad, el silencio es sospechoso.",  -- 1C.24 Laying low
        },
        repouso = {  -- dreams on the sleep screen
            "Zzz… soñando que los gatos del sótano se reunían una última vez… y la historia quedaba entera…",  -- 1C.25 The last meeting
            "Zzz… soñando con una biblioteca de puertas abiertas…",  -- 1C.26 Open doors
            "Zzz… soñando que recordaba la historia verdadera del parche…",  -- 1C.27 Lost things
        },
        carinho = {  -- petting
            "Está bien. Dos veces. A mi edad, me lo merezco.",  -- 1C.28 Gently
            "Ahí mismo. Hace años que es ahí mismo.",  -- 1C.29 Purring
            "Regla diez. Mañana cuento esto distinto. Mejor, probablemente.",  -- 1C.30 The door can wait
        },
        muda = {  -- close to the next stage (the elder: close to the end of its life, before it leaves an egg)
            "Todo gato entrega su pedazo. Estoy preparando el mío.",  -- 1C.31 Getting ready
            "No te pongas triste. Una historia contada a un gatito no se acaba.",  -- 1C.32 No sadness
        },
        sumiu = {  -- back after days away; {n} = days
            "{n} días. A mi edad, los cuento.",  -- 1C.33 You're back
            "{n} días. Nunca dejes un libro solo. Ni a un gato viejo.",  -- 1C.34 The wait
        },
    },
}

-- More since 07/11/2026 (parity with the silverfish): gato_banco/falas_mais_es.lua, written by hand, is
-- appended to the lists above.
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
    local ok, M = pcall(require, "gato_banco.falas_mais_es")
    if ok and type(M) == "table" then juntar(B, M) end
end

return B
