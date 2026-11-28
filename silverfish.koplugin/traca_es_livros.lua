--[[--
Polilla (Silverfish): the Spanish texts of the line generator and of the memory (themes, chapters, notebook).

falas:   same structure as traca_falas.lua (opener + core + closer by stage). `continua` lists the openers after
         which the core goes on in lower case (the engine already does it after ":" and ",").
memoria: same lists as traca_memoria.lua. Themes take their article and preposition the Portuguese way:
         TEMA_INFO gives each theme its article ("el mar", "Dios"), PREPOSICAO_TEMA turns the code's
         prepositions (em, de, por, a) into Spanish ones, and CONTRACAO_TEMA joins "de el" → "del", "a el" → "al".
         NOMES is the theme with its article, kept for parity with the English file.

Adapted from the Portuguese original (the English only checks meaning): neutral Latin American Spanish, "tú",
the silverfish is "la Polilla" (feminine). Lines with {tema} never put "de" or "a" right before it (that would
give "de el mar"): they use "sobre", "en" or "con". See ../translations/es/GUIDE.md.
]]

local ES = {}

ES.falas = {
    ninfa = {
        abertura = {
            "", "", "<medrosa:Ay, qué susto.|corajosa:¡Lista!|romantica:Suspiro…|>", "Eh…", "Psst.", "¡Mira!", "Te cuento que…", "Mmm…", "Ay.", "Oye, tú.",
            "¿Puedo preguntarte algo?", "No te rías, ¿sí?", "Creo que…",
        },
        nucleo = {
            "Las letras saben a <medrosa:lluvia de noche|otimista:gomita|romantica:carta de amor|{gosto|lluvia}>.",
            "Hoy una coma me miró.",
            "El papel es suave cuando nadie está leyendo.",
            "Yo creía que los libros eran casas. Lo son, ¿no?",
            "<corajosa:La oscuridad entre las páginas ya ni me asusta.|Le tengo miedo a la oscuridad entre las páginas.>",
            "Mordí una letra mayúscula. Era demasiado grande para mí.",
            "¿El autor sabrá que existo?",
            "Cuando sea grande, quiero vivir <erudita:en una enciclopedia en latín|popular:en una historieta|corajosa:en un atlas|en una enciclopedia>.",
            "El olor a libro viejo me da <noturna:insomnio|sueño> y hambre al mismo tiempo.",
            "Si me quedo bien quietita, las palabras no se escapan.",
            "Encontré un punto final y <amarga:me alivié: un capítulo menos para sufrir|otimista:ya quiero el siguiente|me dio miedo que se acabara>.",
            "Los márgenes son mi patio.",
            "¡Hoy leí una palabra entera yo sola!",
            "¿Las historias siguen cuando cierras el libro? <medrosa:Ojalá que no.|romantica:Ojalá que sí.|>",
            "“{livro}” es tan grande… ¿cabré adentro?",
            "Hay alguien llamado {personagem} ahí adentro. ¿Será buena gente?",
            "{personagem} apareció otra vez. <medrosa:Creo que le tengo miedo a {personagem}.|cinica:Creo que {personagem} esconde algo.|Creo que me cae bien {personagem}.>",
            "Me comí la palabra “{palavra}”. Me hace cosquillas en la panza.",
            "Todos en “{livro}” hablan tan fuerte.",
            "Este libro habla mucho sobre {tema}. ¿Qué es eso, exactamente?",
            "Soñé con {tema}. Era grande y olía a <medrosa:vela apagada|corajosa:salitre|tinta>.",
            "¿Tendrá {personagem} una polilla también?",
            "Mordí una coma. Sabía a {gosto}.",
            "Sentí olor a {cheiro} entre las páginas. ¿Es normal?",
            "Soñé que vivía {lugar}.",
            "Encontré {coisa} en el margen. ¿Puedo quedarme con eso?",
            "Hay mucho “{marcante}” en este libro. ¿Se come?",
            "Aprendí una palabra nueva: “{marcante}”. El libro la repite tanto que me la sé de memoria.",
        },
        fecho = {
            "", "", "<medrosa:Estoy temblando.|corajosa:¡No tengo miedo!|otimista:Qué buen día.|romantica:Qué lindo.|>", "No se lo cuentes a nadie.", "Jiji.", "Creo.", "¿No?", "Qué miedo.",
            "Qué bien.", "¿Me puedo quedar un ratito más?",
        },
    },
    jovem = {
        abertura = {
            "", "", "<medrosa:Respira, Polilla.|corajosa:Allá vamos:|cinica:Sin ilusiones:|romantica:Ay, ay.|>", "Bien.", "Entonces…", "Mira.", "En serio:", "Bueno, confieso:", "Hm.",
            "No quiero alarmar a nadie, pero", "Lo pensé bastante y", "Escucha.",
        },
        nucleo = {
            "Los finales felices parecen mentira, pero yo <amarga:ya no les tengo fe|romantica:les tengo fe con las dos antenas|todavía les tengo fe>.",
            "Empecé a desconfiar de los narradores. Todos sonríen demasiado.",
            "Leí lo suficiente para ponerme nerviosa, no lo suficiente para entender.",
            "Cada capítulo nuevo es una puerta que <corajosa:abro de una patada|medrosa:abro con los ojos cerrados|quizás no debería abrir>.",
            "A veces creo que las palabras también me leen a mí.",
            "Hoy intenté ser irónica. Nadie se dio cuenta. Ni yo.",
            "Los adultos de los libros lo complican todo. ¿Voy a ser así?",
            "Ya sé la diferencia entre metáfora y mentira. Casi.",
            "El pegamento de este libro es mejor que la historia. Perdón.",
            "Me da rabia cuando la página se acaba a mitad de la frase.",
            "Prefiero los capítulos cortos. <popular:Capítulo largo es castigo.|erudita:Mentira: me están gustando los rusos.|Hay menos tiempo para que algo salga mal.>",
            "Descubrí que no todo villano sabe que es villano.",
            "¿El autor de “{livro}” estaría triste cuando lo escribió?",
            "{personagem} toma pésimas decisiones. Yo tomaría las mismas.",
            "No confío en {personagem}. <cinica:Ni quiero.|romantica:Pero mi corazón sí.|Pero quisiera.>",
            "{personagem} me recuerda a alguien. Tal vez a mí misma.",
            "“{livro}” me está enseñando cosas que no pedí aprender.",
            "Desde que empecé a pensar en {tema}, <medrosa:duermo con la luz encendida|noturna:ya ni duermo|duermo mal>.",
            "Ahora todo me hace pensar en {tema}. ¿Es normal?",
            "Me comí “{palavra}” y <erudita:reconocí su etimología en el acto|popular:hice como si nada|fingí que ya la conocía>.",
            "Hoy usé la palabra “{palavra}” en una frase. Nadie entendió. Perfecto.",
            "Si “{livro}” termina mal, <amarga:ni me voy a sorprender|corajosa:lo aguanto firme|voy a fingir que no lo leí>.",
            "Últimamente todo sabe a {gosto}.",
            "Cerré los ojos y me vi {lugar}. No me gustó. O sí.",
            "Mi corazón latió como {comparacao}.",
            "{exclamacao} Perdón. El libro me está contagiando.",
            "Este libro no para de decir “{marcante}”. Anotado.",
            "Si aparece otro “{marcante}”, grito. Bajito.",
        },
        fecho = {
            "", "", "<medrosa:Estoy temblando, ¿sí?|corajosa:Que venga.|amarga:Como siempre.|romantica:Suspiro.|noturna:No voy a dormir.|>", "Creo.", "O no.", "En fin.", "Estoy bien. Lo juro.", "Olvídalo.", "Va a salir bien. Quizás.",
            "No me mires así.",
        },
    },
    adulta = {
        abertura = {
            "", "", "<cinica:Sin ilusiones:|erudita:Como diría un viejo griego,|otimista:Mira qué cosa buena:|romantica:Ah, el corazón…|>", "Hm.", "Bueno.", "Fíjate bien:", "Francamente,", "Seamos sinceros:", "Mira,",
            "No me malinterpretes, pero", "Después de tanto papel,", "Pues sí.",
        },
        nucleo = {
            "Todo narrador miente; los buenos mienten con elegancia.",
            "La esperanza es un género literario <otimista:subestimado. Listo, lo dije|sobrevalorado>.",
            "Ya sé cómo termina este capítulo. Todos terminan así.",
            "Leo para entender a la gente y termino <cinica:entendiéndola demasiado|romantica:queriéndola más|entendiéndola menos>.",
            "Una buena frase vale más que <romantica:casi todo. Menos un buen amor|mucha gente que conozco>.",
            "Los clásicos son libros que todos elogian y nadie digiere.",
            "Toda biblioteca es un cementerio con buena iluminación.",
            "Los prólogos son disculpas disfrazadas.",
            "La vida es una novela mal editada, llena de capítulos de relleno.",
            "<corajosa:Aprendí más de los héroes que de las notas al pie. Cambié.|Aprendí más de las notas al pie que de los héroes.>",
            "El papel envejece mejor que las opiniones.",
            "La ironía es lo que queda cuando se acaba la inocencia.",
            "“{livro}” tiene buenas intenciones. El infierno también.",
            "{personagem} se cree protagonista. <romantica:Y lo es, de mi corazón.|Pobre.>",
            "{personagem} es de los que doblan la esquina de la página.",
            "En el fondo, {personagem} solo quería una lectura atenta. Como todos.",
            "El autor de “{livro}” sabía escribir. Vivir, ya no sé.",
            "Este libro insiste en hablar sobre {tema}. <erudita:Los griegos ya agotaron el asunto.|Como si fuera novedad.>",
            "Pensar en {tema} es el pasatiempo favorito de quien lee demasiado.",
            "“{palavra}”. Palabra bonita. Ya nadie tiene paciencia para ella.",
            "Me comí “{palavra}” y sentí nostalgia de un mundo que nunca existió.",
            "“{livro}” no cambia el mundo. Pero cambia al lector. <otimista:Para mejor, esta vez.|A veces, para peor.>",
            "Este libro huele a {cheiro}. No es un elogio. Ni una crítica.",
            "Hoy me sentí como {comparacao}. La literatura hace eso.",
            "Encontré {coisa} entre los capítulos. Me quedé con eso, por si acaso.",
            "{exclamacao} Listo, ya hablo como los personajes.",
            "“{marcante}” otra vez. El autor tiene una obsesión. Ahora yo también.",
            "Conté los “{marcante}” de este libro. Perdí la cuenta. No el interés.",
        },
        fecho = {
            "", "", "<cinica:Nadie es inocente.|romantica:El corazón no aprende.|erudita:Cito de memoria.|popular:Así de simple.|>", "En fin.", "Anótalo.", "Es lo que es.", "Sin sorpresas.", "Pero sigue leyendo.",
            "Me fumaría un cigarrillo solo de pensarlo.", "Paciencia.",
        },
    },
    ancia = {
        abertura = {
            "", "", "<amarga:Maldición.|erudita:Como ya escribió alguien mejor,|noturna:A estas horas,|>", "Hmpf.", "Escúchame bien.", "Lo diré una sola vez:", "En mis tiempos,",
            "Nadie pregunta, pero", "Después de mil libros,", "Ah, ya empezamos.", "Para que conste:", "Vaya, vaya.",
        },
        nucleo = {
            "Ya leí todo esto antes, y la primera vez <otimista:también era bueno. Raro|erudita:estaba en griego, y era mejor|también era malo>.",
            "El mundo no mejora; solo cambia de tipografía.",
            "La sabiduría es saber exactamente cuán mal va a salir todo.",
            "Los jóvenes leen para encontrarse; yo leo para esconderme.",
            "El pegamento de antes tenía carácter. Este es una vergüenza.",
            "Los best sellers de hoy son el papel de envolver de mañana.",
            "Conozco cada final antes de la primera página. <medrosa:Y aun así tiemblo.|romantica:Y aun así lloro.|Es un castigo.>",
            "Ya nadie lee. Por eso como yo: alguien tiene que digerir todo esto.",
            "Alguna vez fui optimista. Duró un capítulo y un párrafo.",
            "Todo lo bello termina en una nota al pie.",
            "Cultura es lo que queda cuando uno olvida lo que leyó. Yo me acuerdo de todo. Qué mala suerte.",
            "Cargo con el peso de todas las bibliotecas que me comí<corajosa:, y todavía subo al estante sola|>.",
            "¿“{livro}”? Me comí mejores. Me comí peores. Sigo con hambre y con razón.",
            "{personagem} no aprendió nada. Como casi todo el mundo.",
            "{personagem} se va a arrepentir. <otimista:O no. A veces sale bien.|Siempre se arrepienten.>",
            "Ya vi a mil como {personagem}. Todos terminan igual.",
            "El autor de “{livro}” sufría. Se nota en la encuadernación.",
            "Pasé la vida pensando en {tema}. <otimista:Lo recomiendo.|No lo recomiendo.>",
            "Cuanto más leo sobre {tema}, menos creo en nada.",
            "“{palavra}”. Ya nadie la usa. Yo sí, por terquedad.",
            "Me comí “{palavra}” y sabía a <erudita:latín de monasterio|popular:periódico de ayer|siglo pasado>.",
            "Después de “{livro}”, necesito <romantica:un pañuelo|medrosa:una luz encendida|un cigarrillo> y un silencio largo.",
            "A mi edad, todo sabe a {gosto}.",
            "Una vez viví {lugar}, en otro libro. No vuelvo.",
            "Soy como {comparacao}: nadie se fija, pero aquí estoy.",
            "{exclamacao} Perdón. Vicio de lectora.",
            "Si leo “{marcante}” una vez más, me cambio de libro.",
            "En mis tiempos, nadie escribía “{marcante}” tantas veces. O sí, y yo me lo comía.",
        },
        fecho = {
            "", "", "<amarga:Todo termina mal.|otimista:Pero puede mejorar. Quizás.|medrosa:Y cierra la puerta con llave.|>", "Hmpf.", "Apúntalo.", "Nadie escucha.", "Y no me vengas con optimismo.",
            "Eso es todo.", "Qué cansancio.", "Ahora déjame leer.",
        },
    },
}

-- openers after which the core goes on in lower case ("Creo que… las letras saben a lluvia.")
ES.falas.continua = {
    "Te cuento que…", "Creo que…",
    "No quiero alarmar a nadie, pero", "Lo pensé bastante y",
    "No me malinterpretes, pero",
    "Nadie pregunta, pero",
}

ES.falas.sonho = {
    jovem = {
        abertura = { "Zzz…", "Zzz… zzz…", "(murmurando)", "(durmiendo)", "Mmm… zzz…", "<dominio:(soñando {lugar})|Zzz…>" },
        nucleo = {
            "…soñando que {personagem} me mordía el lomo…",
            "…{personagem}, no… no cierres el libro conmigo adentro…",
            "…una biblioteca entera… y yo sin hambre… <medrosa:y las luces apagándose…|>",
            "…la coma me está persiguiendo…",
            "…“{livro}” se volvió una casa… yo vivía en el índice…",
            "…soñé con {tema}… <medrosa:me escondí debajo de la tapa…|otimista:era enorme y hermoso…|era enorme…>",
            "…la palabra “{palavra}” haciéndome cosquillas…",
            "…¿mamá? ah… no, es solo la tapa…",
            "…el punto final… <corajosa:salté por encima…|tan oscuro…>",
            "…yo era una polilla gigante… <corajosa:enfrentaba a los bibliotecarios…|me comía diccionarios enteros…>",
            "…{personagem} me llamó… <romantica:y me puse toda colorada…|si ni tengo nombre…>",
            "…no apagues la luz… digo, apágala…",
            "…un bibliotecario… con insecticida… no…",
            "…una página más… solo una más…",
            "…las letras volaban… <corajosa:y yo volaba con ellas…|>",
            "…“{livro}” terminaba <amarga:mal… como siempre…|bien… era solo un sueño…>",
            "…el estante se derrumbó… y era de <medrosa:huesos…|chocolate…>",
            "…aprendí a leer al revés… séver la…",
            "…olor a {cheiro}… otra vez…",
            "…yo estaba {lugar}… solita…",
            "…{coisa}… tan grande…",
            "…“{marcante}”… “{marcante}”… no se me va de la cabeza…",
        },
        fecho = { "<dominio:(olor a {cheiro})|>", "<medrosa:(tembló de miedo)|romantica:(sonrió dormida)|>", "…zzz", "(se dio vuelta)", "(le temblaron las antenas)", "(suspiró)" },
    },
    velha = {
        abertura = { "Zzz…", "Zzz… zzz…", "(roncando)", "(refunfuñando dormida)", "Hmpf… zzz…", "<dominio:(roncando {lugar})|(roncando)>" },
        nucleo = {
            "…refunfuñando sobre el estado de la literatura…",
            "…el pegamento de antes era mejor…",
            "…ningún best seller… <popular:o solo uno… chiquitito…|por favor…>",
            "…una librería de viejo cerrada solo para mí… <noturna:abierta toda la noche…|>",
            "…{personagem} otra vez… <romantica:todavía me gusta {personagem}…|nadie aguanta a {personagem}…>",
            "…“{livro}”… yo lo habría escrito mejor…",
            "…{tema}… siempre {tema}… <romantica:qué nostalgia…|qué cansancio…>",
            "…“{palavra}”… ya nadie la usa… solo yo…",
            "…corrigiendo el mundo… <otimista:casi todo bien… qué raro…|cuántos errores…>",
            "…soñé que era una nota al pie… nadie me leía…",
            "…el autor de “{livro}” pidiéndome perdón… como corresponde…",
            "…un cigarrillo… un silencio… <erudita:una enciclopedia en doce tomos…|una enciclopedia…>",
            "…escribí una reseña… <romantica:elogié a todo el mundo…|destrocé a todo el mundo…>",
            "…la última página… <otimista:esta vez no decepcionó…|siempre decepciona…>",
            "…refunfuñando en latín… mea culpa… tu culpa…",
            "…la juventud leyendo resúmenes… inaceptable…",
            "…{personagem} me debe dinero… típico…",
            "…una coma fuera de lugar… nadie la vio… solo yo…",
            "…{lugar}… otra vez…",
            "…sabor a {gosto} en la boca… qué sueño…",
            "…{coisa}… quién dejó esto aquí…",
            "…un libro entero de “{marcante}”… qué sopor…",
        },
        fecho = { "<dominio:(murmuró algo sobre {coisa})|>", "<amarga:(soltó una palabrota)|romantica:(suspiró un nombre)|>", "…zzz", "(se dio vuelta)", "(tosió en sueños)", "(refunfuñó)" },
    },
}

-- Memory ---------------------------------------------------------------------------------
ES.memoria = {}

-- the theme with its article (M.tema(t) gives the same from TEMA_INFO)
ES.memoria.NOMES = {
    morte = "la muerte", amor = "el amor", guerra = "la guerra", mar = "el mar", fe = "Dios", dinheiro = "el dinero",
    loucura = "la locura", tempo = "el tiempo", cidade = "la ciudad", natureza = "el monte", comida = "la comida",
    familia = "la familia", infancia = "la infancia", politica = "la política", ciencia = "la ciencia", solidao = "la soledad",
    arte = "el arte", animais = "los bichos", noite = "la noche", viagem = "el viaje", vinganca = "la venganza",
    liberdade = "la libertad", saber = "el saber", medo = "el miedo",
    navios = "los barcos", fronteira = "el oeste", trens = "los trenes", detetives = "los detectives", coroas = "los castillos", caes = "los perros", piratas = "los piratas", medicos = "los médicos", fantasmas = "los fantasmas", espaco = "el espacio",
    clero = "los sermones", revolucoes = "las revoluciones", escolas = "la escuela", jardins = "los jardines", cavalos = "los caballos", gatos = "los gatos", ilhas = "las islas", expedicoes = "las expediciones", robos = "los robots", prisoes = "las cárceles", monstros = "los monstruos",
    livros = "los manuscritos", musica = "la música", sonhos = "los sueños", velhice = "la vejez", duplos = "los dobles", viagem_tempo = "los viajes en el tiempo", sobrenatural = "el ocultismo", classes = "los ricos y pobres", heranca = "los huérfanos", matrimonio = "el matrimonio", ruinas = "las ruinas", exilio = "el exilio",
}

-- article and noun of each theme, so the engine can write "en el mar", "de la muerte", "por Dios", "del miedo"
ES.memoria.TEMA_INFO = {
    morte = { "la", "muerte" }, amor = { "el", "amor" }, guerra = { "la", "guerra" }, mar = { "el", "mar" },
    fe = { nil, "Dios" }, dinheiro = { "el", "dinero" }, loucura = { "la", "locura" }, tempo = { "el", "tiempo" },
    cidade = { "la", "ciudad" }, natureza = { "el", "monte" }, comida = { "la", "comida" },
    familia = { "la", "familia" }, infancia = { "la", "infancia" }, politica = { "la", "política" },
    ciencia = { "la", "ciencia" }, solidao = { "la", "soledad" }, arte = { "el", "arte" },
    animais = { "los", "bichos" }, noite = { "la", "noche" }, viagem = { "el", "viaje" },
    vinganca = { "la", "venganza" }, liberdade = { "la", "libertad" }, saber = { "el", "saber" },
    medo = { "el", "miedo" },
    navios = { "los", "barcos" }, fronteira = { "el", "oeste" }, trens = { "los", "trenes" }, detetives = { "los", "detectives" }, coroas = { "los", "castillos" }, caes = { "los", "perros" }, piratas = { "los", "piratas" }, medicos = { "los", "médicos" }, fantasmas = { "los", "fantasmas" }, espaco = { "el", "espacio" },
    clero = { "los", "sermones" }, revolucoes = { "las", "revoluciones" }, escolas = { "la", "escuela" }, jardins = { "los", "jardines" }, cavalos = { "los", "caballos" }, gatos = { "los", "gatos" }, ilhas = { "las", "islas" }, expedicoes = { "las", "expediciones" }, robos = { "los", "robots" }, prisoes = { "las", "cárceles" }, monstros = { "los", "monstruos" },
    livros = { "los", "manuscritos" }, musica = { "la", "música" }, sonhos = { "los", "sueños" }, velhice = { "la", "vejez" }, duplos = { "los", "dobles" }, viagem_tempo = { "los", "viajes en el tiempo" }, sobrenatural = { "el", "ocultismo" }, classes = { "los", "ricos y pobres" }, heranca = { "los", "huérfanos" }, matrimonio = { "el", "matrimonio" }, ruinas = { "las", "ruinas" }, exilio = { "el", "exilio" },
}
ES.memoria.PREPOSICAO_TEMA = { em = "en", de = "de", por = "por", a = "a" }
ES.memoria.CONTRACAO_TEMA = { de = { el = "del" }, a = { el = "al" } }

ES.memoria.FALAS_EVENTO = {
    morte = { "Hubo un entierro en este capítulo. Sentí el olor a velas.", "Alguien murió ahí atrás. Te avisé que iba a pasar.",
              "Un capítulo entero de luto. Se me humedeció el papel." },
    casamento = { "Boda en el capítulo. Le doy tres capítulos antes de que salga mal.", "Novia, altar, promesas. Lo anoto para cobrarlo después." },
    viagem = { "Alguien se fue de viaje. Ojalá no vuelva igual.", "Viaje en este capítulo. Yo me quedo. Las polillas no viajan, se cambian de libro." },
    carta = { "Llegó una carta. Las cartas nunca traen buenas noticias.", "Alguien escribió una carta. Yo me la habría comido antes de que nadie la leyera." },
    tempestade = { "Tormenta en el capítulo. El autor estaba de mal humor.", "Truenos y relámpagos. Un cliché. Siempre funciona." },
    doenca = { "Alguien se enfermó. En los libros, la fiebre es casi una sentencia.", "Médico, fiebre, lecho. Ya sé cómo termina esto." },
    festa = { "Hubo una fiesta. Nadie me invitó. Como siempre.", "Baile y música. Alguien se va a enamorar de la persona equivocada." },
    briga = { "Gritos en este capítulo. Me tapé las antenas.", "Se pelearon. Por fin alguien dijo lo que pensaba." },
    fuga = { "Alguien huyó. Cobardía o sabiduría, nunca lo sé.", "Una fuga en el capítulo. Yo también huiría de este libro, a veces." },
    crime = { "Un crimen en el capítulo. Tengo coartada: me estaba comiendo la página anterior.", "Sangre y policía. Ahora sí se despertó el libro." },
}
ES.memoria.FALAS_NOVO = { "Apareció un tal %s. Ya no me cae bien.", "¿Quién es %s? Nadie nos presentó.", "Llegó %s. Va a dar problemas." }
ES.memoria.FALAS_SUMIU = { "Un capítulo entero sin %s. Sospechoso.", "¿Y %s? ¿Desaparece así, sin más?", "Sin %s en este capítulo. Raro. O un alivio." }
ES.memoria.FALAS_AZEDOU = { "Este capítulo se agrió.", "De repente todo se oscureció. Me gustó. Digo, qué pena.", "El clima se puso pesado. Lo sentí en el pegamento." }
ES.memoria.FALAS_ADOCOU = { "Este capítulo fue liviano, después de todo. Desconfío.", "Capítulo dulce. Alguien lo va a pagar después.", "Un poco de luz. No te acostumbres." }
-- both %s come with "de" ("del mar", "de la muerte")
ES.memoria.FALAS_VIROU = { "El libro trataba %s y este capítulo solo habló %s.", "Cambio de tema: se fue el asunto %s y llegó el %s." }

ES.memoria.FALAS_REFERENCIA = {
    jovem = {
        "Este libro menciona a {nome} {n} veces. ¿Quién es {nome}? ¿Debería preocuparme?",
        "{nome} otra vez. Todo el mundo conoce a {nome}, menos yo.",
        "El libro citó a {nome} una vez más. Lo anoté, para parecer culta.",
    },
    velha = {
        "Este libro cita a {nome} {n} veces. Presumido.",
        "{nome} otra vez. El autor debe tener un póster en la pared.",
        "Otra mención de {nome}. Yo también lo leí, ¿eh? Me lo comí, en realidad.",
    },
}
ES.memoria.FALAS_CITACAO = {
    jovem = {
        "{nome} dijo “{fala}”. Yo nunca me atrevería.",
        "“{fala}”: eso dijo {nome}. Lo repetí bajito.",
        "No dejo de pensar en lo que dijo {nome}: “{fala}”.",
        "{nome} dijo “{fala}”. Lo anoté para usarlo algún día.",
    },
    velha = {
        "{nome} dijo “{fala}”. Anotado, para no perdonarlo nunca.",
        "“{fala}”, dijo {nome}. Yo lo habría dicho mejor.",
        "{nome}: “{fala}”. Frase de alguien que nunca se comió un diccionario.",
        "¿Te acuerdas de cuando {nome} dijo “{fala}”? Yo sí. Me acuerdo de todo.",
    },
}

ES.memoria.FALAS_NARRADOR = {
    f = {
        "Quien cuenta esta historia es una mujer que habla mucho de sí misma. Me gusta. No, mentira.",
        "La narradora no para de hablar de sí misma. Me identifico.",
        "Ella narra como quien confiesa. Yo leo como quien juzga.",
    },
    m = {
        "Quien cuenta es un hombre que se cree muy interesante. Ya veremos.",
        "El narrador habla de sí mismo como quien lee su propio diario en voz alta.",
        "Él narra, él opina, él se elogia. Típico.",
    },
    neutro = {
        "Este libro lo cuenta alguien que dice mucho \"yo\". Desconfío de quien dice mucho \"yo\".",
        "Narrador en primera persona. O sea: un solo lado de la historia.",
        "Quien cuenta habla mucho de sí. Yo también lo haría, si alguien me leyera.",
    },
}

ES.memoria.FALAS_TEMA = {
    morte = { "Cada capítulo es un pequeño entierro.", "Ya pensé en mi epitafio. Es corto. Como yo." },
    amor = { "Amor. Leí tanto sobre eso que me dio acidez.", "Nunca amé a nadie. Salvo a un diccionario, una vez." },
    guerra = { "Cada página que paso es una trinchera.", "La paz es solo el intervalo entre dos capítulos." },
    mar = { "Desde aquel libro, todo me parece un naufragio.", "Olor a sal en el papel. O es moho. Da igual." },
    fe = { "Recé para que el lomo no se despegara. No funcionó.", "Si Dios existe, no lee las notas al pie." },
    dinheiro = { "El papel moneda sabe peor que el papel de libro.", "Los ricos de tus libros nunca son felices. Bien hecho." },
    loucura = { "Anoche soñé que era un punto y coma.", "La cordura está sobrevalorada. Los narradores lo saben." },
    tempo = { "El tiempo pasa. Yo como. El tiempo pasa otra vez.", "¿Te acuerdas de cuando era un huevo? Yo no. Por suerte." },
    cidade = { "Extraño una ciudad que nunca vi. Culpa tuya.", "Ruido de tranvía. Humo. Gente. Puaj. Me encanta." },
    natureza = { "Un árbol murió para que yo me comiera este libro. Gracias.", "Lluvia afuera. Aquí adentro, solo papel. Lo prefiero." },
    comida = { "Estos personajes comen mejor que yo. Yo como papel.", "Describieron un banquete. Mastiqué la página con envidia.",
               "Todo buen libro tiene una cena donde todo sale mal." },
    familia = { "Familia: la primera novela que nadie elige leer.", "Madre, padre, herencia. Ya sé adónde va esto.",
                "Yo no tengo familia. Tengo un estante. Es parecido." },
    infancia = { "Una vez fui huevo. No me acuerdo. Mejor así.", "La infancia en los libros siempre es mejor de lo que fue.",
                 "Un niño en un libro es un presagio. Alguien va a crecer mal." },
    politica = { "Reyes, leyes, tronos. Todos terminan en una nota al pie.", "Revolución: cuando el pueblo cambia de opresor.",
                 "La política en los libros es igual a la de afuera, pero con más adjetivos." },
    ciencia = { "Demasiada ciencia. Alguien va a crear algo que no debía.", "Experimento, laboratorio… huelo un desastre.",
                "Yo también soy un experimento. Nadie me pidió opinión." },
    solidao = { "Soledad. Por fin un tema que entiendo.", "Nadie en este libro tiene con quién hablar. Yo tampoco.",
                "El silencio entre dos páginas es el lugar más solitario que existe." },
    arte = { "Poesía. Me comí un verso y me quedó la boca rimada.", "Los artistas de los libros siempre sufren. Menos mal que solo soy una polilla.",
             "Un cuadro descrito con palabras. Arte dentro del arte. Indigesto." },
    animais = { "Muchos bichos en este libro. Me siento representada.", "Caballos, perros, lobos. Nadie escribe sobre polillas. Injusticia.",
                "Los animales de los libros siempre son más sensatos que la gente." },
    noite = { "Otra vez de noche. Es cuando trabajan las polillas.", "Luna, vela, oscuridad. Apuesto a que el autor lo escribió de madrugada.",
              "En los libros no pasa nada bueno después de medianoche. Me encanta." },
    viagem = { "En tus libros todos viajan. Yo me quedo. Soy más de lomo.", "Camino, horizonte, mapa. Alguien se va a perder.",
               "Viajar es leer con los pies. Yo prefiero con los dientes." },
    vinganca = { "Venganza. Un plato que se sirve frío. Como el papel que me como.", "Rencor guardado. Este libro va a terminar en sangre.",
                 "Traición en el aire. La huelo antes que el narrador." },
    liberdade = { "Cadenas, prisiones, fugas. Yo vivo entre dos tapas. Me identifico.", "Libertad es una palabra larga. Me gusta masticarla.",
                  "Nadie es libre en los libros. Solo quien cierra el libro." },
    saber = { "Un libro sobre libros. La metaliteratura me da acidez.", "Cuanto más se sabe, menos se duerme. Lo sé.",
              "Biblioteca es mi palabra favorita. Después de pegamento." },
    medo = { "Este libro da miedo. Voy a dormir debajo de la solapa.", "Monstruos, fantasmas. El verdadero horror es la nota al pie.",
             "Sentí un escalofrío en el lomo. Sigue. Pero despacio." },
}

-- Notebook: comments with context (same keys as C in traca_memoria.lua). The reader never gets a gendered adjective.
ES.memoria.C = {}
local C = ES.memoria.C
C.personagem = {
    "¿%s otra vez? ¿Es amor o pura desconfianza?",
    "Todo gira en torno a %s. Hasta tú.",
    "Yo no le confiaría a %s ni un marcapáginas.",
    "%s habla bonito. La gente que habla bonito esconde algo.",
    "Subrayaste a %s. Anotado. Lo voy a usar en tu contra.",
    "Si %s se enterara de este subrayado, se pondría insoportable.",
    "%s merecía un libro mejor. O un autor más cruel.",
    "Ya mordí la página donde aparece %s. Sabía a drama.",
}
C.dois = {
    "%s y %s. Alguien se va a arrepentir.",
    "Entre %s y %s, me quedo con el lomo.",
    "%s y %s en la misma frase. Eso nunca termina bien.",
}
C.tema = {
    morte = { "Otro entierro. Ya estoy de luto por adelantado.", "La muerte otra vez. Este autor tiene una debilidad.",
              "Subrayaste la muerte. Yo subrayo el almuerzo.", "Toda frase bonita huele a tumba." },
    amor = { "Amor. Nadie aprende, todos subrayan.", "Romántico. Voy a fingir que no vi nada.",
             "Eso no dura tres capítulos.", "Qué frase tan empalagosa. Se me pegó a la antena." },
    guerra = { "Pólvora. Hasta el papel se calentó.", "Nadie gana una guerra. Solo el encuadernador.",
               "Subrayas batallas como quien colecciona cicatrices." },
    mar = { "Más agua. Este libro me va a oxidar.", "El mar otra vez. Sospecho que el autor nunca salió del puerto.",
            "Subrayaste el mar. Yo me quedo con el naufragio." },
    fe = { "Apareció Dios. Me hice la dormida.", "Fe subrayada. Yo prefiero el pegamento de encuadernar.",
           "Si rezar sirviera, yo no comería papel." },
    dinheiro = { "Dinero. En los libros nadie es rico y feliz a la vez.", "Habla de oro y aun así es papel.",
                 "Subrayaste el precio de las cosas. Qué astucia." },
    loucura = { "Locura. Por fin alguien sincero.", "Este párrafo tiene fiebre. Lo toqué y lo sentí.",
                "Delirio subrayado. Aquí todos estamos locos." },
    tempo = { "El tiempo pasa. Las polillas se quedan.", "Nostalgia subrayada. Qué cosa más antigua. Me gustó.",
              "Subrayas el pasado como quien guarda migajas." },
    cidade = { "Ciudad. Ruido, humo y alguien llorando en una esquina.", "Esta calle huele a libro usado.",
               "Subrayaste la ciudad. Yo subrayo el silencio de la librería de viejo." },
    natureza = { "Árboles. Uno de ellos se convirtió en este libro. De nada.", "Lluvia sobre el papel. Qué desperdicio de página seca.",
                 "Naturaleza subrayada. Allá afuera es tan grande y tan sin notas al pie." },
    comida = { "Subrayaste comida. ¿Tienes hambre o solo nostalgia?", "Este pasaje tiene sabor. Literalmente." },
    familia = { "Familia subrayada. ¿Quieres hablar de eso?", "Tarde o temprano, todo el mundo subraya a su madre." },
    infancia = { "Subrayaste la infancia. Nostalgia de cuando todo era la primera vez.", "Un niño en el pasaje. Lo guardé con cuidado." },
    politica = { "Política subrayada. ¿Vas a discutir en la cena?", "Reyes y leyes. ¿Te gusta el poder o verlo caer?" },
    ciencia = { "Ciencia subrayada. Cuidado con lo que creas.", "Un experimento. Ojalá salga mal, es más divertido." },
    solidao = { "Subrayaste la soledad. Aquí estoy. Más o menos.", "Este pasaje está solo. Como quien lo subrayó." },
    arte = { "Arte subrayado. Cuánta sensibilidad. Qué peligro.", "Un verso. Lo atrapé antes de que se escapara." },
    animais = { "Subrayaste un bicho. Yo soy un bicho. Anotado.", "Un animal en el pasaje. Los bichos siempre lo entienden todo." },
    noite = { "Noche subrayada. A ti también te gusta la oscuridad.", "Luna en el pasaje. Un cliché bonito." },
    viagem = { "Subrayaste un camino. ¿Te quieres ir?", "Un viaje. Lleva un libro. Llévame contigo." },
    vinganca = { "Venganza subrayada. ¿Debería preocuparme por ti?", "Un rencor hermoso. Da miedo, pero es hermoso." },
    liberdade = { "Libertad subrayada. Bonito. Raro.", "Subrayaste cadenas. ¿Quién te encierra?" },
    saber = { "Subrayaste un libro dentro del libro. Me gusta.", "Conocimiento. Lo mejor que hay para comer." },
    medo = { "Subrayaste el miedo. Qué valentía la tuya.", "Este pasaje da escalofríos. Buen gusto." },
}
C.curto = {
    "Tres palabras y ya te emocionaste. Fácil.",
    "Cortito. Cabe en un epitafio.",
    "Poca cosa, mucho peso. Respeto.",
    "Eso es casi un proverbio. O una amenaza.",
}
C.longo = {
    "Subrayaste media página. Decídete.",
    "Eso no es un subrayado, es una mudanza.",
    "Si vas a subrayar todo, dame el libro entero de una vez.",
    "Un párrafo entero. No estabas leyendo, estabas asintiendo.",
}
C.nota = {
    "Escribiste “%s”. Yo escribiría peor. O mejor. Da igual.",
    "Tu nota: “%s”. La guardé en la panza, con todo lo demás.",
    "“%s”, dijiste. La frase no pidió tu opinión, pero está bien.",
}
-- %s is the hour (0 to 4): no "a las", which would be wrong at 1
C.madrugada = {
    "Subrayando de madrugada. ¿Todo bien en casa?",
    "Madrugada. La hora en que toda frase parece verdad.",
    "%s de la mañana. A esta hora solo siguen despiertas las polillas y la gente triste.",
}
C.primeiro = {
    "Primer subrayado en “%s”. Empezó el noviazgo.",
    "Primera marca en “%s”. Todavía estás a tiempo de arrepentirte.",
}
C.muitos = {
    "Ya van %s subrayados en este libro. Obsesión detectada.",
    "%s subrayados. Uno más y vas a tener que pagar alquiler.",
}
C.capitulo = {
    "Otra vez en “%s”. Ese capítulo te atrapó.",
    "Otro más en “%s”. A ese capítulo lo voy a llamar el tuyo.",
}
C.geral = {
    ovo = { "…", "(el huevo tembló al leer esto)", "(algo dentro del huevo estuvo de acuerdo)" },
    jovem = {
        "Subrayaste esto. ¿Debería preocuparme?",
        "Lo guardé. Pero no sé si lo entendí.",
        "Esto me dio miedo. Del bueno. Creo.",
        "Bonito. Desconfío de las cosas bonitas.",
        "Voy a releer esto a escondidas, debajo del lomo.",
        "¿Esto es verdad? Los libros a veces mienten, ¿no?",
    },
    velha = {
        "Subrayado. Típico de quien no sabe qué hacer con las manos.",
        "He leído cosas mejores. Pero bueno, lo guardo.",
        "Esto va a parecer profundo hasta mañana por la mañana.",
        "Estoy de acuerdo. Odio estar de acuerdo.",
        "Arranqué esta página de mi corazón. En sentido figurado. Quizás.",
        "Profundo como un charco. Pero un charco bonito.",
        "Alguien escribió esto a propósito. Qué atrevimiento.",
        "Voy a fingir que esta frase no me llegó.",
    },
}

return ES
