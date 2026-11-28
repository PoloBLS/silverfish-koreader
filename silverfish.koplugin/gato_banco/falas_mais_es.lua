--[[--
More everyday lines for the Ash Cat (Spanish), adapted from gato_banco/falas_mais_pt.lua (the original): the
parity with the silverfish in the volume of lines per situation. Appended at the end of gato_banco/falas_es.lua:
each list here goes after the chosen ones.

New situations, as for the silverfish:
  muda_perto     up to 60 pages from the next stage, sometimes; %d = the pages left (FALAS_MUDA_PERTO)
  muda_iminente  in the last 10 pages before the next stage (FALAS_MUDA_IMINENTE); the cat's egg hatches in
                 2 pages, so it has none
The elder has no next stage: it keeps the `muda` lines near the end of its life.
Marks <pole:…|…> as in traca_voz.lua. No gendered adjective for the reader or for the cat.
]]

return {
    ovo = {
        _todas = {
            "(la cáscara crujió bajito, como una página al pasar)",
            "(algo adentro arañó la cáscara tres veces. ¿Contando las salidas?)",
            "(el huevo se acercó más al libro. Nadie lo vio moverse)",
            "(¿olor a humo? no. el huevo solo está calentito)",
            "(desde adentro: “el índice… el índice primero…”)",
            "(la cáscara tembló cuando se apagó la luz, después se calmó)",
            "(una punta de pañuelo asomó por una grieta. Desapareció otra vez)",
            "(el huevo dejó de moverse. Te está escuchando leer)",
        },
    },
    filhote = {
        feliz = {
            "¡Me aprendí otra regla! Ya sé cuatro. O tres y media.",
            "Hoy nadie tocó el pañuelo. El mejor día.",
            "Guardé dos páginas. La abuela se lo contaría a todo el mundo.",
            "Psst. Encontré un escondite nuevo. Detrás del diccionario.",
            "Leíste bastante. Yo guardé bastante. Buen empate.",
            "Ronroneé sin querer. No anotes eso.",
            "Todo tranquilo, libro abierto, tú aquí. Así me gusta.",
            "<corajosa:¡Hoy leí en voz alta! Bajito, pero alta.|medrosa:Hoy no hubo ni un crujido. ¡Ni uno!|Hoy fue un día de buena página.>",
        },
        normal = {
            "La abuela decía que todo gatito empieza por el índice. Estoy en el índice.",
            "Psst. ¿Sabías que la nota al pie es la parte más segura?",
            "Estoy practicando cara de gato que no esconde nada.",
            "Conté las salidas de la sala. Tres. La abuela contaría cuatro.",
            "Cuando sea grande, voy a guardar un libro entero. Un pedazo a la vez.",
            "Hay quien lee rápido. Yo leo y guardo. Es distinto.",
            "El pañuelo me queda grande. La abuela dijo que voy a crecer hasta llenarlo.",
            "¿Cuál es la regla de hoy? Todas. Todos los días.",
            "Psst. ¿Ese ruido fuiste tú? Uf.",
            "Yo vigilo la puerta, tú pasas la página. ¿Trato hecho?",
            "<erudita:Aprendí una palabra que nadie usa. La voy a usar siempre.|popular:Este libro lo lee todo el mundo. Yo también quiero.|Todavía estoy aprendiendo dónde esconder las cosas.>",
        },
        triste = {
            "El estante está tan callado. ¿Se habrán llevado algo?",
            "No hay página nueva. El pañuelo quedó demasiado ligero.",
            "La abuela decía que quien recuerda nunca se queda sin compañía. Estoy tratando de recordar.",
            "Psst. Vuelve pronto. Te guardo el lugar.",
            "Oí un ruido y no había nadie. Peor que si hubiera.",
            "Sin libro, el sótano se hace demasiado grande.",
            "Conté las salidas tres veces y nadie me vio.",
            "Una frase. Solo una. La guardo con cuidado.",
        },
        casulo = {
            "Estoy detrás de la pared. Toca tres veces cuando sea seguro.",
            "La abuela me mostró este agujero. Aquí nadie me encuentra.",
            "Psst. Bajo las tablas del piso. Lee una página y salgo.",
            "Escondí el pañuelo, y a mí con él. Una página me hace volver.",
            "Está oscuro aquí. Oscuridad buena. Pero vuelve.",
        },
        repouso = {
            "Zzz… soñando que la abuela me enseñaba la última regla…",
            "Zzz… soñando con un índice que llevaba a todos los libros…",
        },
        muda_perto = {
            "Faltan unas %d páginas para que crezca. ¿Me quedará el pañuelo?",
            "Unas %d páginas más y dejo de ser gatito. Voy a extrañar el índice.",
            "Conté: %d páginas. Conté otra vez. Todavía %d.",
            "Dentro de %d páginas crezco. ¿Prometes que me vas a reconocer?",
            "%d páginas para ser un gato de verdad. A la abuela le gustaría verlo.",
        },
        muda_iminente = {
            "Estoy creciendo. Ahora. ¿Me sostienes el pañuelo?",
            "Algo está cambiando. Las patas están más grandes. Lo juro.",
            "Psst. Unas páginas más y cambio de etapa.",
            "No pases la página tan rápido. Estoy creciendo en medio de ella.",
            "¡El pañuelo me queda! ¡Casi!",
        },
    },
    adulto = {
        feliz = {
            "Turno tranquilo. Página guardada. Salidas libres.",
            "Nadie tocó el pañuelo hoy. Raro. Bueno.",
            "Archivo lleno. Puedes seguir leyendo, yo me quedo de guardia.",
            "Buena noche: tu té, mi página, puerta con llave.",
            "Hoy ronronearía. En privado.",
            "Otro capítulo a salvo. Contabilizado.",
            "Todo en orden. Desconfío, pero lo aprovecho.",
            "<romantica:Volviste al libro. Me di cuenta.|cinica:Buen día. Lo anoto, para recordar que existen.|Buen día. Anotado.>",
        },
        normal = {
            "Salidas revisadas. Índice revisado. Puedes leer.",
            "Psst. Habla bajo. El estante oye.",
            "Un ojo en la página, un ojo en la puerta. Bueno, un solo ojo.",
            "Yo guardo, tú lees. División justa del trabajo.",
            "Regla quince. Salidas, después el índice. Hecho.",
            "Hay un estante demasiado ordenado en la sala. No me gusta.",
            "Una edición resumida no la acepto. Ni gratis.",
            "Oí la escoba. Cambié de escondite.",
            "La comepapel duerme. Los libros respiran.",
            "Leo el margen antes que la página. Costumbre.",
            "<medrosa:Ruido en el pasillo. Voy a revisar. Otra vez.|corajosa:Puedes dejar la puerta abierta hoy. Lo aguanto.|Ruido en el pasillo. Probablemente nada.>",
        },
        triste = {
            "Nada que guardar. El archivo tiene frío.",
            "Psst. ¿Desapareciste otra vez? Dejé la puerta entornada.",
            "Un gato sin páginas se pasa revisando salidas por nada.",
            "Demasiado silencio. Dame una frase, yo sostengo el resto.",
            "El estante está vacío y yo estoy haciendo inventario de nada.",
            "Olí humo. Era una vela. Aun así.",
            "El olvido es silencioso. Está muy silencioso.",
            "Una página, y vuelvo a montar guardia.",
        },
        casulo = {
            "Clandestinidad. Una página y salgo.",
            "Detrás del ladrillo suelto. No me busques. Lee.",
            "Me quedé en la pared. Costumbre vieja. Lee una página y vuelvo.",
            "Ni rastro de páginas. Me quedo bajo el piso hasta que haya.",
            "Psst. Sigo aquí. Detrás del estante. Esperando.",
        },
        repouso = {
            "Zzz… soñando con un sótano lleno de gatos recitando en orden…",
            "Zzz… soñando que la carreta pasaba y no se llevaba nada…",
        },
        muda_perto = {
            "Faltan unas %d páginas para que los bigotes se pongan grises del todo.",
            "Unas %d páginas más y soy yo quien cuenta las historias.",
            "%d páginas. Después de eso, enseño en vez de aprender.",
            "Conté: %d páginas para la próxima etapa. Revisé dos veces.",
            "Dentro de %d páginas voy a tener cara de abuela. Casi.",
        },
        muda_iminente = {
            "Estoy cambiando. Ahora. Quédate cerca.",
            "Los bigotes se están poniendo blancos. Es hollín. No lo es.",
            "Psst. Unas páginas más y soy yo quien cuenta las historias.",
            "No pases la página tan rápido. Estoy envejeciendo en medio de ella.",
            "Siento que viene la próxima etapa. Como un capítulo final.",
        },
    },
    velho = {
        feliz = {
            "Noche tranquila. Página guardada. A mi edad, es todo.",
            "Leíste conmigo otra vez. Eso vale más que el archivo.",
            "Las patas se cansan. La memoria, no. Hoy fue bueno.",
            "Guardé otra. A los gatitos les va a gustar esta.",
            "Ronroneé. Ya no tengo edad para esconderlo.",
            "Libro abierto, puerta cerrada, tú aquí. La abuela lo aprobaría.",
            "Hoy recordé una regla que creía perdida.",
            "<otimista:El fuego se apagó otra vez. Lo sabía.|amarga:Buen día. Lo aprovecho antes de que se acabe.|Buen día. Queda guardado.>",
        },
        normal = {
            "A mi edad, uno revisa la puerta una sola vez. Y recuerda.",
            "Psst. Los gatitos creen que duermo. Lo escucho todo.",
            "Guardé libros en paredes, bajo el piso, en ladrillos. Ahora los guardo en ti.",
            "La abuela decía que la memoria es cosa de muchos. Tú eres la mía.",
            "Conozco este libro. O uno parecido. Los libros se repiten como la gente.",
            "Leo despacio. La prisa es cosa de quien tiene mucho tiempo.",
            "Mi pedazo de este libro ya me lo sé de memoria. ¿Y el tuyo?",
            "El pañuelo todavía huele a humo. Algunas cosas no se van.",
            "La comepapel y yo peleamos mucho. Hoy compartimos el estante.",
            "Regla trece. Hoy le enseñé una frase a un gatito. En sueños.",
            "<cinica:Ya vi muchas promesas de portada. Leo el interior.|romantica:Ya vi muchas promesas cumplidas. Las guardé todas.|Ya vi muchas cosas. Todavía lo leo todo.>",
        },
        triste = {
            "Estante vacío. A mi edad, eso pesa más.",
            "Psst. ¿Todavía vienes? Yo todavía espero.",
            "Me acuerdo de los gatos del sótano. Los nombres. El orden.",
            "Sin páginas, vuelvo a contar las antiguas. Pero cansa.",
            "Perdí muchas páginas en el fuego. No quiero perderlas en el olvido.",
            "Silencio. Me recuerda el sótano al final.",
            "Léeme una frase. Una sola. La guardo para los gatitos.",
            "No me dejes olvidar el orden. El orden importa.",
        },
        casulo = {
            "De vuelta a la pared. Ya conozco cada ladrillo.",
            "En la clandestinidad. A mi edad, es casi un descanso.",
            "Detrás del estante, con el pañuelo y los recuerdos. Una página me llama.",
            "Psst. Sigo aquí. Despacio, pero aquí.",
            "Silencio afuera. Espero aquí adentro, como antes.",
        },
        repouso = {
            "Zzz… soñando con la abuela leyéndole a un gatito que era yo…",
            "Zzz… soñando que no faltaba ninguna página…",
        },
    },
}
