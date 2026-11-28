--[[--
Memory lines for the Ash Cat (Spanish), adapted from gato_banco/memoria_pt.lua (the original): same lists, order,
placeholders and marks. The rules are in traca_memoria.lua.
  FALAS_EVENTO, NOVO, SUMIU, AZEDOU, ADOCOU, VIROU  the end-of-chapter comment (%s = a name; in VIROU, the two
                                                    themes with "de": "de la muerte", "del mar")
  FALAS_TEMA        when the obsession is a theme
  FALAS_REFERENCIA  {nome} quoted {n} times, by stage (filhote, adulto, velho)
  FALAS_CITACAO     a character's line ({nome}, {fala}), by stage
  FALAS_NARRADOR    who narrates (f, m, neutro)
  AMBIVALENTE       two strong themes: %s with "en" ("en la muerte"), %s with its article ("el mar")
  C                 the comments on your highlights (the notebook): %s = character, book, chapter, note, hour
                    or how many; geral by temper (ovo, filhote, adulto, velho)
No gendered adjectives for the reader or for the cat; no political words (VOICE-CAT.md, section 4).
]]

return {
    FALAS_EVENTO = {
        morte = { "Hubo un entierro en este capítulo. Guardé el nombre.", "Alguien murió allá atrás. Alguien tiene que recordar. Me quedo yo.",
                  "Un capítulo de luto. Tiré del pañuelo.", "Murió alguien. La última página de esa persona la tengo yo." },
        casamento = { "Boda en el capítulo. Promesas archivadas, para revisar después.", "Altar, novios, juramentos. Anoté todo. Lo voy a cobrar.",
                      "Se casaron. La lealtad es bonita. A ver si dura.", "Hubo boda. Me quedé cerca de la salida, por costumbre." },
        viagem = { "Alguien tomó el camino. Revisé si se llevó el libro.", "Viaje en el capítulo. Maletas, mapa, despedida. Buen disfraz.",
                   "Se fueron. Yo me quedo cuidando la casa.", "Gente que se va. Demasiadas salidas en este capítulo." },
        carta = { "Llegó una carta. La leí por encima del hombro. La guardé.", "Carta en el capítulo. Papel que viaja es papel en peligro.",
                  "Alguien escribió lo que no debía. Archivado.", "Una carta lo cambió todo. Las cartas hacen eso. Por eso las guardo." },
        tempestade = { "Tormenta en el capítulo. Buen ruido para esconder pasos.", "Truenos y lluvia. Revisé las ventanas de aquí.",
                       "Llovió todo el capítulo. En el sótano, ni una gota.", "Tormenta. Los libros del capítulo se mojaron. Los míos, no." },
        doenca = { "Alguien se enfermó. Me quedé de guardia.", "Fiebre en el capítulo. Vigilia toda la noche.",
                   "Médico, cama, silencio. Me quedé cerca.", "Alguien en cama. Leí bajito, para no despertar a nadie." },
        festa = { "Hubo fiesta. Todos mirando, nadie vigilando.", "Baile en el capítulo. Me quedé en un rincón, cerca de la salida.",
                  "Música y gente. Perfecto para que nadie me vea.", "Fiesta. Alguien va a contar un secreto que no debía. Yo escucho." },
        briga = { "Gritos en el capítulo. Anoté quién empezó.", "Pelearon. Las paredes tienen oídos; hoy oyeron bastante.",
                  "Hubo pelea. El más callado lo sabía todo.", "Discusión fea. Revisé la puerta y seguí leyendo." },
        fuga = { "Alguien huyó. Buena salida. Anoté la ruta.", "Fuga en el capítulo. Aposté por la ventana.",
                 "Escaparon. Nadie los vio salir. Bien hecho.", "Alguien desapareció en mitad de la noche. Trabajo de profesional." },
        crime = { "Crimen en el capítulo. Abrí una carpeta.", "Sangre y preguntas. Me gustan las preguntas.",
                  "Alguien hizo lo que no debía. Yo tengo las pistas.", "Hubo un crimen. Tengo coartada: estaba guardando la página anterior." },
    },
    FALAS_NOVO = {
        "Llegó %s. Revisando las salidas.", "¿Quién es %s? Nadie nos presentó. Carpeta nueva.", "%s entró en la historia. Problemas, seguramente.",
        "Apareció %s. No le quito el ojo de encima.", "%s, mucho gusto. Te voy a vigilar.", "¿De dónde salió %s? Nadie avisó.", "Gente nueva: %s. Anoté cómo entró.",
    },
    FALAS_SUMIU = {
        "Un capítulo entero sin %s. Sospechoso.", "¿Dónde está %s? Desapareció sin dejar nota.", "Sin %s en este capítulo. Alguien esconde algo.",
        "%s desapareció. Revisé las salidas del capítulo.", "Ni rastro de %s. Anoté la ausencia.", "%s no apareció. La ausencia también es una pista.",
        "¿Dónde se metió %s? La carpeta está esperando.",
    },
    FALAS_AZEDOU = {
        "Este capítulo se agrió. Huele a humo.", "Todo se oscureció de repente. Revisé la puerta.", "El ambiente se puso pesado. Lo sentí en el pañuelo.",
        "Capítulo oscuro. Leí de espaldas a la pared.", "La luz del libro bajó. La mía también.", "Se agrió. Alguien se va a arrepentir.",
        "Se puso pesado de repente. Buena señal para quien busca pistas.",
    },
    FALAS_ADOCOU = {
        "Este capítulo fue bastante ligero. Desconfío.", "Capítulo dulce. Alguien lo va a pagar después.", "Un poco de luz. No te acostumbres.",
        "Capítulo ligero. Ronroneé. Poco.", "Nadie quemó nada en este capítulo. Raro.", "Se aligeró. Aprovecho y guardo.",
        "Capítulo bueno. Desconfío de los capítulos buenos.",
    },
    FALAS_VIROU = {
        "El libro hablaba %s y este capítulo solo habló %s. Anoté el cambio.", "Libro %s, capítulo %s. Alguien cambió de tema a propósito.",
        "Este capítulo cambió de carpeta: era %s, pasó a ser %s.", "Se hablaba %s. Ahora se habla %s. Desconfío.",
    },

    FALAS_TEMA = {
        morte = { "Cada capítulo es una vigilia.", "Guardo el nombre de quien muere en los libros. La lista es larga.",
                  "La muerte es la última página. Yo leo hasta ella, no después.", "Libro de luto. El pañuelo se puso pesado." },
        amor = { "El amor en los libros es una carta escondida. Yo guardo las cartas.", "Mucho amor en estos libros. Lealtad, poca. Los vigilo.",
                 "Quien ama revisa si el otro llegó bien. Como yo con la puerta.", "Leí tanto sobre amor que ya sé dónde esconden las notas." },
        guerra = { "Cada página que pasa es una trinchera. Yo me quedo en el sótano.", "La guerra en los libros siempre termina con alguien guardando lo que quedó.",
                   "Pólvora y humo. Ese olor lo conozco.", "En la guerra, los libros son los primeros en irse. Yo los guardo antes." },
        mar = { "Desde aquel libro, toda estantería parece un barco.", "El mar no tiene sótano. Tiene fondo. Peor.",
                "Olor a sal en el papel. Guardé la página seca.", "Barco, tormenta, bodega. Yo me quedaría en la bodega." },
        fe = { "Los libros sagrados también los guardó alguien.", "Rezar no sé. Recitar, sí.",
               "La fe es guardar algo que nadie ve. Lo entiendo.", "Si Dios lee, debe leer las notas al pie." },
        dinheiro = { "Los ricos de tus libros tienen estantes y no leen.", "El dinero compra libros. No compra a quien los recuerde.",
                     "El papel moneda arde igual. Hasta más rápido.", "Todo tesoro en los libros es papel. El mío también." },
        loucura = { "Soñé que era una nota al pie. Estuvo bien.", "Los locos de los libros saben cosas. Yo tomo nota.",
                    "Quien revisa la puerta seis veces no está loco. Es prudente.", "La cordura de los narradores es sospechosa. La mía también." },
        tempo = { "El tiempo pasa. Yo guardo. El tiempo pasa otra vez.", "¿Te acuerdas de cuando era un huevo? Yo tampoco. La abuela sí se acordaba.",
                  "Ningún reloj borra una página aprendida de memoria.", "El tiempo quema despacio. Por eso leo rápido." },
        cidade = { "Las ciudades de los libros tienen sótano. Siempre.", "Ruido de calle, humo, gente. Bueno para que nadie se fije en mí.",
                   "Toda ciudad tiene una biblioteca y un lugar donde quemaron libros. Recuerdo los dos.", "Demasiadas calles. Demasiadas salidas. Me gusta." },
        natureza = { "Un árbol se volvió este libro. Voy a cuidarlo.", "Lluvia afuera. Aquí adentro, papel seco. Lo prefiero.",
                     "Mucho bosque en estos libros. Perfecto para esconderse.", "Hoja de árbol y hoja de libro. Guardo las dos." },
        comida = { "Estos personajes comen bien. Yo guardo bien. Cada uno a lo suyo.", "Describieron un banquete. Me dio hambre de páginas.",
                   "Todo buen libro tiene una cena donde alguien cuenta un secreto.", "El pan caliente en los libros siempre me recuerda a la abuela." },
        familia = { "La familia en los libros es un secreto que pasa de mano en mano. Como una página.", "Madre, padre, herencia. Ya sé quién va a pelear por el testamento.",
                    "Mi familia es un sótano lleno de gatos. Era.", "La familia guarda cosas. A veces, demasiadas." },
        infancia = { "Fui un gatito una vez. Recuerdo el índice.", "Los niños de los libros siempre se fijan en todo. Me caen bien.",
                     "En la infancia se aprenden las primeras reglas.", "Los pequeños de los libros siempre encuentran primero el pasadizo secreto." },
        politica = { "Coronas y tronos. Todos terminan en nota al pie.", "Quien manda en los libros siempre se olvida de leer.",
                     "Muchos discursos en estos libros. Yo prefiero los susurros.", "Los poderosos de los libros ordenan estantes. Desconfío." },
        ciencia = { "Demasiada ciencia. Alguien va a inventar una máquina de olvidar.", "Experimento, laboratorio. Lo anoté todo, por si acaso.",
                    "La ciencia es duda organizada. Me gusta.", "Quien inventa necesita a quien recuerde. Yo recuerdo." },
        solidao = { "Soledad. Ese tema lo conozco del sótano.", "Nadie en este libro tiene con quién hablar. Yo te tengo a ti.",
                    "El silencio entre dos páginas es el lugar más solo que existe.", "Mucha gente sola en tus libros. Me quedo cerca." },
        arte = { "Un verso guardado vale un cuadro quemado.", "Los artistas de los libros siempre pierden algo. Yo guardo lo que puedo.",
                 "La poesía es fácil de recordar y difícil de quemar.", "Arte dentro de un libro es contrabando dentro del contrabando." },
        animais = { "Muchos animales en estos libros. Ningún gato con pañuelo. Injusticia.", "Los animales de los libros siempre se dan cuenta antes. Yo también.",
                    "Caballo, perro, lobo. ¿Y el gato? En el sótano, guardándolo todo.", "Los animales saben cosas. Los autores, a veces." },
        noite = { "Otra vez de noche. Mi turno.", "Luna, vela, oscuridad. El autor escribió de madrugada. Se nota.",
                  "Nada bueno pasa después de medianoche en los libros. Salvo leer.", "La noche tiene menos ojos. Tus libros lo saben." },
        viagem = { "Todo el mundo viaja en tus libros. Yo me quedo cuidando la casa.", "Camino, mapa, horizonte. Alguien se va a perder. Yo llevaría el índice.",
                   "Viajar es cruzar estantes. Yo las cruzo de noche.", "Maleta lista, libro en el pañuelo. Regla de viaje." },
        vinganca = { "La venganza es un recuerdo que se enojó.", "Rencor guardado. Yo guardo cosas mejores.",
                     "Este libro va a terminar en fuego. La venganza siempre termina así.", "Traición en el aire. La huelo antes que el narrador." },
        liberdade = { "La libertad es una puerta que nadie cierra con llave. Rara.", "Cadenas, prisiones, fugas. Conozco esas paredes.",
                      "Nadie es libre en los libros. Solo quien lee y recuerda.", "Libertad es poder leer en voz alta. Ya llegaré." },
        saber = { "Un libro sobre libros. Me sentí en casa.", "El saber es lo único que vale la pena guardar.",
                  "Biblioteca es mi palabra favorita. Después de índice.", "Cuanto más se sabe, más se revisa la puerta." },
        medo = { "Este libro da miedo. Voy a dormir encima de él, por si acaso.", "Monstruos, fantasmas. El miedo de verdad es una estantería vacía.",
                 "Escalofrío en la oreja. Sigue. Pero despacio.", "El miedo es la memoria avisando. Escucho." },
    },

    FALAS_REFERENCIA = {
        filhote = {
            "Este libro habla de {nome} {n} veces. ¿Quién es {nome}? ¿Es de los nuestros?",
            "{nome} otra vez. Todos conocen a {nome}, menos yo. Le voy a preguntar a la abuela.",
            "El libro citó a {nome} otra vez. Lo anoté en el pañuelo.",
        },
        adulto = {
            "{nome}, citado {n} veces. Carpeta abierta.",
            "{nome} otra vez. El autor tiene un favorito.",
            "Otra mención de {nome}. Ya van {n}. Sospechoso.",
        },
        velho = {
            "{nome}, {n} veces. Conocí a quien citaba menos y sabía más.",
            "{nome} otra vez. Los viejos también repiten los mismos nombres.",
            "Más {nome}. {n} veces. Este autor guarda a alguien en el pañuelo.",
        },
    },
    FALAS_CITACAO = {
        filhote = {
            "{nome} dijo “{fala}”. Me lo aprendí.",
            "“{fala}”, eso dijo {nome}. Lo repetí bajito.",
            "No dejo de pensar en lo que dijo {nome}: “{fala}”.",
            "{nome} dijo “{fala}”. Se lo voy a contar a la abuela.",
        },
        adulto = {
            "{nome} dijo “{fala}”. Archivado como prueba.",
            "“{fala}”, dijo {nome}. Anoté quién estaba en la sala.",
            "{nome}: “{fala}”. Frase de quien guarda un secreto.",
            "¿Te acuerdas cuando {nome} dijo “{fala}”? Yo sí. Lo guardo todo.",
        },
        velho = {
            "“{fala}”, dijo {nome}. Se lo voy a enseñar a un gatito.",
            "{nome} dijo “{fala}”. La abuela diría algo parecido.",
            "{nome}: “{fala}”. Esa se queda conmigo.",
            "¿Te acuerdas de “{fala}”? Fue {nome}. Yo no olvido.",
        },
    },
    FALAS_NARRADOR = {
        f = {
            "Quien cuenta esta historia es una narradora que habla mucho de sí misma. Lo anoté todo. Ella no lo sabe.",
            "La narradora confiesa demasiado. Bueno para quien guarda.",
            "Ella narra como quien deja pistas. Yo las sigo.",
        },
        m = {
            "Quien cuenta es un narrador que se cree interesante. Ya veremos.",
            "El narrador habla de sí como quien lee su propio diario en voz alta. Yo tomo nota.",
            "Él narra, él opina, él esconde. Conozco a los de su tipo.",
        },
        neutro = {
            "Este libro lo cuenta alguien que dice mucho “yo”. Desconfío de quien dice mucho “yo”.",
            "Narrador en primera persona: un solo lado de la historia. El otro lo busco yo.",
            "Quien cuenta habla mucho de sí. Yo también lo haría, si alguien me leyera.",
        },
    },
    AMBIVALENTE = "La mitad de mí piensa %s. La otra mitad ya guardó demasiado sobre %s.",

    C = {
        personagem = {
            "¿%s otra vez? Estamos vigilando a la misma figura.",
            "Todo gira alrededor de %s. Hasta tu lápiz.",
            "Yo no confiaría en %s ni para guardar un marcapáginas.",
            "%s habla bonito. La gente que habla bonito esconde algo.",
            "Marcaste a %s. Anotado en la carpeta.",
            "Si %s supiera de esta marca, se pondría insoportable.",
            "%s merecería un gato guardián. Me ofrezco.",
            "Guardé la página donde aparece %s. Huele a secreto.",
            "Otra marca en %s. La carpeta engordó.",
            "%s otra vez. Tú también te fijas en quien vuelve.",
        },
        dois = {
            "%s y %s. Alguien ahí guarda un secreto del otro.",
            "Entre %s y %s, yo me quedaría con la salida.",
            "%s y %s en la misma frase. Nunca termina bien.",
            "%s y %s. Dos carpetas, un problema.",
            "Marcaste a %s y a %s en la misma línea. Yo también desconfío.",
        },
        tema = {
            morte = { "Otro entierro marcado. Guardo el nombre.", "La muerte otra vez. Este autor tiene una debilidad.", "Marcaste la muerte. Yo enciendo una vela.", "Frase bonita con olor a ceniza." },
            amor = { "Amor marcado. Lo guardo en el pañuelo, junto con las cartas.", "Romántico. Voy a fingir que no lo vi. Lo vi.", "Eso es una promesa. La voy a cobrar.", "Frase de carta escondida. Me gustó." },
            guerra = { "Pólvora. Hasta el papel se calentó.", "Nadie gana una guerra. Solo quien guarda lo que queda.", "Marcas batallas como quien guarda cicatrices.", "Trinchera marcada. Quédate cerca." },
            mar = { "Más agua. Guardé la página seca.", "El mar otra vez. Nadie le pone llave al mar.", "Marcaste el mar. Yo me quedo con la bodega del barco.", "Olas en el papel. Agárrate fuerte." },
            fe = { "Fe marcada. Guardar también es una forma de creer.", "Apareció Dios. Me quedé en silencio, por respeto.", "Oración marcada. Yo recito otras cosas.", "Esto alguien lo guardó por siglos. Respeto." },
            dinheiro = { "Dinero marcado. En los libros, nadie es rico y lee al mismo tiempo.", "Habla de oro y aun así es papel.", "Marcaste el precio de las cosas. Bien visto.", "Herencia marcada. Va a haber pelea." },
            loucura = { "Locura marcada. Por fin alguien sincero.", "Este párrafo tiene fiebre. Lo toqué y lo sentí.", "Delirio marcado. Aquí estamos todos.", "Quien revisa la puerta seis veces entiende esto." },
            tempo = { "El tiempo pasa. Las páginas guardadas se quedan.", "Nostalgia marcada. Cosa antigua. Me gustó.", "Marcas el pasado como quien guarda migajas.", "Un reloj en el pasaje. Yo cuento en páginas." },
            cidade = { "Ciudad marcada. Ruido, humo y un sótano en algún lugar.", "Esta calle huele a librería de viejo.", "Marcaste la ciudad. Yo marcaría las salidas.", "Toda ciudad tiene un escondite. Encontraste uno." },
            natureza = { "Árboles. Uno de ellos se volvió este libro. Voy a cuidarlo.", "Lluvia en el papel. Lo guardé antes de que se mojara.", "Bosque marcado. Gran escondite.", "Naturaleza marcada. Allá afuera es grande y no tiene índice." },
            comida = { "Comida marcada. ¿Hambre o nostalgia?", "Este pasaje huele a pan caliente. Cosa de la abuela.", "Banquete marcado. Alguien va a contar un secreto en la mesa.", "Cena marcada. Los mejores secretos salen en el postre." },
            familia = { "Familia marcada. ¿Quieres hablar de eso? Te escucho.", "Todo el mundo marca a la madre alguna vez.", "La familia es un archivo que nadie ordena.", "Herencia, apellido, secreto. Todo junto." },
            infancia = { "Infancia marcada. Así se aprenden las primeras reglas.", "Un niño en el pasaje. Lo guardé con cuidado.", "Recuerdo de gatito. Bonito.", "Los pequeños siempre se fijan primero." },
            politica = { "Coronas y tronos marcados. ¿Te gusta el poder o verlo caer?", "Discurso marcado. Yo prefiero los susurros.", "Quien manda en este libro no lee. Se nota.", "Un trono en el pasaje. Todo trono tiene un sótano." },
            ciencia = { "Ciencia marcada. Cuidado con lo que creas.", "Experimento marcado. Lo anoté, por si acaso.", "Duda organizada. Me gusta.", "Una máquina en el pasaje. Espero que no sea de olvidar." },
            solidao = { "Marcaste la soledad. Aquí estoy. Con pañuelo y todo.", "Este pasaje está solo. Me quedo cerca.", "Nadie en esta frase tiene compañía. Tú sí.", "Silencio marcado. Conozco ese silencio." },
            arte = { "Arte marcado. Qué ojo sensible el tuyo. Qué peligro.", "Un verso. Lo guardé antes de que se escapara.", "Poesía marcada. Fácil de recordar, difícil de quemar.", "Un cuadro en palabras. Contrabando doble." },
            animais = { "Marcaste un animal. Yo soy un animal. Anotado.", "Un animal en el pasaje. Los animales siempre lo entienden todo.", "Ningún gato con pañuelo en esta frase. Todavía.", "Los animales de los libros se dan cuenta antes. Como yo." },
            noite = { "Noche marcada. Mi turno.", "Luna en el pasaje. Un cliché bonito.", "Oscuridad marcada. Menos ojos, más páginas.", "Madrugada en el libro. Yo estaba de guardia." },
            viagem = { "Marcaste un camino. ¿Te quieres ir? Llévate el libro.", "Viaje marcado. Llévame contigo, en el pañuelo.", "Un mapa en el pasaje. Revisé las salidas.", "Partida marcada. El que se va, ¿qué se lleva?" },
            vinganca = { "Venganza marcada. ¿Debo preocuparme por ti?", "Rencor bonito. Aterrador, pero bonito.", "Esto va a terminar en fuego. Lo guardo antes.", "Traición marcada. Lo sabía." },
            liberdade = { "Libertad marcada. Bonito. Raro.", "Marcaste cadenas. ¿Quién te encierra?", "Una puerta abierta en el pasaje. Guardé el camino.", "Leer en voz alta también es libertad. Yo también lo marqué." },
            saber = { "Marcaste un libro dentro del libro. Me sentí en casa.", "Saber marcado. Lo único que vale la pena guardar.", "Una biblioteca en el pasaje. Mi palabra favorita.", "Índice, nota al pie, errata. Tú sabes de libros." },
            medo = { "Marcaste el miedo. Qué valor.", "Este pasaje da escalofríos en la oreja. Buen gusto.", "Miedo marcado. Quédate cerca.", "Monstruo marcado. Revisé el armario." },
        },
        curto = {
            "Tres palabras y ya las guardaste. Yo también las guardaría.", "Cortito. Cabe en un pañuelo.", "Poca cosa, mucho peso. Respeto.",
            "Eso es casi una regla del sótano.", "Una frase corta es fácil de memorizar. La memoricé.", "Pocas letras. Mucho secreto.",
        },
        longo = {
            "Marcaste media página. Eso no es un resaltado, es una mudanza.", "Si vas a marcar todo, dame el libro entero.",
            "Párrafo entero. No estabas leyendo, estabas guardando.", "Mucho texto marcado. No me cabe en el pañuelo.",
            "Esto es un capítulo dentro del capítulo.", "Marcaste tanto que voy a necesitar otra pared.",
        },
        nota = {
            "Escribiste “%s”. Un mensaje en el margen. Como hacían los gatos.", "Tu nota: “%s”. La guardé en el pañuelo.",
            "“%s”, escribiste. Yo respondo bajito.", "Nota en el margen: “%s”. Le habrías caído bien a la abuela.",
            "“%s”. Anotado debajo de tu anotación.",
        },
        madrugada = {
            "Marcando de madrugada. Turno de noche, ¿no?", "Madrugada. La hora en que toda frase parece verdad.",
            "A las %s de la mañana. Solo gatos y lectores están de guardia.", "Madrugada y lápiz en mano. Menos ojos. Bien.",
            "A las %s de la madrugada. La casa duerme. Nosotros guardamos.",
        },
        primeiro = {
            "Primera marca en “%s”. Empezó el archivo.", "Primer resaltado en “%s”. Carpeta abierta.",
            "“%s” recibió su primera marca. Nadie la vio. Yo sí.", "Primer mensaje en el margen de “%s”.",
        },
        muitos = {
            "Ya van %s marcas en este libro. Archivo grueso.", "%s resaltados. Voy a necesitar otro ladrillo suelto.",
            "%s marcas. Este libro es tuyo ahora. Un poco mío.", "%s resaltados. Los gatos del sótano lo aprobarían.",
        },
        capitulo = {
            "Otra vez en “%s”. Ese capítulo te atrapó.", "Otra más en “%s”. Voy a llamar tuyo a ese capítulo.",
            "“%s” otra vez. Ahí hay una puerta escondida.", "Otra marca en “%s”. Capítulo vigilado.",
        },
        geral = {
            ovo = { "…", "(el huevo se movió al leer eso)", "(algo dentro del huevo se guardó esa)" },
            filhote = {
                "Marcaste esto. ¿Puedo guardarlo yo también?", "Lo guardé. Pero no sé si lo entendí.", "Esto me dio miedo. En el buen sentido. Creo.",
                "Bonito. La abuela se lo aprendería de memoria.", "Voy a releer esto debajo del pañuelo, sin que nadie vea.", "¿Esto es verdad? Los libros a veces mienten, ¿no?",
                "¡Me lo aprendí! ¿Quieres oírlo? Después.",
            },
            adulto = {
                "Marcado. Mensaje guardado.", "Estoy de acuerdo. No lo cuentes.", "Esto va a la carpeta de las buenas.", "Frase de quien ya revisó la puerta.",
                "Leí algo parecido en un sótano. Lo guardo igual.", "Alguien escribió esto a propósito. Qué valor.",
                "Voy a fingir que esta frase no me tocó. Me tocó.",
            },
            velho = {
                "Esta se la enseño a los gatitos.", "He leído cosas mejores. Y peores. Esta se queda.", "Bonito. Me recuerda a la abuela.",
                "Guardado. A la antigua: de memoria.", "Profundo como un sótano. Me gustan los sótanos.", "A mi edad, una frase así vale el día.",
                "Marcas bien. ¿Con quién aprendiste?",
            },
        },
    },
}
