--[[--
More diary for the Ash Cat, NOTAS DEL SÓTANO (Spanish), adapted from gato_banco/diario_mais_pt.lua (the
original): phase 3 of the parity with the silverfish. Appended at the end of gato_banco/diario_es.lua: each list
here goes after the ones chosen in batches 5b-1, 5b-2 and 5b-3. The blanks are those of
traca_banco/diario_pt.lua.
]]

return {
    dia = {
        magro = {
            "{n} páginas de “{livro}”. Poco, pero bien guardado.",
            "Solo {n} páginas de “{livro}”. Contrabando de bolsillo.",
            "{n} páginas de “{livro}”. Caben en una rendija.",
            "Un pedazo de “{livro}”: {n} páginas. Mejor que nada. Mucho mejor.",
        },
        normal = {
            "{n} páginas de “{livro}”. Puerta cerrada, archivo abierto.",
            "Guardamos {n} páginas de “{livro}”. Sin testigos.",
            "“{livro}”, {n} páginas. Un turno honesto.",
            "{n} páginas de “{livro}”, una por una, como mandaba la abuela.",
            "Otras {n} páginas de “{livro}” al escondite.",
        },
        banquete = {
            "{n} páginas de “{livro}”. El pañuelo ya no se cierra.",
            "Gran día: {n} páginas de “{livro}”. Tuve que soltar otro ladrillo.",
            "{n} páginas de “{livro}”. Los gatos del sótano harían fiesta.",
            "“{livro}” rindió {n} páginas. Las cargué todas con los dientes.",
        },
        enorme = {
            "{n} páginas de “{livro}”. Esto no es lectura, es una mudanza.",
            "{n} páginas en un solo día. Llevamos medio “{livro}” al sótano.",
        },
        dois_livros = {
            "{n} páginas. “{livro}” adelante, “{livro2}” de reserva.",
            "Dos libros, un pañuelo: “{livro}” y “{livro2}”. {n} páginas.",
        },
        horario = {
            madrugada = { "Leído de madrugada. El mejor turno.", "Después de medianoche, como los gatos del sótano.", "Todo a oscuras. Nadie vio." },
            manha = { "Leído con café y ventana.", "Turno de la mañana. Demasiada luz para secretos." },
            noite = { "Leído de noche, puerta cerrada.", "Fin del día, luz baja, salida revisada." },
        },
        fala = {
            filhote = { "Guardé una frase de {nome}: “{fala}”. La voy a repetir hasta dormirme.", "“{fala}”, dijo {nome}. Lo anoté en el pañuelo." },
            adulto = { "{nome}: “{fala}”. Anotado.", "“{fala}”, dijo {nome}. Va a la carpeta." },
            velho = { "{nome} dijo “{fala}”. La abuela diría lo mismo.", "Frase del día, de {nome}: “{fala}”. Se queda conmigo." },
        },
        novo = {
            "{nome} entró en la historia. Anoté la salida más cercana.",
            "Carpeta nueva: {nome}.",
            "Llegó {nome}. Todavía no sé de qué lado.",
            "Apareció {nome}. Le eché el ojo.",
        },
        novos2 = {
            "{nome} y {nome2} llegaron al mismo tiempo. Sospechoso.",
            "Dos carpetas nuevas: {nome} y {nome2}.",
            "Conocí a {nome} y {nome2}. Dos secretos, probablemente.",
        },
        evento = {
            morte = { "Hubo entierro. Guardé el nombre.", "Alguien se fue. Alguien tiene que recordar. Me toca a mí." },
            casamento = { "Alguien se casó. Anoté las promesas.", "Hubo altar y promesa. Voy a revisar al final." },
            viagem = { "Alguien partió. Revisé si se llevó el libro.", "Maletas, camino, despedida. Buen día para escapar." },
            carta = { "Hubo carta. La leí por encima del hombro.", "Una carta lo cambió todo. Las cartas hacen eso." },
            tempestade = { "Llovió todo el día en el libro. En el sótano, ni una gota.", "Trueno en el capítulo. Revisé las ventanas." },
            doenca = { "Alguien se enfermó. Me quedé cerca, en silencio.", "Fiebre en el capítulo. Vigilia toda la noche." },
            festa = { "Hubo fiesta. Me quedé en el rincón, cerca de la salida.", "Música, gente, ruido. Perfecto para que nadie me vea." },
            briga = { "Gritaron en el capítulo. Anoté quién empezó.", "Hubo pelea. Nadie oyó al más callado. Yo sí." },
            fuga = { "Alguien escapó. Anoté la ruta.", "Hubo fuga. Buena técnica. Anotado." },
            crime = { "Hubo crimen. Abrí una carpeta.", "Alguien hizo lo que no debía. Tengo las pistas." },
        },
        tema = { "Todo el día olió a cosas {de_tema}.", "Todo giró alrededor {de_tema}.", "El tema fue {tema}. Carpeta llena." },
        pesado = { "Mucho hollín hoy.", "Páginas que pesan en el pañuelo.", "Día oscuro de papel. Revisé las salidas dos veces." },
        leve = { "Páginas suaves. Nadie quemó nada.", "Lectura ligera. La abuela lo aprobaría." },
        fecho = {
            filhote = { "Mañana hay más.", "Pañuelo doblado, página guardada.", "A la abuela le gustaría el día de hoy." },
            adulto = { "Salidas revisadas.", "Archivado.", "Turno terminado." },
            velho = { "Una página más para los gatitos.", "Guardado. Como siempre.", "Otro día que no se perdió." },
        },
        fecho_escuro = {
            filhote = { "Dejé la luz encendida.", "Dormí cerca de la puerta." },
            adulto = { "Revisé la puerta dos veces.", "Ni rastro de humo. Aun así." },
            velho = { "Hay días que se guardan para no repetirlos.", "Pesó. Lo guardé igual." },
        },
        fecho_leve = {
            filhote = { "Hoy dio gusto guardar." },
            adulto = { "Sin humo. Raro. Bueno." },
            velho = { "Días así valen el sótano entero." },
        },
    },

    inicio = {
        generico = {
            "“{livro}” entró al sótano. Revisé el lomo.",
            "Abrimos “{livro}”. Primera página dos veces, como manda la Regla 4.",
            "Libro nuevo: “{livro}”. Carpeta nueva.",
            "“{livro}”. Huele bien. Veamos el resto.",
            "Empezó “{livro}”. Ya elegí mi escondite en él.",
        },
        autor = {
            "Primer libro de {autor}. Empiezo por las notas al pie.",
            "{autor}. Nombre nuevo en el archivo.",
            "Conociendo a {autor}. Por ahora, desconfío con educación.",
        },
        mesmo_autor = { "{autor} otra vez. La carpeta ya está abierta.", "Más {autor}. Reconozco el paso.", "Volvimos a {autor}. Lealtad." },
        largou = {
            "“{anterior}” quedó a la mitad. Ahora es “{livro}”. Anoté dónde nos quedamos.",
            "Cambiamos “{anterior}” por “{livro}”. Dejé un marcador allá. Por si acaso.",
            "Dejamos “{anterior}”. No lo olvido. Ahora: “{livro}”.",
        },
        relendo = {
            "Releyendo “{livro}”. Encontré cosas que no había visto.",
            "“{livro}” otra vez. Regla 10: no va a ser la misma historia.",
            "Volvimos a “{livro}”. Mi pedazo sigue ahí.",
        },
    },

    fim = {
        abertura = {
            "Fin de “{livro}”. Mi pedazo está guardado. El resto vive en ti.",
            "“{livro}” terminó. Archivado. Bueno, mi pedazo.",
            "Cerramos “{livro}”. Nadie vio. Perfecto.",
            "Última página de “{livro}”. La leí dos veces.",
        },
        nome = { "Carpeta: {nome}.", "En el fondo, era sobre {nome}.", "Si preguntan, fue {nome}." },
        protagonista = {
            filhote = { "{nome} me enseñó algo. Todavía no sé qué." },
            adulto = { "{nome} entró en la carpeta de los que valen." },
            velho = { "Les voy a contar de {nome} a los gatitos. A mi manera." },
        },
        mais_escuro = { "Más humo que “{outro}”.", "Pesó más que “{outro}”. Mucho más." },
        mais_leve = { "Más ligero que “{outro}”. Bien.", "Después de “{outro}”, este fue un descanso." },
        serie = {
            "{ordinal} libro seguido {de_tema}. ¿Alguien está eligiendo por ti? ¿O eres tú?",
            "{ordinal} libro {de_tema} seguido. Anotado, con recelo.",
        },
        traco = {
            amarga = { "Salí con una ilusión menos." },
            otimista = { "Salí con la brasa más encendida." },
            medrosa = { "Hoy voy a revisar las salidas dos veces." },
            corajosa = { "Salí caminando por el medio de la sala." },
            cinica = { "Anoté quién ganó con el final." },
            romantica = { "Guardé una carta de este en el pañuelo." },
            popular = { "Lo leí demasiado rápido. Me gustó demasiado." },
            erudita = { "Quiero la edición antigua de este." },
        },
        nota = {
            filhote = { "Le di {n} patitas de 5. Lo pensé bastante." },
            adulto = { "Nota: {n} ladrillos sueltos de 5." },
            velho = { "{n} brasas de 5. Sin prisa." },
        },
    },

    obsessao = {
        nova = {
            "Ando pensando {tema}. Abrí una carpeta solo para eso.",
            "Nueva obsesión: {tema_s}. Archivo abierto.",
            "Pienso {tema} hasta a oscuras. Alguien puso esto aquí.",
        },
        troca = {
            "Antes pensaba {antes}. Ahora pienso {agora}. Cambio de turno.",
            "Fuera {antes_s}, dentro {agora_s}. Ni tocó la puerta.",
            "Ya no pienso tanto {antes}. Ahora pienso {agora} por todas partes.",
        },
    },

    lembranca = {
        autor = {
            "{n}.º libro de {autor}. Ya reconozco la letra a oscuras.",
            "{autor} otra vez: el {n}.º. Carpeta gruesa.",
            "Más {autor}, el {n}.º. La lealtad tiene nombre.",
            "El {n}.º de {autor}. Los gatos del sótano también tenían autor favorito.",
        },
        aniversario = {
            "Un año desde “{livro}”. Mi pedazo sigue entero.",
            "Hace un año: “{livro}”. Recuerdo la primera página.",
            "“{livro}” cumplió un año en el archivo. Sin polvo.",
        },
        personagem = {
            "{nome} otra vez. La carpeta de “{livro}” sigue abierta.",
            "Conozco a {nome} desde “{livro}”. ¿Cambió? Voy a revisar.",
            "{nome} volvió. Desde “{livro}” no le quito el ojo de encima.",
        },
        recorde_longo = { "“{livro}” fue el más grande que cargamos. El sótano todavía lo recuerda.", "Nada pesó tanto como “{livro}”. Valió cada página." },
        recorde_rapido = { "Nunca guardamos nada tan rápido como “{livro}”.", "“{livro}” pasó volando. El mejor contrabando." },
        serie_tema = {
            "{n} libros seguidos {de_tema}. Veo un patrón. ¿Tú también?",
            "Otro libro {de_tema}: ya van {n}. Alguien eligió esto. Quizás tú.",
        },
    },
    -- the blend (BRAIN-EXPANSION §44, 27/11/2026): a note when the obsession's company changes
    mistura = {
        chega = { "Archivo principal: {tema_s}. Cajón de abajo: {comp_s}. Todo en orden." },
        fica = { "Cambié de tema. Pero guardé una carpeta sobre {comp_s} al fondo, por las dudas." },
        troca = { "Cajón de abajo cambiado: fuera {antes_s}, dentro {comp_s}." },
        sai = { "Vacié el cajón: fuera {antes_s}. En el archivo, solo {tema_s} otra vez." },
    },
}
