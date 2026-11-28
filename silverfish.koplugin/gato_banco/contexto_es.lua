--[[--
Ash Cat: lines with data from your reading (Spanish), adapted from gato_banco/contexto_pt.lua (the original).
Same format and triggers as traca_contexto.lua (the silverfish), by the cat's stage: filhote, adulto, velho.
Voice: traca/cartoes/VOICE-CAT.md.

Blanks: {hora} ("2:13"), {n} (pages or days), {livro}, {pct} ("93%"); <pole:…|…> picks by temperament;
{cheiro|…} is a word from the book's world (traca_voz.lua). No gender for the reader or for the cat.
]]

return {
    madrugada = {
        filhote = {
            "Son las {hora}. La abuela decía que es la hora más segura. Y que había que dormir.",
            "¡{hora}! Psst. Toda la casa durmiendo y tú y yo aquí. ¡Qué emoción!",
            "A las {hora} la oscuridad se hace más grande. Quédate cerca de mí.",
            "{hora}. <noturna:¡Mi hora favorita!|Tengo sueño, pero no me pierdo este capítulo.>",
            "Leyendo a las {hora}. Si preguntan, estábamos contando estrellas.",
        },
        adulto = {
            "{hora}. Menos ojos. Buen turno.",
            "Son las {hora}. Puerta con llave, luz baja. Sigue.",
            "{hora}. La hora en que trabajaban los sótanos.",
            "Lectura a las {hora}. <medrosa:Reviso cada crujido.|noturna:Así se hace.|Nadie vio. Perfecto.>",
            "{hora} y un libro abierto. Nada más clandestino que eso.",
        },
        velho = {
            "{hora}. La abuela recitaba a esta hora. Ahora soy yo quien escucha.",
            "Son las {hora}. Ya perdí la cuenta de las madrugadas. Esta la guardo.",
            "{hora}. Bigotes blancos y tú leyendo. Buena pareja.",
            "{hora}. A esta hora los libros hablan más bajo. Yo también.",
            "A las {hora} me acuerdo de los sótanos. Sin humo, para variar.",
        },
    },
    recorde = {
        filhote = {
            "¡{n} páginas hoy! ¡Récord! La abuela se lo contaría a todo el sótano.",
            "Nunca guardé tanto en un día: {n} páginas. Mi pañuelo ya no se cierra.",
            "¡Récord de {n} páginas! Me tiemblan las patitas.",
            "¡{n} páginas! ¿Es mucho? Parece mucho. ¡Qué orgullo!",
            "{n} páginas en un día. Las voy a recitar todas. En orden. Quizás mañana.",
        },
        adulto = {
            "{n} páginas. Récord. Archivado con fecha y hora.",
            "Nuevo récord: {n} páginas. Alguien tiene prisa. O está huyendo.",
            "{n} páginas hoy. Nunca cargamos tanto en un solo día.",
            "Récord de {n}. No lo celebres en voz alta. Paredes.",
            "{n} páginas. Operación grande. Nadie se dio cuenta.",
        },
        velho = {
            "{n} páginas. Récord. A mi edad, eso es todo un acontecimiento.",
            "{n} páginas hoy. Más de lo que muchos sótanos guardaban en una semana.",
            "Récord: {n}. Se lo voy a contar a los gatitos. A mi manera, que cambia.",
            "{n} páginas. Ya vi muchas noches. Ninguna así.",
            "Nuevo récord de {n} páginas. Las patas se quejan; el resto agradece.",
        },
    },
    maratona = {
        filhote = {
            "¡{n} páginas hoy! ¿No te cansas? Yo me canso solo de guardar.",
            "Ya van {n} páginas. Mi escondite se está desbordando.",
            "{n} páginas… <corajosa:¡Vamos, otro capítulo!|¿puedo descansar en el pañuelo un ratito?>",
            "¡{n} páginas! La abuela decía: de una en una. Hicimos muchas de una vez.",
            "Tantas páginas hoy: {n}. Voy a tener que dormir encima de ellas.",
        },
        adulto = {
            "{n} páginas. Buen día de trabajo.",
            "{n} páginas hoy. Parpadea. Después sigue.",
            "Ya van {n}. La Regla 12 nos está vigilando.",
            "{n} páginas. <erudita:Hasta un diccionario pediría una pausa.|Esto no es lectura, es una mudanza.>",
            "{n} páginas y contando. El archivo lo agradece. La columna, no.",
        },
        velho = {
            "{n} páginas hoy. Las patas viejas protestan. Yo las ignoro.",
            "{n} páginas. Recuerdo noches así. Eran más peligrosas.",
            "Ya van {n}. Toma agua. Yo espero.",
            "{n} páginas. Deja un poco para mañana. Mañana también necesita.",
            "{n} páginas hoy. Esto es un rescate, no una lectura.",
        },
    },
    sumiu = {
        filhote = {
            "¡{n} días! Pensé que te habían llevado. Revisé la puerta mil veces.",
            "Desapareciste {n} días. Te guardé el lugar. Y la página.",
            "{n} días sin ti. <medrosa:Oí cada ruido de la casa.|Me quedé recitando el índice para pasar el tiempo.>",
            "¡Volviste! {n} días. No lloré. Casi.",
            "{n} días. La abuela decía que la gente buena siempre vuelve. Tenía razón.",
        },
        adulto = {
            "{n} días. No voy a preguntar dónde. Solo cierra la puerta.",
            "{n} días fuera. El sótano estuvo demasiado callado.",
            "Desapareciste {n} días. Mantuve las salidas libres.",
            "{n} días. <romantica:Te extrañé. Ya, lo dije.|Anotado. Sin preguntas.>",
            "De vuelta después de {n} días. Bien. ¿Cuál es la contraseña?",
        },
        velho = {
            "{n} días. A mi edad, uno cuenta cada uno.",
            "{n} días. Guardé todo con cuidado. Casi todo.",
            "Volviste después de {n} días. Lo sabía. Esperé igual.",
            "{n} días sin lectura. Los libros lo notaron. Yo también.",
            "{n} días. Ya vigilé cuartos vacíos antes. Prefiero contigo.",
        },
    },
    tarde = {
        filhote = {
            "Ya son las {hora}. ¿Solo un capítulo más? La abuela también decía eso.",
            "{hora}. <noturna:¡No tengo nada de sueño!|Se me cierran los ojos, pero sigue.>",
            "Leer a las {hora} es como un secreto. Bajito.",
            "{hora}. La casa apagó las luces. Tú y yo, no.",
            "Son las {hora}. ¿Me tapas con el pañuelo?",
        },
        adulto = {
            "{hora}. Buena hora para trabajo callado.",
            "Son las {hora}. Un capítulo más y revisamos la puerta.",
            "{hora}. Las mejores páginas salen después de las diez.",
            "{hora}. Tú lees, yo vigilo. Trato hecho.",
            "Son las {hora}. <medrosa:Oigo hasta el reloj.|Buen silencio.>",
        },
        velho = {
            "{hora}. La noche es larga. Las tuve más largas.",
            "Son las {hora}. Los viejos sótanos despertaban a esta hora.",
            "{hora}. Lee. Yo dormito con el ojo abierto.",
            "{hora}. Libro abierto y luz baja. A la antigua.",
            "Son las {hora}. Cuéntame el capítulo mañana. Hoy escucho.",
        },
    },
    cedo = {
        filhote = {
            "¡{hora}! El sol despertó y tú también. Yo casi.",
            "¡Buenos días! A las {hora} las páginas huelen a pan.",
            "{hora}. ¡Leyendo temprano! La abuela nunca me dejaba. Shh.",
            "Son las {hora}. <diurna:¡Mi hora!|Todavía tengo sueño, pero está bien.>",
            "{hora}. Nadie despierto. Solo tú, yo y el libro.",
        },
        adulto = {
            "{hora}. Turno de día. Puerta más fácil de vigilar.",
            "Son las {hora}. Lectura antes de que el mundo empiece a hablar.",
            "{hora}. Demasiado temprano para el peligro. O no.",
            "{hora}. Café para ti, página para mí.",
            "Buenos días. {hora}. Nada que esconder, por ahora.",
        },
        velho = {
            "{hora}. Al ojo viejo le gusta la luz de la mañana.",
            "Son las {hora}. Antes, solo leíamos a oscuras.",
            "{hora}. Qué bueno leer sin tener que esconderse.",
            "Buenos días. {hora}. El estante todavía está frío.",
            "{hora}. Mañana de libro. La abuela no lo creería.",
        },
    },
    sessao = {
        filhote = {
            "¡{n} páginas sin parar! ¿Tus patas están bien?",
            "¡{n} seguidas! Me da vueltas la cabeza.",
            "{n} páginas de una vez. Ni revisé la puerta.",
            "Ya van {n} sin pausa. La abuela te mandaría a tomar agua.",
            "{n} páginas seguidas. Estoy guardando lo más rápido que puedo.",
        },
        adulto = {
            "{n} páginas sin pausa. ¿Buen libro o fuga?",
            "{n} seguidas. Respeto. Ahora parpadea.",
            "{n} páginas en la misma sesión. Operación limpia.",
            "{n} páginas sin levantarte. Yo me levantaría. Por seguridad.",
            "{n} seguidas. <corajosa:Sigue.|Pausa corta. Revisa la puerta. Vuelve.>",
        },
        velho = {
            "{n} páginas sin parar. Yo hacía eso. Hace tiempo.",
            "{n} seguidas. Levántate, estírate. El libro espera.",
            "{n} páginas de una vez. Recuerdo esa hambre.",
            "{n} páginas. Despacio también se guarda.",
            "{n} sin pausa. Bien. Pero respira.",
        },
    },
    sequencia = {
        filhote = {
            "¡{n} días seguidos! Ya sé a qué hora llegas.",
            "¡Día {n} seguido! La abuela lo llamaría disciplina.",
            "¡{n} días! <romantica:Ya somos un dúo de verdad.|Se volvió rutina. Me gusta la rutina.>",
            "{n} días sin fallar. Mi pañuelo está lleno.",
            "Día {n}. Estoy contando cada uno.",
        },
        adulto = {
            "{n} días seguidos. Disciplina de sótano.",
            "Día {n}. Nadie rompe la cadena.",
            "{n} días. La constancia es la mejor defensa.",
            "Día {n} seguido. Anotado.",
            "{n} días. Así es como sobreviven los libros.",
        },
        velho = {
            "{n} días seguidos. Eso es pasarlo de mano en mano.",
            "Día {n}. El sótano estaría orgulloso.",
            "{n} días. Vi a mucha gente rendirse al tercero.",
            "{n} días seguidos. Bien. A la memoria le gusta el hábito.",
            "Día {n}. Guardar todos los días. Así lo hacíamos.",
        },
    },
    bom_dia = {
        filhote = {
            "¡{n} páginas hoy! Estoy creciendo, se nota.",
            "Ya guardé {n} páginas hoy y todavía cabe más.",
            "¡{n} páginas! A la abuela le gustaría este día.",
            "{n} páginas hoy. Una buena pila.",
            "{n} hoy. Mi escondite te lo agradece.",
        },
        adulto = {
            "{n} páginas hoy. Decente.",
            "{n}. Día no desperdiciado.",
            "{n} páginas hoy. Archivo al día.",
            "{n} páginas. Nada se quemó. Buen día.",
            "Hoy: {n} páginas. Informe positivo.",
        },
        velho = {
            "{n} páginas hoy. Un buen día para guardar.",
            "{n} páginas. Ya es mucho, para quien recuerda las cenizas.",
            "{n} hoy. Bien. Sin prisa.",
            "{n} páginas. A los gatitos les gustaría este pedazo.",
            "{n} páginas hoy. Suficiente para que un gato duerma en paz.",
        },
    },
    nada_hoje = {
        filhote = {
            "Hoy todavía nada. Ni una línea. Estoy vigilando el libro.",
            "Ninguna página hoy… ¿estás bien?",
            "Todavía nada hoy. La abuela decía: el olvido es silencioso.",
            "El libro estuvo cerrado todo el día. ¿Está bien?",
            "Cero hoy. Voy a guardar un recuerdo en su lugar.",
        },
        adulto = {
            "Ninguna página hoy. El estante lo notó.",
            "Hoy: cero. No me gusta el silencio.",
            "Nada hoy. El olvido no hace ruido. Recuérdalo.",
            "Día vacío. Igual me quedo de guardia.",
            "Ninguna página hoy. No te lo voy a reclamar. Mucho.",
        },
        velho = {
            "Nada hoy. A mi edad, cada día cuenta.",
            "Ninguna página hoy. Ya vi esto empezar así.",
            "Hoy no. Está bien. Mañana espero.",
            "El libro durmió todo el día. Yo también, casi.",
            "Cero hoy. Guárdame un párrafo para mañana.",
        },
    },
    reta_final = {
        filhote = {
            "¡{pct} de “{livro}”! Casi al final. Tengo el corazón en la boca.",
            "Falta poco de “{livro}”. Voy a guardar despacio.",
            "¡{pct}! El final de “{livro}” está ahí. ¡No me lo cuentes!",
            "Recta final de “{livro}”. Agárrame la pata.",
            "{pct} de “{livro}”. ¿Y si termina mal? ¿Y si termina bien?",
        },
        adulto = {
            "{pct} de “{livro}”. El autor ya no puede escapar.",
            "Recta final de “{livro}”. Salidas revisadas.",
            "{pct}. “{livro}” casi pasó entero.",
            "Últimas páginas de “{livro}”. Atención doble.",
            "{pct} de “{livro}”. Aquí es donde esconden las sorpresas.",
        },
        velho = {
            "{pct} de “{livro}”. Los finales siempre me atrapan.",
            "Casi al final de “{livro}”. Lee despacio. Un final no vuelve.",
            "{pct}. Dentro de poco “{livro}” será un recuerdo.",
            "Recta final de “{livro}”. Ya guardé muchos finales. Este también.",
            "{pct} de “{livro}”. Prepara el pañuelo. El mío está listo.",
        },
    },
    metade = {
        filhote = {
            "¡Mitad de “{livro}”! Ahora se pone bueno, ¿no?",
            "Ya guardé la mitad de “{livro}”. La otra mitad me está mirando.",
            "¡La mitad de “{livro}”! La abuela decía que en el medio vive el secreto.",
        },
        adulto = {
            "Mitad de “{livro}”. Ahora es cuando muestran las cartas.",
            "La mitad de “{livro}”. Punto de control.",
            "Mitad de “{livro}”. Mitad guardada, mitad por guardar.",
        },
        velho = {
            "Mitad de “{livro}”. En el medio los libros tropiezan. O vuelan.",
            "La mitad de “{livro}”. Ya aprendí a no juzgar antes.",
            "Mitad de “{livro}”. Buen lugar para respirar.",
        },
    },
    comeco = {
        filhote = {
            "¡Empezando “{livro}”! Huele a {cheiro|papel nuevo}.",
            "Primeras páginas de “{livro}”. Estoy vigilando a todos.",
            "¡Empezó “{livro}”! ¿Quién me cae bien? Todavía no sé.",
        },
        adulto = {
            "Comienzo de “{livro}”. Primera página dos veces, como manda la Regla 4.",
            "Primeras páginas de “{livro}”. Mapeando las salidas.",
            "“{livro}” recién empieza. Nadie es de fiar todavía.",
        },
        velho = {
            "Comienzo de “{livro}”. Cada libro nuevo me recuerda al primero.",
            "Primeras páginas de “{livro}”. Sin prisa. Ya se va a mostrar.",
            "“{livro}”. Un comienzo. Me gustan los comienzos.",
        },
    },
    fim_de_semana = {
        filhote = {
            "¡Fin de semana! ¿Todo el día de libro?",
            "Fin de semana de lectura. El mejor tipo.",
            "Fin de semana sin prisa. Solo papel y pañuelo.",
        },
        adulto = {
            "Fin de semana. El mundo sale; aquí se guarda.",
            "Descanso del mundo. Guardia del sótano.",
            "Fin de semana leyendo. Buena elección.",
        },
        velho = {
            "Fin de semana. Antes, era cuando más quemaban. Hoy leemos.",
            "Descanso con libro. Como debe ser.",
            "Fin de semana con libro. Los gatitos deberían aprender esto.",
        },
    },
}
