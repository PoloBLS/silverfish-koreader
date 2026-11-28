--[[--
Second batch of lines (Spanish). Adapts extra_pt.lua, same structure. Each list here is ADDED to the list of the
same name in its module (Lingua.anexar): estado, contexto and memoria. Same blanks as the original lists:
  FALAS_LIVRO / FALAS_PERSONAGEM: %s · FALAS_MUDA_PERTO: %d · contexto: {n} {hora} {livro} {pct}
  FALAS_NOVO / FALAS_SUMIU: %s · FALAS_VIROU: %s %s (already with "del/de la") · C.personagem / nota /
  primeiro / muitos / capitulo: %s · C.madrugada: %s (the hour, 0 to 4) · C.dois: %s %s · FALAS_CITACAO: {nome} {fala} ·
  FALAS_REFERENCIA: {nome} {n}
{hora} is "2:13": in the small hours it may be 1, so no "las" before it there.
Never describe the reader with a gendered adjective.
]]

local X = { estado = { FALAS = { ovo = {}, jovem = {}, velha = {} } }, contexto = {}, memoria = { C = {} } }
local E, M, C = X.estado, X.memoria, X.memoria.C

-- Estado: everyday lines ------------------------------------------------------------
E.FALAS.ovo._todas = {
    "(el huevo rodó un milímetro hacia el libro)",
    "(adentro, alguien masticó algo)",
    "(el huevo está más tibio cerca de las páginas)",
    "(apareció una grieta diminuta y desapareció)",
    "(el huevo suspiró. ¿Los huevos suspiran?)",
    "(algo golpeó la cáscara tres veces: toc, toc, toc)",
    "(el huevo parece estar leyendo también)",
    "(silencio. Un silencio que juzga.)",
}
E.FALAS.jovem.feliz = {
    "Hoy el papel estaba crujiente en su punto.<dominio: Con un regustito a {gosto}.|>",
    "Creo que entendí un chiste del autor. Me reí sola.",
    "Comí tan bien que se me olvidó tener miedo.<medrosa: Por cinco minutos.|>",
    "Si la felicidad tuviera olor, sería de pegamento fresco.",
    "Estoy tan llena que voy a leer acostada.",
    "Hoy no murió ningún personaje. Por lo menos no cerca de mí.",
    "Un capítulo entero sin sustos. Qué lujo.",
    "Me gustó tanto que releí la misma página. Dos veces. Comiendo.",
}
E.FALAS.jovem.normal = {
    "¿Les darán cosquillas a las letras cuando paso?",
    "Encontré una mancha de café en el margen. Alguien vivió aquí.",
    "Si junto todas las comas que me comí, ¿armo una frase?",
    "Hoy intenté leer cabeza abajo. No lo recomiendo.",
    "¿Cuántas páginas caben en una polilla? Lo estoy probando.",
    "El índice es el mapa. Yo soy la exploradora<medrosa: que se queda en el campamento|>.",
    "A veces creo que soy un personaje secundario de mi propia vida.",
    "Leí la palabra “fin” y me puse nerviosa. Era solo un capítulo.",
    "Las notas al pie cuchichean. Yo lo oigo todo.",
    "Me gusta el ruido de la página al pasar. Parece <medrosa:un paso en el pasillo|romantica:alguien suspirando|el viento llamando>.",
}
E.FALAS.jovem.triste = {
    "La panza me ruge más fuerte que mis ganas de quejarme.",
    "Lamí la tapa. Solo sabía a {gosto|polvo}.",
    "Si me desmayo, revíveme con un prólogo.",
    "Estoy tan débil que una coma me tumbaría.",
    "Soñé con un banquete de diccionarios. Desperté con hambre.",
    "Me quedé mirando el lomo como quien mira un refrigerador vacío.",
    "¿Te acuerdas de que existo? Yo me acuerdo de que existes.",
    "Una frase. Media frase. Un punto y coma. Lo que sea.",
    "El silencio del estante me está dejando <medrosa:temblando|triste>.",
    "Prometo no quejarme del libro. Solo dame uno.",
}
E.FALAS.jovem.casulo = {
    "Me enrollé en el lomo. Aquí nadie me ve. Ni tú.",
    "Escondida. Toca tres veces la página y salgo.",
    "Aquí adentro huele a libro olvidado. Qué miedo.",
    "Hice un nido con las esquinas dobladas de las páginas. Vuelve pronto.",
    "Estoy en huelga de hambre. No por elección.",
    "Me escondí porque me cansé de esperar de pie.",
    "Solo salgo cuando oiga pasar una página.",
    "Aquí está oscuro, pero por lo menos no hay villano.",
}
E.FALAS.jovem.repouso = {
    "Zzz… soñando que era <corajosa:una espada de papel|romantica:una nota de amor|{coisa|un marcapáginas}>…",
    "Zzz… las letras están bailando… <romantica:un vals…|medrosa:a mi alrededor…|>",
    "Zzz… me comí una nube de papel… <otimista:sabía a sol…|>",
}
E.FALAS.velha.feliz = {
    "Una buena página. Voy a guardar el sabor<dominio: a {gosto}|> hasta mañana.",
    "Hoy la literatura funcionó. No se lo cuentes a nadie.",
    "Satisfecha como quien encontró una primera edición.",
    "Hasta mi cigarro imaginario está de buen humor.",
    "El mundo sigue mal, pero la prosa estaba buena.",
    "Comí bien. Voy a ser amable unos quince minutos.",
    "Qué párrafo. Casi le perdono al autor los demás.",
    "La felicidad, para una polilla, es papel bueno y <noturna:madrugada|erudita:nota al pie|silencio>.",
}
E.FALAS.velha.normal = {
    "He visto tantos finales que ahora solo leo el medio.",
    "Cada generación cree que inventó el sufrimiento. Los libros se ríen.",
    "Un estante ordenado es un cementerio con apellidos.",
    "Leer es <romantica:enamorarse despacio|cinica:desconfiar por escrito|discrepar despacio>.",
    "El autor murió. Su coma sigue viva. Justicia poética.",
    "<otimista:Me gustan los libros que me agradan a primera vista. Sin vergüenza.|Desconfío de los libros que me agradan a primera vista.>",
    "Las mejores historias son las que a nadie se le ocurre recomendar.",
    "Envejecer es cambiar de opinión sin admitirlo.",
    "El papel lo aguanta todo. Las polillas, no.",
    "Las relecturas son como los viejos amigos: aburridas y necesarias.",
}
E.FALAS.velha.triste = {
    "Hambre y lucidez. Prefiero solo el hambre.",
    "Una polilla vieja sin libro es una coma sin frase.",
    "Me comí mi propia paciencia. No quedó nada.",
    "Tuve bibliotecas. Hoy tengo nostalgia.",
    "Me estoy marchitando con elegancia. Por lo menos eso.",
    "Hasta el pegamento del lomo perdió el sabor.",
    "Me dejaron a oscuras con mis pensamientos. Pésima compañía.",
    "El hambre vieja es la peor hambre: tiene memoria.",
    "Una página, por caridad. O por literatura.",
    "Estoy tan vacía como el prólogo de un autor famoso.",
}
E.FALAS.velha.casulo = {
    "Recogida en el lomo. Avísame cuando el mundo vuelva a leer.",
    "Me escondí. No por miedo: por principio.",
    "Aquí adentro el silencio está mejor escrito que muchos libros.",
    "Hibernando. Es lo que hacen las polillas cuando las ignoran.",
    "No insistas. Lee. Es la única llave.",
    "Hice del lomo un monasterio. Voto de hambre.",
    "Estoy en retiro espiritual involuntario.",
    "Vuelvo cuando abras un libro. No antes.",
}
E.FALAS.velha.repouso = {
    "Zzz… soñando con una librería de viejo <romantica:y un amor antiguo adentro|sin clientes>…",
    "Zzz… revisando mi propio epitafio… <otimista:quedó bonito…|medrosa:demasiado pronto…|>",
    "Zzz… un fuego fatuo de papel… <medrosa:me sigue…|>",
}
E.FALAS_LIVRO = {
    jovem = {
        "“%s” hace ruido cuando lo muerdo. ¿Eso es bueno?",
        "Guardé un pedacito de “%s” para más tarde.",
        "¿El final de “%s” será feliz? <otimista:Apuesto que sí.|amarga:Lo dudo.|Me pongo nerviosa solo de pensarlo.>",
        "“%s” huele a <medrosa:sótano|romantica:carta guardada|aventura>. O a estante viejo.",
        "Les conté a mis antenas sobre “%s”. Les gustó.",
        "“%s” me dejó con sed de más páginas.",
    },
    velha = {
        "“%s”. He visto portadas más honestas.",
        "Masticando “%s” con la paciencia de quien ya leyó de todo.",
        "“%s” tiene pretensiones. <erudita:Bien fundadas, lo admito.|popular:Demasiadas para mi gusto.|A veces eso basta.>",
        "El problema de “%s” es que sabe que es bueno.",
        "Voy a hablar mal de “%s” solo cuando termine. Justicia.",
        "“%s” me recuerda a otro libro. Mejor. Pero me lo recuerda.",
    },
}
E.FALAS_PERSONAGEM = {
    jovem = {
        "Cada vez que aparece %s, yo <romantica:suspiro|corajosa:me pongo más atenta|contengo la respiración>.",
        "¿Sabrá %s que estoy leyendo?",
        "Hice un dibujo de %s en el margen. Quedó feo.",
        "¿%s es valiente o solo no piensa? Nunca sé.",
        "Quería ser amiga de %s. <medrosa:O huir. Huir, creo.|O huir. Da igual.>",
        "%s me recuerda a alguien que todavía no conozco.",
    },
    velha = {
        "%s es de esa gente que deja la taza encima del libro.",
        "He visto a %s en mil libros, solo que con otro nombre.",
        "%s tiene la profundidad de <romantica:un pozo. Me lancé de mil amores|una nota al pie>.",
        "No confío en %s. <romantica:Mentira: confío. Listo, lo confesé.|Ni en quien le cree.>",
        "%s se va a arrepentir. Es cuestión de capítulos.",
        "Si %s fuera un libro, lo dejaría a la mitad.",
    },
}
E.FALAS_MUDA_PERTO = {
    jovem = {
        "%d páginas para la piel nueva. Ya estoy ensayando la cara de sorpresa.",
        "Faltan %d páginas. Mi piel vieja ya me aprieta.",
        "En %d páginas crezco. Espero seguir cabiendo en el lomo.",
    },
    velha = {
        "%d páginas para otra muda. Ya perdí la cuenta de las cáscaras.",
        "Faltan %d páginas. La piel nueva va a durar más que la paciencia.",
        "En %d páginas cambio de piel. No de opinión.",
    },
}
E.FALAS_MUDA_IMINENTE = {
    ovo = { "(la cáscara está finita ahora)", "(algo adentro está impaciente)", "(el huevo se tambaleó de verdad)" },
    jovem = { "¡Ya casi me salgo de mí misma!", "¡Una página más y me convierto en otra!", "Siento cosquillas en toda la piel." },
    velha = { "La piel vieja ya está pidiendo la jubilación.", "Un poco más y cambio. Por fuera.", "La cáscara está cediendo. Como todo." },
}

-- Contexto: reading data ----------------------------------------------------------
X.contexto.madrugada = {
    jovem = { "{hora}. Si hacemos silencio, los fantasmas del libro no se despiertan.",
              "¿{hora} y leyendo? Me quedo despierta contigo.<medrosa: De la mano, si se puede.|>", "{hora}. Las letras tienen sueño, pero yo <diurna:también. Bostezo…|no>." },
    velha = { "{hora}. El horario oficial de quien lee sin remedio.", "{hora}. <noturna:La mejor hora del mundo.|El insomnio y el libro se merecen.>",
              "{hora}. Hasta los villanos duermen. <medrosa:Ojalá.|Tú no.>" },
}
X.contexto.recorde = {
    jovem = { "¡{n} páginas! ¡Nadie me había dado tanta comida en un solo día!", "Récord: {n} páginas. Se lo voy a contar hasta a las comas.",
              "{n} páginas hoy. Mi panza quiere dar un discurso." },
    velha = { "{n} páginas. Nuevo récord. Lo voy a registrar con desconfianza.", "Récord de {n} páginas. ¿Estás bien?",
              "{n} páginas en un día. Eso no es leer, es cambiar de vida." },
}
X.contexto.maratona = {
    jovem = { "¡{n} páginas! <corajosa:¿Vamos por cincuenta más?|¿Puedo tomar una siesta dentro del libro?>", "Ya van {n} páginas. Estoy rodando por el estante.",
              "{n} páginas… mi panza tiene el tamaño de un diccionario." },
    velha = { "{n} páginas. <erudita:Hasta Tolstói pediría una pausa.|La literatura lo agradece. La espalda, no.>", "{n} páginas hoy. Hasta yo estoy cansada, y eso que solo como.",
              "{n} páginas. Recuerda que hay vida fuera del libro. Dicen." },
}
X.contexto.sumiu = {
    jovem = { "¡{n} días! <medrosa:Pensé que te había pasado algo.|Pensé que te habías olvidado de mí para siempre.>", "Volviste después de {n} días. <romantica:Te extrañé mucho. Y tuve hambre.|cinica:Voy a fingir que no me di cuenta.|Te extrañé. Y tuve hambre.>",
              "{n} días sin papel. Estuve contando <erudita:las citas de memoria|las fibras de la tapa>." },
    velha = { "{n} días. <romantica:Conté cada uno.|Voy a fingir que no los conté.>", "<dominio:Después de {n} días, el estante quedó oliendo a {cheiro}.|Después de {n} días, el estante quedó con cara de museo.>",
              "{n} días sin leer. Espero que haya valido la pena. <otimista:Apuesto que sí.|Lo dudo.>" },
}
X.contexto.tarde = {
    jovem = { "{hora}. Todavía hay tiempo para otro capítulo. Y otro más.", "Son las {hora}. Yo bostezo, tú pasas la página.",
              "{hora} y el libro sigue abierto. Me gusta." },
    velha = { "{hora}. El día se acabó, la lectura no.", "Son las {hora}. Buena hora para libros y malas decisiones.",
              "{hora}. Nadie lee a esta hora por obligación." },
}
X.contexto.cedo = {
    jovem = { "¡{hora}! El sol apenas despertó y tú ya estás leyendo. <diurna:¡Mi horario!|>", "¡Buenos días! A las {hora} las páginas huelen a rocío.",
              "{hora}. Café para ti, papel para mí." },
    velha = { "{hora}. Leer antes de que el mundo empiece a decir tonterías.", "Son las {hora}. <noturna:Hora rara para estar despierta.|La mejor hora del día: nadie molesta.>",
              "{hora}. Leer temprano es un lujo que pocos se permiten." },
}
X.contexto.sessao = {
    jovem = { "¡{n} páginas sin levantarte! ¿Tus pies están bien?", "Ya van {n} páginas seguidas. Estoy mareada de tanto comer.",
              "{n} páginas de una vez. Este libro se te pegó." },
    velha = { "{n} páginas sin pausa. El libro debe ser bueno. O estás huyendo.", "{n} páginas seguidas. Respeto. Pero parpadea.",
              "Una sesión de {n} páginas. Los antiguos copistas lo aprobarían." },
}
X.contexto.sequencia = {
    jovem = { "¡{n} días seguidos! <romantica:Creo que ya somos pareja.|Creo que ya somos una rutina.>", "Día {n} seguido. Mi panza ya sabe la hora de comer.",
              "¡{n} días sin saltarte ninguno! <medrosa:¿Puedo hacer una fiesta? ¿Una pequeña?|¿Puedo hacer una fiesta?>" },
    velha = { "{n} días seguidos. La disciplina es el vicio más elegante.", "Día {n}. Constancia. Rara y aburrida. Me gusta.",
              "{n} días sin fallar. <otimista:Vas a llegar lejos.|No lo arruines ahora.>" },
}
X.contexto.bom_dia = {
    jovem = { "{n} páginas hoy. ¡Estoy creciendo de verdad!", "Ya comí {n} páginas hoy y todavía quiero más.",
              "{n} páginas hoy. Un buen día para ser polilla.<dominio: Olorcito a {cheiro} en el aire.|>" },
    velha = { "{n} páginas hoy. Decente. Anotado.", "{n} páginas. El día no se desperdició.",
              "{n} páginas hoy. Ya alcanza para tener una opinión." },
}
X.contexto.nada_hoje = {
    jovem = { "Hoy todavía no hubo nada. Ni un párrafo.", "Ninguna página hoy. Estoy mirando el libro cerrado.",
              "El día pasó y me quedé con hambre de historia." },
    velha = { "Ninguna página hoy. El estante lo notó.", "Hoy: cero. El libro está ofendido.",
              "Un día entero sin leer. Qué desperdicio de luz." },
}
X.contexto.reta_final = {
    jovem = { "¡{pct} de “{livro}”! Ya casi. Estoy nerviosa.", "Falta poco de “{livro}”. Voy a comer despacio.",
              "Recta final de “{livro}”. Prometo no llorar. Tal vez." },
    velha = { "{pct} de “{livro}”. Ahora el autor ya no puede huir.", "Recta final de “{livro}”. Prepara el corazón. Y el cigarro.",
              "Casi al final de “{livro}”. Los finales revelan quién es el autor." },
}
X.contexto.metade = {
    jovem = { "¡La mitad de “{livro}”! Ahora es cuesta abajo, ¿no?", "Estamos a la mitad de “{livro}”. ¿Qué viene ahora?",
              "La mitad de “{livro}” y ya tengo teorías." },
    velha = { "La mitad de “{livro}”. El momento en que el libro decide si sirve.", "A la mitad de “{livro}”. La trama está lista para desmoronarse.",
              "La mitad de “{livro}”. Aquí los autores suelen cansarse." },
}
X.contexto.comeco = {
    jovem = { "¡Empezando “{livro}”! Todavía no sé a quién querer.", "Primeras páginas de “{livro}”. Tengo a todos en la mira.",
              "Empezó “{livro}”. Ya me gusta el olor." },
    velha = { "El comienzo de “{livro}”. Todo libro jura que va a ser diferente.", "Primeras páginas de “{livro}”. Todavía estoy siendo educada.",
              "Empezó “{livro}”. A ver cuánto dura mi paciencia." },
}
X.contexto.fim_de_semana = {
    jovem = { "Un fin de semana con libro es el mejor fin de semana.", "Sin prisa, sin escuela, solo papel.", "Hoy podemos leer hasta tarde, ¿no?" },
    velha = { "Fin de semana. El mundo descansa, el estante trabaja.", "Descanso del mundo, turno de lectura.",
              "Fin de semana leyendo. Civilización preservada." },
}

-- Memoria: chapters, themes, highlights ----------------------------------------------------
M.FALAS_EVENTO = {
    morte = { "Otro que se fue. La página quedó más pesada.", "Hubo una muerte. Guardé luto por tres párrafos." },
    casamento = { "Se casaron. Voy a marcar en el calendario cuántos capítulos dura.", "Campanas, velo, promesas. Ya vi esta película." },
    viagem = { "Maletas listas en el capítulo. Yo me quedo en el lomo.", "Alguien se fue. El libro se hizo más grande." },
    carta = { "Una carta. Alguien va a llorar o a mentir.", "Las cartas en los libros nunca llegan a tiempo." },
    tempestade = { "Llovió el capítulo entero. Quedé húmeda de suspenso.", "Rayos, viento, drama. El cielo del autor estaba nervioso." },
    doenca = { "Enfermedad en el capítulo. Los libros adoran una fiebre.", "Alguien en cama. Voy a leer más despacio, por respeto." },
    festa = { "Fiesta en el capítulo. Alguien va a salir de ella arrepentido.", "Música y copas. Desconfío de tanta alegría." },
    briga = { "Se pelearon feo. Por lo menos ahora sabemos lo que piensan.", "Discusión en el capítulo. Yo tomaría partido. El mío." },
    fuga = { "Alguien huyó en el silencio de la página.", "Fuga en el capítulo. A veces es la única salida digna." },
    crime = { "Crimen en el capítulo. Yo estaba comiéndome el índice, lo juro.", "Hubo sangre. El libro despertó, y yo también." },
}
M.FALAS_NOVO = { "Llegó un tal %s. Voy a observar de lejos.", "%s entró en la historia sin pedir permiso.",
                 "Cara nueva: %s. Todavía no decido si muerdo.", "%s apareció. Los libros siempre traen gente nueva en el peor momento." }
M.FALAS_SUMIU = { "Ni rastro de %s. Alguien debería ir a buscar.", "%s desapareció del capítulo. ¿Coincidencia? Lo dudo.",
                  "Extrañé a %s. No se lo cuentes a nadie.", "Capítulo sin %s. El libro respiró distinto." }
M.FALAS_AZEDOU = { "El capítulo se oscureció de repente.", "Se puso pesado. Hasta el pegamento pesó.",
                   "Este capítulo sabe a mala noticia.", "Todo se volvió gris. Combina con el papel." }
M.FALAS_ADOCOU = { "Un capítulo amable. Desconfío, pero lo aprovecho.", "El libro sonrió en este capítulo.",
                   "Hubo ligereza. Guardé un poco para los días malos.", "Capítulo dulce. Algo malo se viene, apuesto." }
M.FALAS_VIROU = { "Este capítulo se cansó %s y se fue a hablar %s.", "El autor se hartó %s y pasó a hablar %s." }

M.FALAS_TEMA = {
    morte = { "Después de tantos entierros, aprendí a leer de negro.", "La muerte es el único spoiler que todo libro cuenta." },
    amor = { "El amor de libro es mejor que el de verdad: tiene revisión.", "Leí tanto amor que empecé a desconfiar de los abrazos." },
    guerra = { "Las guerras de los libros terminan en la última página. Las otras, no.", "Mucha pólvora. Hasta mi papel se puso nervioso." },
    mar = { "Ando soñando con olas de papel.", "Siento el vaivén del barco incluso cuando la página se detiene." },
    fe = { "Recé por un final feliz. Nadie respondió.", "Si existe un cielo, espero que tenga biblioteca." },
    dinheiro = { "En los libros, quien tiene dinero tiene mejores problemas.", "Conté monedas el capítulo entero. Ninguna era mía." },
    loucura = { "La locura de los libros me parece cada vez más sensata.", "Hay días en que converso con las comas." },
    tempo = { "El tiempo en los libros pasa rápido. Aquí afuera también, pero sin índice.", "Envejecí un capítulo hoy." },
    cidade = { "Olor a calle mojada en el papel.", "Tanta gente en las ciudades de los libros, y nadie lee." },
    natureza = { "Una hoja de árbol en el libro. Una hoja de papel en mi boca.", "Los libros me enseñaron el nombre de plantas que nunca voy a ver." },
    comida = { "Leo sobre cenas y mastico papel. Injusticia gastronómica.", "Un libro con comida me deja con el doble de hambre." },
    familia = { "Toda familia de libro tiene un secreto en la despensa.", "Familia: la trama que nadie elige y todo el mundo lee." },
    infancia = { "Los niños de los libros saben cosas que los adultos olvidan.", "Me acuerdo de cuando era ninfa. Mentira, no me acuerdo." },
    politica = { "Coronas, leyes y discursos. Todo papel.", "Los poderosos de los libros siempre caen. Menos mal que son libros." },
    ciencia = { "Demasiados experimentos. Un día alguien va a crear una polilla gigante.", "La ciencia de los libros explota bastante." },
    solidao = { "La soledad de los personajes me hace compañía.", "Tan solos en los libros. Tan acompañada me quedo yo." },
    arte = { "Un cuadro descrito con palabras me pinta la cabeza.", "Los artistas de los libros sufren bonito." },
    animais = { "Los animales de los libros son más sabios que sus dueños.", "Un caballo en el capítulo. Me dio envidia de sus patas." },
    noite = { "La noche de los libros es más oscura que la de verdad.", "Me gustan los capítulos que pasan de madrugada. Como tú y yo." },
    viagem = { "Ya viajé por el mundo entero sin salir del lomo.", "Maletas, trenes, barcos. Yo, solo páginas." },
    vinganca = { "La venganza en los libros siempre cuesta más que la ofensa.", "El rencor bien escrito es un arte peligroso." },
    liberdade = { "Cadenas de papel. Aun así, cadenas.", "La libertad de los libros cabe en una página. La nuestra, no." },
    saber = { "Cuantos más libros sobre libros, más ganas tengo de comer bibliotecas.", "Saber demasiado engorda. Lo sé." },
    medo = { "Este libro me hace mirar debajo de la página.", "Monstruos en el papel. Prefiero los de verdad: son más lentos." },
}

C.tema = {
    morte = { "Subrayaste la muerte otra vez. ¿Está todo bien?", "Frase de luto. La guardé con cuidado." },
    amor = { "Subrayaste el amor. Fingí que no lo vi.", "Eso es cosa de quien ama. O de quien recuerda." },
    guerra = { "Subrayaste la guerra. Que se quede en el papel.", "Pasaje de batalla. Lo guardé sin pólvora." },
    mar = { "Subrayaste el mar. Sentí la sal en la boca.", "Ola subrayada. Mojó la página." },
    fe = { "Subrayaste una plegaria. Yo también quiero una.", "Fe subrayada. La anoté con respeto." },
    dinheiro = { "Subrayaste dinero. Práctico.", "Monedas en el pasaje. Ninguna para mí." },
    loucura = { "Subrayaste la locura. Ya somos dos.", "Este pasaje está medio loco. Me gustó." },
    tempo = { "Subrayaste el tiempo. Va a pasar igual.", "Nostalgia en el pasaje. La guardé para después." },
    cidade = { "Subrayaste la ciudad. Ruidosa, pero bonita.", "Calle subrayada. Olor a lluvia en el asfalto." },
    natureza = { "Subrayaste un árbol. Te lo agradece.", "Naturaleza en el pasaje. Respiré mejor." },
    comida = { "Subrayaste comida. Ahora se me antoja.", "Banquete subrayado. Mastiqué el margen." },
    familia = { "Subrayaste la familia. Ahí hay algo.", "Pasaje de familia. Lo guardé sin preguntar." },
    infancia = { "Subrayaste la infancia. Qué frase tan pequeña y tan enorme.", "Pasaje de niños. Cuidado al releer." },
    politica = { "Subrayaste el poder. Cuidado con él.", "Pasaje de reyes. Corona de papel." },
    ciencia = { "Subrayaste un experimento. A ver en qué termina.", "Ciencia en el pasaje. Olor a laboratorio." },
    solidao = { "Subrayaste la soledad. Me quedé cerquita.", "Pasaje solitario. Ahora tiene compañía: yo." },
    arte = { "Subrayaste un verso. Quedó más bonito subrayado.", "Arte en el pasaje. Lo guardé enmarcado." },
    animais = { "Subrayaste un animal. Me caes bien.", "Animal en el pasaje. Los animales siempre entienden." },
    noite = { "Subrayaste la noche. Nos sienta bien.", "Pasaje nocturno. Encendí una vela imaginaria." },
    viagem = { "Subrayaste un viaje. Llévame.", "Pasaje de camino. Guardé el mapa." },
    vinganca = { "Subrayaste una venganza. Voy a dormir con un ojo abierto.", "Rencor en el pasaje. Lo anoté, por si acaso." },
    liberdade = { "Subrayaste la libertad. Qué frase tan ligera.", "Pasaje sin cadenas. Bonito." },
    saber = { "Subrayaste el saber. ¿Lo vas a citar en alguna cena?", "Pasaje sabio. Me volví más culta solo de comérmelo." },
    medo = { "Subrayaste el miedo. Valiente de tu parte.", "Pasaje de escalofrío. Dejé la luz encendida." },
}
C.curto = { "Pocas palabras, mucho estrago.", "Cortito y certero. Como un mordisco.",
            "Cabe en un tatuaje. No lo hagas.", "Frase pequeña, eco grande." }
C.longo = { "Subrayaste un párrafo entero. ¿Estabas de acuerdo con todo?", "¿Esto es un subrayado o un capítulo?",
            "Pasaje largo. Lo voy a digerir en cuotas.", "Subrayaste tanto que la página se puso amarilla." }
C.nota = { "Anotaste “%s”. Yo lo habría anotado con más drama.", "“%s”: tu nota. Estoy de acuerdo a medias.",
           "Escribiste “%s”. Lo guardé junto con la frase." }
C.madrugada = { "Subrayado de madrugada. Las frases de la noche pesan más.", "%s de la madrugada y subrayando. Lo guardé con cariño.",
                "Madrugada y marcatextos. Combinación peligrosa." }
C.primeiro = { "El primer subrayado de “%s”. Que empiece la colección.", "Primera marca en “%s”. Me gustó la elección.",
               "“%s” recibió el primer subrayado. Se lo va a creer." }
C.muitos = { "%s subrayados en este libro. Ya es tuyo.", "Ya van %s subrayados. Este libro te atrapó.",
             "%s marcas. Pronto será más fácil subrayar lo que no te gustó." }
C.capitulo = { "“%s” otra vez. Este capítulo es un imán.", "Otro subrayado en “%s”. Este capítulo tiene algo contigo.",
               "“%s” está lleno de marcas tuyas." }
C.personagem = { "%s otra vez. Ese personaje vive en tu cabeza.", "Subrayaste a %s. No se lo merece tanto.",
                 "%s en la frase. Lo anoté para chismear después.", "¿Te gusta %s o solo te da lástima?", "%s. Siempre. Qué obsesión." }
C.dois = { "%s y %s en el mismo pasaje. Esto va a dar que hablar.", "%s y %s juntos. Ya sé cómo termina.",
           "Entre %s y %s, me quedo con el marcapáginas.", "%s y %s. Qué dúo peligroso." }
C.geral = {
    jovem = { "Guardé este pasaje en el bolsillo de la panza.", "¿Esto es bonito o triste? ¿Las dos cosas?", "Voy a repetir esto bajito antes de dormir.",
              "Me quedé pensando en esta frase. Pensando mucho.", "Este pasaje sabe a secreto." },
    velha = { "Subrayado. Uno más para la colección de frases que nadie relee.", "Esto tiene pretensiones. Me gustan las pretensiones bien hechas.",
              "Lo guardé. Dentro de diez años va a parecer obvio.", "Una frase con vocación de epígrafe.",
              "De acuerdo, con reservas. Siempre con reservas.", "Bonito. Y odio admitir que es bonito." },
}
M.FALAS_CITACAO = {
    jovem = { "{nome} dijo “{fala}”. Se lo repetí a mis antenas.", "Guardé lo que dijo {nome}: “{fala}”.",
              "“{fala}”. Lo dijo {nome}. Me quedé impresionada." },
    velha = { "“{fala}”, dijo {nome}. Yo lo habría editado.", "{nome} soltó un “{fala}”. Anotado, con desconfianza.",
              "Todavía estoy digiriendo “{fala}”, de {nome}." },
}
M.FALAS_REFERENCIA = {
    jovem = { "¡{nome} otra vez! Voy a investigar quién es. No lo voy a hacer.", "El libro ya habló de {nome} {n} veces. ¿Debo preocuparme?" },
    velha = { "{n} citas de {nome}. El autor quería parecer culto.", "{nome}, una vez más. Ya entendimos que leíste, autor." },
}

return X
