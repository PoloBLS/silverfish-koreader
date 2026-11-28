--[[--
The Ash Cat's vocabulary for each theme (Spanish), adapted from gato_banco/dominios_pt.lua (the original): same
themes, the same six kinds and the same number of words in each.
  gosto       after "sabe a" / "sabor a":  "sal"
  cheiro      after "huele a" / "olor a":  "brisa marina"
  comparacao  after "como":                "una ola rompiendo"
  exclamacao  on its own:                  "¡Tierra a la vista!"
  lugar       with its preposition:        "en la cubierta"
  coisa       with its article:            "un ancla"
No political words in the politics theme (VOICE-CAT.md, section 4).
_causa: the bad mood with a real reason from the book, by stage (filhote, adulto, velho); {evento} already comes
with "esa"/"ese", so never after a preposition.
]]

local D = {}

D.morte = {
    gosto = { "ceniza fría", "vela apagada", "tierra mojada", "té de velorio", "papel quemado" },
    cheiro = { "vela quemada", "crisantemo", "tierra removida", "humo viejo", "flores de entierro" },
    comparacao = { "una campana a lo lejos", "una vela que se acaba", "una carta que nadie va a abrir", "un reloj parado", "un nombre tachado" },
    exclamacao = { "¡Que descanse en paz!", "¡Enciende una vela!", "¡Silencio, por respeto!", "¡Guarda el nombre!" },
    lugar = { "en un cementerio", "detrás de una lápida", "en una capilla vacía", "en un velorio", "en una cripta" },
    coisa = { "una corona de flores", "un velo negro", "una lápida sin nombre", "un retrato con cinta negra", "una vela apagada" },
}
D.amor = {
    gosto = { "carta perfumada", "miel", "bombón", "fresa", "té con azúcar" },
    cheiro = { "rosas", "perfume de carta", "lavanda", "azahar", "papel de seda" },
    comparacao = { "una nota doblada", "una promesa cumplida", "un corazón dibujado en el margen", "un vals", "una carta escondida en el pañuelo" },
    exclamacao = { "¡Ay, el amor!", "¡Qué romántico!", "¡Guarda esa carta!", "¡Lo prometido es deuda!" },
    lugar = { "en un baile", "bajo una ventana", "en un jardín de rosas", "en un balcón", "en un banco de plaza" },
    coisa = { "una carta de amor", "un anillo", "una rosa seca", "un pañuelo bordado", "un retrato en un medallón" },
}
D.guerra = {
    gosto = { "pólvora", "óxido", "humo", "barro", "pan duro" },
    cheiro = { "pólvora", "humo", "cuero de bota", "barro", "metal caliente" },
    comparacao = { "un tambor marchando", "un mapa roto", "un cañón a lo lejos", "una trinchera mojada", "una bandera caída" },
    exclamacao = { "¡Agáchate!", "¡Todos al sótano!", "¡Silencio en la trinchera!", "¡Fuego!" },
    lugar = { "en una trinchera", "en el campo de batalla", "detrás de una barricada", "en un cuartel", "en la línea del frente" },
    coisa = { "una medalla", "un casco abollado", "una bandera rota", "un mapa de batalla", "una carta del frente" },
}
D.mar = {
    gosto = { "sal", "salitre", "pescado seco", "algas", "agua de coco" },
    cheiro = { "brisa marina", "cuerda mojada", "brea", "pescado", "madera de barco" },
    comparacao = { "una ola rompiendo", "un faro parpadeando", "un barco sin rumbo", "una botella con mensaje", "un ancla en el fondo" },
    exclamacao = { "¡Tierra a la vista!", "¡Agárrate al mástil!", "¡Baja la vela!", "¡Viento a favor!" },
    lugar = { "en la cubierta", "en la bodega del barco", "en un faro", "en un muelle", "en el fondo del mar" },
    coisa = { "un ancla", "un mapa del tesoro", "una botella con mensaje", "una brújula", "una red de pesca" },
}
D.fe = {
    gosto = { "hostia", "vino de misa", "pan bendito", "agua bendita", "cera de vela" },
    cheiro = { "incienso", "cera de vela", "piedra fría de iglesia", "pergamino", "flores de altar" },
    comparacao = { "una campana de iglesia", "una oración en voz baja", "un vitral encendido", "un rosario entre los dedos", "una vela en un altar" },
    exclamacao = { "¡Válgame!", "¡Amén!", "¡Que los libros nos guarden!", "¡Gracias a Dios!" },
    lugar = { "en una capilla", "en un monasterio", "detrás del altar", "en una biblioteca de convento", "en un claustro" },
    coisa = { "un rosario", "un libro de salmos", "un vitral", "una vela de promesa", "un pergamino antiguo" },
}
D.dinheiro = {
    gosto = { "moneda vieja", "billete", "oro", "cobre", "tinta de recibo" },
    cheiro = { "moneda vieja", "caja fuerte cerrada", "cuero de cartera", "tinta de banco", "papel nuevo" },
    comparacao = { "una caja fuerte cerrada", "una moneda rodando", "un recibo arrugado", "una herencia en disputa", "un libro de cuentas" },
    exclamacao = { "¡Qué fortuna!", "¡Sigue el dinero!", "¡Todo por unas monedas!", "¿Quién paga esta cuenta?" },
    lugar = { "en un banco", "detrás de una caja fuerte", "en una oficina de cuentas", "en una casa de empeño", "en una subasta" },
    coisa = { "una moneda de oro", "una caja fuerte", "un testamento", "un libro de cuentas", "un recibo" },
}
D.loucura = {
    gosto = { "remedio amargo", "té de manzanilla", "tiza", "pintura fresca", "nada" },
    cheiro = { "éter", "cuarto cerrado", "papel tapiz viejo", "remedio", "vela de madrugada" },
    comparacao = { "un reloj que anda hacia atrás", "una puerta que se abre sola", "un espejo rajado", "un eco en el pasillo", "una escalera sin fin" },
    exclamacao = { "¡Qué delirio!", "¡Revisa la puerta otra vez!", "¡Calma, calma!", "¿Nadie más oye eso?" },
    lugar = { "en un desván cerrado", "en un pasillo sin fin", "en un cuarto de papel tapiz amarillo", "en un laberinto", "detrás del espejo" },
    coisa = { "un espejo rajado", "una carta sin sentido", "una llave que no abre nada", "un reloj sin agujas", "un cuaderno garabateado" },
}
D.tempo = {
    gosto = { "polvo", "té frío", "papel amarillento", "pan de ayer", "tinta desteñida" },
    cheiro = { "papel amarillento", "polvo", "reloj de cuerda", "baúl antiguo", "desván" },
    comparacao = { "un reloj de péndulo", "un reloj de arena girando", "una foto desteñida", "una hoja cayendo", "un calendario roto" },
    exclamacao = { "¡Cómo pasa el tiempo!", "¡Ya es tarde!", "¡Un año más!", "¿Te acuerdas de eso?" },
    lugar = { "en un desván", "dentro de un reloj", "en un baúl antiguo", "en una estación vacía", "en una casa abandonada" },
    coisa = { "un reloj de arena", "un reloj de bolsillo", "un calendario viejo", "una foto antigua", "una carta fechada" },
}
D.cidade = {
    gosto = { "hollín", "café de esquina", "pan de panadería", "lluvia de acera", "humo de tranvía" },
    cheiro = { "hollín", "café", "lluvia en el asfalto", "libros usados", "pan caliente" },
    comparacao = { "un tranvía pasando", "una ventana encendida", "una esquina sin nombre", "un callejón oscuro", "una multitud con prisa" },
    exclamacao = { "¡Ahí viene el tranvía!", "¡Qué alboroto!", "¡Cuidado en la esquina!", "¡Toma el atajo!" },
    lugar = { "en un callejón", "en una esquina", "en una librería de usados", "bajo un puente", "en un tejado" },
    coisa = { "un boleto de tranvía", "un farol", "una llave de pensión", "un mapa de la ciudad", "un periódico de ayer" },
}
D.natureza = {
    gosto = { "hoja", "rocío", "tierra", "musgo", "lluvia" },
    cheiro = { "tierra mojada", "pino", "musgo", "lluvia", "césped cortado" },
    comparacao = { "un río corriendo", "un árbol viejo", "un viento entre los matorrales", "una hoja cayendo", "una tormenta llegando" },
    exclamacao = { "¡Qué cielo!", "¡Ahí viene la lluvia!", "¡Escucha el viento!", "¡Cuidado con la raíz!" },
    lugar = { "en medio del monte", "bajo un árbol", "a la orilla de un río", "en un claro", "en una madriguera" },
    coisa = { "una hoja seca", "una piedra lisa", "una rama", "un nido vacío", "una pluma" },
}
D.comida = {
    gosto = { "pan caliente", "sopa", "queso", "pastel de abuela", "té con miel" },
    cheiro = { "pan caliente", "sopa de olla", "canela", "café recién hecho", "pastel saliendo del horno" },
    comparacao = { "una olla al fuego", "una mesa puesta", "una rebanada de pastel", "un banquete", "una taza humeante" },
    exclamacao = { "¡Qué banquete!", "¡Está servido!", "¡Pásame el pan!", "¡Huele a comida!" },
    lugar = { "en una cocina", "en una despensa", "en una panadería", "debajo de la mesa", "en una posada" },
    coisa = { "una cuchara de palo", "un pan", "una olla", "un frasco de miel", "un mantel a cuadros" },
}
D.familia = {
    gosto = { "almuerzo de domingo", "pastel de cumpleaños", "sopa de abuela", "té de la tarde", "dulce casero" },
    cheiro = { "casa de abuela", "baúl de familia", "álbum antiguo", "sábana limpia", "almuerzo de domingo" },
    comparacao = { "un álbum de fotos", "un árbol genealógico", "un testamento leído en voz alta", "una mesa llena", "un secreto de familia" },
    exclamacao = { "¡Ay, la familia!", "¡Todos a la mesa!", "¡Esto no sale de aquí!", "¡Qué herencia!" },
    lugar = { "en una casa de familia", "en el comedor", "en un caserón", "en el cuarto del fondo", "en un retrato de pared" },
    coisa = { "un álbum de fotos", "un anillo de familia", "un testamento", "un retrato antiguo", "un árbol genealógico" },
}
D.infancia = {
    gosto = { "caramelo", "leche tibia", "galleta", "algodón de azúcar", "manzana" },
    cheiro = { "crayones", "lápiz recién afilado", "caramelo", "talco", "cuaderno nuevo" },
    comparacao = { "un trompo girando", "un globo escapándose", "una cometa en el cielo", "un juego de escondidas", "un dibujo de tiza" },
    exclamacao = { "¡Te encontré!", "¡Atrápalo!", "¡Otra vez!", "¡Eso no vale!" },
    lugar = { "en un patio", "en una casa del árbol", "debajo de la cama", "en un escondite de niños", "en un salón de clases" },
    coisa = { "un trompo", "una canica", "un cuaderno de dibujo", "un osito de peluche", "una cometa" },
}
D.politica = {
    gosto = { "lacre", "tinta de pergamino", "vino de banquete", "polvo de trono", "papel membretado" },
    cheiro = { "lacre", "salón cerrado", "alfombra antigua", "pergamino", "vela de palacio" },
    comparacao = { "una corona torcida", "un trono vacío", "un sello partido", "un discurso larguísimo", "una escalinata de palacio" },
    exclamacao = { "¡Viva la corona!", "¡Silencio en el salón!", "¡Qué discurso!", "¡Abran paso!" },
    lugar = { "en un palacio", "en un salón del trono", "en una torre", "en una plaza llena", "en un pasillo de palacio" },
    coisa = { "una corona", "un sello de lacre", "un cetro", "un pergamino lacrado", "un estandarte" },
}
D.ciencia = {
    gosto = { "alcohol", "tiza", "hierro", "polvo de laboratorio", "tinta de pluma" },
    cheiro = { "alcohol", "humo de experimento", "ozono", "papel quemado", "metal" },
    comparacao = { "un tubo de ensayo hirviendo", "un engranaje girando", "una estrella en un telescopio", "una fórmula en el pizarrón", "una chispa" },
    exclamacao = { "¡Eureka!", "¡Funcionó!", "¡Cuidado con la chispa!", "¡Anota eso!" },
    lugar = { "en un laboratorio", "en un observatorio", "en un taller", "detrás de una máquina", "en un salón de clases" },
    coisa = { "un tubo de ensayo", "una lupa", "un engranaje", "un telescopio", "un cuaderno de fórmulas" },
}
D.solidao = {
    gosto = { "té frío", "pan para uno", "silencio", "café recalentado", "nada" },
    cheiro = { "cuarto vacío", "té frío", "polvo", "ventana cerrada", "casa sin gente" },
    comparacao = { "un faro sin barco", "una silla vacía", "una carta sin respuesta", "un eco", "una vela sola" },
    exclamacao = { "¿Hay alguien ahí?", "¡Qué silencio!", "¡Quédate un rato!", "¿Nadie?" },
    lugar = { "en un cuarto vacío", "en una casa sin gente", "en una isla", "en un faro", "en un banco de estación" },
    coisa = { "una silla vacía", "una carta sin respuesta", "una sola taza", "una llave sin puerta", "un retrato bocabajo" },
}
D.arte = {
    gosto = { "óleo", "carbón", "barniz", "acuarela", "papel de dibujo" },
    cheiro = { "pintura fresca", "aguarrás", "carbón", "papel de dibujo", "barniz" },
    comparacao = { "un cuadro inacabado", "un verso de memoria", "una partitura", "una estatua", "un poema en el margen" },
    exclamacao = { "¡Qué obra!", "¡Bravo!", "¡Guarda ese verso!", "¡Qué belleza!" },
    lugar = { "en un taller de pintor", "en un museo", "en un teatro", "en una sala de conciertos", "detrás de un lienzo" },
    coisa = { "un pincel", "una partitura", "un poema", "un lienzo en blanco", "un cuaderno de bocetos" },
}
D.animais = {
    gosto = { "leche", "pescado", "pasto", "comida de gato", "queso" },
    cheiro = { "pelo mojado", "establo", "madriguera", "heno", "pescado" },
    comparacao = { "un lobo en la nieve", "un caballo al galope", "un cuervo en la ventana", "un gato en el tejado", "una lechuza de guardia" },
    exclamacao = { "¡Miau!", "¡Mira ese animal!", "¡Psst, minino!", "¡Qué animalito tan listo!" },
    lugar = { "en una madriguera", "en un establo", "en un nido", "en un tejado", "en un granero" },
    coisa = { "una pluma", "un collar", "una huella", "un nido", "un cascabel de gato" },
}
D.noite = {
    gosto = { "rocío", "té de madrugada", "oscuridad", "leche tibia", "café frío" },
    cheiro = { "vela", "rocío", "jazmín de noche", "aceite de lámpara", "madrugada" },
    comparacao = { "una luna llena", "un farol encendido", "una lechuza de guardia", "una ventana encendida en la oscuridad", "una campana a medianoche" },
    exclamacao = { "¡Psst!", "¡Apaga la luz!", "¡Medianoche!", "¿Quién anda ahí?" },
    lugar = { "bajo la luna", "en un tejado de noche", "en una calle oscura", "en un sótano", "junto a un farol" },
    coisa = { "un farol", "una vela", "una linterna", "una lechuza de piedra", "un reloj dando la medianoche" },
}
D.viagem = {
    gosto = { "polvo del camino", "pan de viaje", "café de estación", "fruta de puesto de camino", "agua de cantimplora" },
    cheiro = { "polvo del camino", "humo de tren", "maleta de cuero", "estación", "mapa viejo" },
    comparacao = { "un tren partiendo", "un camino sin fin", "un mapa doblado", "una maleta cerrada", "un silbato a lo lejos" },
    exclamacao = { "¡Nos vamos!", "¡Todos a bordo!", "¡Sigue el mapa!", "¡Ahí está la estación!" },
    lugar = { "en un tren", "en una estación", "en una posada", "a la orilla del camino", "en un carruaje" },
    coisa = { "una maleta", "un mapa", "un boleto de tren", "una brújula", "una cantimplora" },
}
D.vinganca = {
    gosto = { "veneno", "hierro", "hiel", "vino amargo", "ceniza" },
    cheiro = { "veneno", "pólvora", "humo", "acero", "carta quemada" },
    comparacao = { "una brasa escondida", "un cuchillo guardado", "una cuenta pendiente", "una carta quemada", "una mala promesa" },
    exclamacao = { "¡Esto no se queda así!", "¡Yo no olvido!", "¡Cuidado!", "¡Ahora sí!" },
    lugar = { "en un duelo", "detrás de una cortina", "en un pasillo oscuro", "en un baile de máscaras", "en una celda" },
    coisa = { "un guante arrojado", "una daga", "un frasco de veneno", "una máscara", "una carta anónima" },
}
D.liberdade = {
    gosto = { "aire libre", "viento", "pan compartido", "agua de manantial", "lluvia" },
    cheiro = { "viento", "campo abierto", "mar abierto", "puerta abierta", "mañana" },
    comparacao = { "una jaula abierta", "un pájaro volando", "una puerta sin llave", "una cadena rota", "una ventana abierta de par en par" },
    exclamacao = { "¡Corre!", "¡Abre la puerta!", "¡Ahora!", "¡Libre!" },
    lugar = { "a cielo abierto", "en un campo abierto", "fuera de la jaula", "en lo alto de un cerro", "afuera" },
    coisa = { "una llave", "una cadena rota", "una jaula vacía", "una puerta abierta", "un ala" },
}
D.saber = {
    gosto = { "papel viejo", "tinta", "pegamento de lomo", "polvo de biblioteca", "pergamino" },
    cheiro = { "papel viejo", "biblioteca", "tinta", "lomo de cuero", "polvo de estante" },
    comparacao = { "una enciclopedia abierta", "un índice bien hecho", "una nota al pie larguísima", "una biblioteca entera", "un diccionario gastado" },
    exclamacao = { "¡Revisa el índice!", "¡Qué nota al pie!", "¡Anotado!", "¡Eso lo sé!" },
    lugar = { "en una biblioteca", "en un archivo", "en un estante alto", "en una librería de usados", "en una sala de lectura" },
    coisa = { "un diccionario", "un índice", "una fe de erratas", "una primera edición", "una enciclopedia" },
}
D.medo = {
    gosto = { "humo", "polvo de sótano", "óxido", "vela apagada", "susto" },
    cheiro = { "humo", "sótano cerrado", "moho", "cera derretida", "algo quemado" },
    comparacao = { "un paso en la oscuridad", "una puerta que rechina", "una sombra en la pared", "un susurro en el pasillo", "una vela que se apaga" },
    exclamacao = { "¡Psst! ¡Quédate cerca!", "¿Quién anda ahí?", "¡Revisa la puerta!", "¡Corre!" },
    lugar = { "en un sótano oscuro", "detrás de la pared", "en un pasillo sin luz", "debajo de la escalera", "en un desván" },
    coisa = { "una vela apagada", "una llave oxidada", "un retrato que mira", "una puerta cerrada con llave", "una telaraña" },
}

-- Invented cause: the bad mood gets a real reason (the main event of a recent chapter).
D._causa = {
    eventos = {
        morte = "esa muerte", casamento = "esa boda", viagem = "ese viaje", carta = "esa carta",
        tempestade = "esa tormenta", doenca = "esa fiebre", festa = "esa fiesta", briga = "esa pelea",
        fuga = "esa fuga", crime = "ese crimen",
    },
    filhote = {
        "Desperté con la oreja caída. Debe ser {evento} de “{livro}”.",
        "Hoy no tengo ganas de nada. Creo que fue {evento} de “{livro}”.",
        "No sé por qué estoy así. O sí sé: {evento} de “{livro}”.",
        "No me sale de la cabeza: {evento} de “{livro}”.",
    },
    adulto = {
        "Mal humor. Debe ser {evento} de “{livro}”. Todavía lo estoy archivando.",
        "Desperté con el pelo erizado. Es {evento} de “{livro}”, seguro.",
        "Si hoy contesto seco, culpable: {evento} de “{livro}”.",
        "No me preguntes nada hoy. Es {evento} de “{livro}”, todavía.",
    },
    velho = {
        "Día de pañuelo hasta la nariz. Es {evento} de “{livro}”.",
        "A mi edad, {evento} de “{livro}” pesa más.",
        "No olvido {evento} de “{livro}”. La abuela sabría qué decir.",
        "Hoy el sótano está frío. Es {evento} de “{livro}”, todavía.",
    },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.navios = {
    gosto = { "brea", "galleta de bodega", "agua de barril", "sal", "cuerda vieja" },
    cheiro = { "brea", "bodega de barco", "lona mojada", "brisa marina", "cajón de carga" },
    comparacao = { "un mástil crujiendo de noche", "un barco sin luces", "una bodega llena de cajones", "una campana de a bordo apagada", "un ancla en la oscuridad" },
    exclamacao = { "¡Apaga el farol!", "¡Todos abajo!", "¡Viento a favor!", "¡Cuerda en mano!" },
    lugar = { "en la bodega de carga", "detrás de los cajones", "en la cofa", "bajo la cubierta", "en un camarote cerrado" },
    coisa = { "un cuaderno de bitácora", "un catalejo", "un cajón sin nombre", "un nudo marinero", "una rosa de los vientos" },
}
D.piratas = {
    gosto = { "ron", "pólvora", "moneda vieja", "cecina", "papel de mapa" },
    cheiro = { "pólvora", "cofre enterrado", "ron", "humo de cañón", "mapa viejo" },
    comparacao = { "un cofre enterrado", "un mapa con una X", "una bandera de calavera", "un contrabandista en la oscuridad", "un tesoro escondido en la pared" },
    exclamacao = { "¡Esconde el mapa!", "¡Oro no. Libros!", "¡Yo-ho-ho!", "¡Nadie vio nada!" },
    lugar = { "en una cueva de contrabandistas", "bajo una palmera", "en un barco sin bandera", "en el fondo de un cofre", "en una isla sin nombre" },
    coisa = { "un mapa del tesoro", "un parche en el ojo", "un doblón", "una brújula rota", "un cofre de doble fondo" },
}
D.fronteira = {
    gosto = { "café de fogata", "polvo", "cecina", "agua de cantimplora", "frijoles" },
    cheiro = { "cuero de montura", "fogata apagada", "polvo", "pólvora", "caballo sudado" },
    comparacao = { "una diligencia atrasada", "un forastero en la puerta", "un cartel de se busca", "una fogata que nadie apagó", "un coyote rondando" },
    exclamacao = { "¡Revisa las salidas, forastero!", "¡Manos arriba!", "¡Arre!", "¡Nadie le dispara a un libro!" },
    lugar = { "en una cantina", "detrás de la barra", "en una diligencia", "en el corral", "en una cabaña en la pradera" },
    coisa = { "una estrella de sheriff", "un cartel de se busca", "una montura gastada", "una espuela", "un sombrero de ala ancha" },
}
D.trens = {
    gosto = { "carbón", "hollín", "café de estación", "óxido", "pan de viaje" },
    cheiro = { "humo de locomotora", "carbón", "vagón de carga", "grasa", "asiento de cuero" },
    comparacao = { "un tren nocturno sin horario", "un vagón de carga sellado", "un silbato en el túnel", "un andén vacío", "una maleta cambiada" },
    exclamacao = { "¡Todos a bordo!", "¡Bájate en la próxima!", "¡Revisa el vagón!", "¡Chu-chu!" },
    lugar = { "en un vagón de carga", "en el techo del tren", "en un túnel", "en una estación vacía", "debajo de un asiento" },
    coisa = { "un boleto sin nombre", "una maleta de doble fondo", "un reloj de estación", "un silbato", "un horario roto" },
}
D.detetives = {
    gosto = { "tinta de sello", "café frío", "polvo de tiza", "papel de archivo", "té de vigilia" },
    cheiro = { "niebla", "papel de archivo", "abrigo mojado", "polvo de tiza", "comisaría cerrada" },
    comparacao = { "una huella en el barro", "una puerta cerrada por dentro", "una coartada rota", "una lupa sobre el margen", "un nombre tachado del registro" },
    exclamacao = { "¡Nadie sale de este cuarto!", "¡Una pista!", "¡Eso lo pusieron ahí!", "¡Lee la nota al pie!" },
    lugar = { "en un archivo", "en un callejón con niebla", "detrás de una cortina", "en la escena del crimen", "en un sótano de comisaría" },
    coisa = { "una lupa", "una libreta", "una huella digital", "una llave sin dueño", "una ficha de archivo" },
}
D.coroas = {
    gosto = { "pan de banquete", "lacre", "piedra fría", "vino de cáliz", "jabalí asado" },
    cheiro = { "antorcha", "piedra fría", "tapiz viejo", "mazmorra", "biblioteca de torre" },
    comparacao = { "un puente levadizo subiendo", "una torre con una sola ventana", "una mazmorra olvidada", "un tapiz que esconde una puerta", "una armadura vacía vigilando" },
    exclamacao = { "¡Sube el puente levadizo!", "¡A las almenas!", "¡Hay una puerta detrás del tapiz!", "¡Que empiece el torneo!" },
    lugar = { "en una torre", "en una mazmorra", "detrás de un tapiz", "en las almenas", "en una biblioteca de castillo" },
    coisa = { "un escudo de armas", "un sello de lacre", "una llave de castillo", "un cáliz", "una armadura" },
}
D.caes = {
    gosto = { "galleta de perro", "hueso roído", "agua de plato", "pelo", "pelota babeada" },
    cheiro = { "perro mojado", "collar", "hueso enterrado", "patio", "pelo en la alfombra" },
    comparacao = { "un ladrido al otro lado del muro", "una cola que no sabe guardar secretos", "un hocico olfateando el sótano", "un perro guardián dormido", "una oreja parada" },
    exclamacao = { "Guau. Qué poca discreción.", "¡Lejos de los libros!", "¡Sentado! Yo no. El perro.", "¡Fuera, perro!" },
    lugar = { "en el patio", "en una casita de perro", "al otro lado del muro", "debajo de la mesa", "en una perrera" },
    coisa = { "un collar", "un hueso de goma", "un plato", "una correa", "una pelota mordida" },
}
D.medicos = {
    gosto = { "jarabe", "pastilla amarga", "éter", "yodo", "té de convaleciente" },
    cheiro = { "éter", "yodo", "alcohol", "sábana hervida", "jabón de hospital" },
    comparacao = { "una receta ilegible", "un termómetro que sube", "una guardia de madrugada", "una historia clínica archivada", "un estetoscopio helado" },
    exclamacao = { "¡Respira hondo!", "¡Reposo absoluto!", "¡Lee el prospecto entero!", "¡Llamen al médico!" },
    lugar = { "en una sala de hospital", "en un consultorio", "en una camilla", "en una sala de espera", "en un archivo de hospital" },
    coisa = { "un estetoscopio", "un maletín de médico", "un prospecto", "un termómetro", "una historia clínica" },
}
D.fantasmas = {
    gosto = { "ceniza fría", "polvo de desván", "aire frío", "telaraña", "vela apagada" },
    cheiro = { "vela apagada", "desván cerrado", "humo viejo", "naftalina", "moho de caserón" },
    comparacao = { "un susurro en el sótano", "una página que pasa sola", "una puerta que cruje sola", "un retrato que te sigue con los ojos", "un gato que nadie vio entrar" },
    exclamacao = { "¿Quién anda ahí?", "¡Tres golpes en la pared!", "No es un fantasma. Es memoria.", "¡Qué escalofrío!" },
    lugar = { "en un caserón abandonado", "en el desván", "en un pasillo oscuro", "detrás de un espejo", "en una escalera que cruje" },
    coisa = { "un candelabro", "una cadena oxidada", "un retrato antiguo", "una caja de música", "una sábana vieja" },
}
D.espaco = {
    gosto = { "comida de tubo", "aire reciclado", "metal frío", "polvo lunar", "polvo de meteoro" },
    cheiro = { "ozono", "cable quemado", "combustible de cohete", "aire de cápsula", "polvo de estrellas" },
    comparacao = { "una señal que viene de lejos", "una nave sin luces", "una estación olvidada en órbita", "un planeta sin nombre", "una estrella que ya se apagó" },
    exclamacao = { "¡Cuenta regresiva!", "¡Gravedad cero!", "¡La Tierra llamando!", "¡Guarda el mapa estelar!" },
    lugar = { "en una estación espacial", "en el lado oscuro de la luna", "en una cápsula", "en Marte", "en la bodega de una nave" },
    coisa = { "un mapa estelar", "un casco de astronauta", "una radio de onda corta", "un platillo volador", "una caja negra" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.clero = {
    gosto = { "pan de convento", "papel de misal", "cera de vela", "sopa de monasterio", "tinta de copista" },
    cheiro = { "cera de sacristía", "pergamino", "piedra de claustro", "libro de sermones", "biblioteca de monasterio" },
    comparacao = { "un monje copiando a la luz de una vela", "un sermón que nadie oyó", "un púlpito vacío", "una campana a lo lejos", "un misal con una nota al margen" },
    exclamacao = { "¡Amén!", "¡Silencio en el claustro!", "¡Guarda el pergamino!", "¡Toca la campana!" },
    lugar = { "en una biblioteca de monasterio", "en un claustro", "en una sacristía", "en una celda de monje", "detrás del altar" },
    coisa = { "un misal", "un pergamino", "un rosario", "una pluma de copista", "un libro de sermones" },
}
D.revolucoes = {
    gosto = { "tinta de imprenta", "pan compartido", "humo de calle", "papel de panfleto", "café de madrugada" },
    cheiro = { "tinta fresca", "papel de panfleto", "humo", "sótano lleno", "vela de reunión" },
    comparacao = { "una imprenta escondida en el sótano", "un panfleto doblado en el pañuelo", "una reunión a la luz de una vela", "una contraseña susurrada", "una puerta con tres golpes" },
    exclamacao = { "¡Apaga la vela!", "¿Contraseña?", "¡Pásalo!", "¡Nadie vio nada!" },
    lugar = { "en una imprenta clandestina", "en un sótano de reunión", "detrás de una estantería", "en una barricada", "en una taberna del fondo" },
    coisa = { "un panfleto", "una imprenta", "un tipo de plomo", "una contraseña a lápiz", "un fajo de hojas" },
}
D.escolas = {
    gosto = { "tiza", "lápiz mordido", "merienda", "papel de oficio", "tinta de pluma" },
    cheiro = { "tiza", "cuaderno viejo", "biblioteca de colegio", "cera del piso", "cartilla usada" },
    comparacao = { "una lección aprendida de memoria", "un índice copiado a mano", "un examen escondido en el pupitre", "una nota al pie que nadie leyó", "una pizarra mal borrada" },
    exclamacao = { "¡Presente!", "¡Apréndete esto!", "¡Silencio en el aula!", "¡Lee el índice primero!" },
    lugar = { "en un aula", "en una biblioteca de colegio", "en el último pupitre", "en un dormitorio de internado", "detrás de la pizarra" },
    coisa = { "una cartilla", "un cuaderno", "una regla", "un borrador", "un diccionario escolar" },
}
D.jardins = {
    gosto = { "hierbabuena", "tierra mojada", "rocío", "pétalo", "fruta del árbol" },
    cheiro = { "tierra regada", "rosa", "jazmín", "hoja de té", "pasto cortado" },
    comparacao = { "un cantero con una lata enterrada", "un muro de jardín con un ladrillo suelto", "un rosal que guarda la puerta", "una regadera olvidada", "un seto demasiado alto para ver por encima" },
    exclamacao = { "¡Cuidado con el cantero!", "¡Aquí nadie cava!", "¡Qué floración!", "¡Ojo con la abeja!" },
    lugar = { "detrás del seto", "en un invernadero", "bajo un rosal", "en un banco de jardín", "en una huerta de muro alto" },
    coisa = { "una regadera", "una maceta de barro", "una pala de jardinero", "una lata enterrada", "una semilla guardada" },
}
D.cavalos = {
    gosto = { "heno", "avena", "terrón de azúcar", "manzana", "polvo del camino" },
    cheiro = { "caballeriza", "cuero de arnés", "heno", "paja", "caballo sudado" },
    comparacao = { "un galope de noche sin farol", "una carreta de doble fondo", "un relincho en la oscuridad", "una herradura en la piedra", "una alforja llena de papel" },
    exclamacao = { "¡Arre!", "¡So!", "¡Al galope!", "¡Nadie nos sigue!" },
    lugar = { "en una caballeriza", "en la grupa", "en un granero", "en un establo", "en un camino de tierra" },
    coisa = { "una herradura", "una alforja", "una rienda", "una montura", "un farol de carreta" },
}
D.gatos = {
    gosto = { "pescado robado", "leche tibia", "pelo", "ceniza fría", "papel masticado" },
    cheiro = { "pelo", "hollín", "cojín de sótano", "ovillo viejo", "pescado" },
    comparacao = { "un gato saliendo del sótano con una página en la boca", "un ronroneo en la oscuridad", "una fila de gatos recitando", "un bigote que sabe el camino", "un solo ojo brillando" },
    exclamacao = { "¡Miau!", "¡Psst, gatos!", "¡Cada uno su página!", "¡Nadie registra a un gato!" },
    lugar = { "en un sótano tibio", "encima de la estantería", "detrás de los ladrillos", "en una ventana al sol", "en el regazo de alguien" },
    coisa = { "un ovillo", "un cascabel sin badajo", "una página doblada", "un platito de leche", "un pañuelo viejo" },
}
D.ilhas = {
    gosto = { "agua de coco", "pescado en brasas", "agua de lluvia", "cangrejo", "sal" },
    cheiro = { "arena caliente", "fogata de playa", "alga", "madera de balsa", "palmera" },
    comparacao = { "una botella con mensaje", "un escondite que solo la marea conoce", "una tortuga subiendo la playa", "una fogata encendida para nadie", "un barco que no se detiene" },
    exclamacao = { "¡Una vela en el horizonte!", "¡Apaga la fogata!", "¡Tierra a la vista!", "¡Esconde la balsa!" },
    lugar = { "en una isla desierta", "en una cueva de la playa", "en un arrecife", "en una choza de náufrago", "en lo alto de una palmera" },
    coisa = { "una botella con mensaje", "una balsa", "un diario de náufrago", "un catalejo roto", "una lata de galletas enterrada" },
}
D.expedicoes = {
    gosto = { "nieve derretida", "galleta dura", "té de cantimplora", "carne en lata", "arena" },
    cheiro = { "lona de carpa", "hielo", "queroseno", "camello", "viento seco" },
    comparacao = { "un mapa con espacios en blanco", "una caravana en el horizonte", "un diario de expedición sin las últimas páginas", "un trineo en la nieve", "una bandera en la cumbre" },
    exclamacao = { "¡Adelante!", "¡Anótalo en el diario!", "¡Agua a la vista!", "¡Nadie pasó de aquí!" },
    lugar = { "en una carpa sobre el hielo", "en un oasis", "en una caravana", "en el campamento base", "en lo alto de un glaciar" },
    coisa = { "un diario de expedición", "una brújula", "un mapa inacabado", "un trineo", "un farol de queroseno" },
}
D.robos = {
    gosto = { "aceite de máquina", "óxido", "metal frío", "pila", "chispa" },
    cheiro = { "aceite", "circuito quemado", "ozono", "engranaje caliente", "polvo de taller" },
    comparacao = { "un autómata que se aprendió un libro entero", "un engranaje que cruje", "una luz que parpadea en el pecho", "una voz de lata", "una memoria que no se borra" },
    exclamacao = { "¡Bip-bop!", "¡Error! ¡Error!", "¡Apágalo!", "¡Recuerda esto!" },
    lugar = { "en un taller", "en un laboratorio", "en una línea de montaje", "dentro de una caja de piezas", "en un sótano de fábrica" },
    coisa = { "un engranaje", "una llave de cuerda", "una tarjeta perforada", "una placa de circuito", "un tornillo suelto" },
}
D.prisoes = {
    gosto = { "pan duro", "sopa aguada", "agua de taza", "óxido de reja", "moho" },
    cheiro = { "piedra húmeda", "paja vieja", "óxido", "vela de celda", "papel escondido en el colchón" },
    comparacao = { "un libro escondido en el colchón", "marcas en la pared contando los días", "una llave girando en la cerradura", "una nota pasada por la reja", "un túnel cavado con una cuchara" },
    exclamacao = { "¡Silencio en la celda!", "¡Esconde el libro!", "¡Hora de la ronda!", "¡Pásalo por la reja!" },
    lugar = { "en una celda", "en una mazmorra", "tras las rejas", "en un patio de prisión", "en un túnel de fuga" },
    coisa = { "un manojo de llaves", "una taza de lata", "una nota doblada", "una cadena", "una cuchara doblada" },
}
D.monstros = {
    gosto = { "azufre", "humo", "hueso roído", "lodo", "escama" },
    cheiro = { "azufre", "guarida", "lodo de pantano", "humo", "aliento de fiera" },
    comparacao = { "una sombra demasiado grande en el sótano", "un rugido detrás de la pared", "una garra arañando la puerta", "un ojo enorme en la oscuridad", "un monstruo que también guarda algo" },
    exclamacao = { "¡Corre!", "¡No lo despiertes!", "¿Qué bicho es ese?", "¡Quédate detrás de mí!" },
    lugar = { "en una guarida", "en una cueva", "al fondo del sótano", "detrás de una pared falsa", "debajo del puente" },
    coisa = { "una escama", "un diente enorme", "un huevo de dragón", "una garra", "una huella gigante" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.livros = {
    gosto = { "tinta de imprenta", "cola de lomo", "papel de fe de erratas", "polvo de índice", "papel de portada" },
    cheiro = { "tinta fresca", "papel guardado", "librería de viejo", "cola de encuadernación", "cajón de manuscritos" },
    comparacao = { "una nota al pie que salva el libro", "un índice aprendido de memoria", "la página del impresor", "una fe de erratas pegada al final", "un manuscrito con los márgenes garabateados" },
    exclamacao = { "¡Lee la fe de erratas!", "¡Guarda el índice!", "¡Primera edición!", "¡Este lo salvo yo!" },
    lugar = { "en una imprenta", "en una librería de viejo", "detrás de una estantería", "en un cajón de borradores", "en el sótano de una editorial" },
    coisa = { "un índice", "una fe de erratas", "una primera edición", "un tipo de plomo", "un manuscrito" },
}
D.musica = {
    gosto = { "resina de violín", "caramelo de miel", "papel pautado", "té tibio", "madera de piano" },
    cheiro = { "resina", "partitura vieja", "fieltro de piano", "terciopelo de teatro", "vela de concierto" },
    comparacao = { "una canción que guarda un libro entero", "un piano sonando en el piso de arriba", "una partitura escondida dentro de otra", "un silbido de contraseña", "una nota que se repite" },
    exclamacao = { "¡Otra!", "¡Bajito!", "¡Apréndete la melodía!", "¡Silencio, ya empieza!" },
    lugar = { "en un palco", "detrás del piano", "en el foso de la orquesta", "en un sótano con un violín", "en un quiosco de música" },
    coisa = { "una partitura", "un diapasón", "una caja de música", "un violín sin una cuerda", "un metrónomo" },
}
D.sonhos = {
    gosto = { "leche tibia", "nube", "ceniza fría", "almohada", "neblina" },
    cheiro = { "sábana limpia", "humo de sueño", "lluvia de madrugada", "lana tibia", "noche fresca" },
    comparacao = { "un sueño con el sótano de antes", "una página que cambia cuando la miras otra vez", "una escalera que no termina", "un gato viejo que solo aparece dormido", "una puerta que se vuelve otra" },
    exclamacao = { "¡Despierta!", "¡Solo fue un sueño!", "¡Qué pesadilla!", "¡Cinco minutos más!" },
    lugar = { "debajo de la cobija", "en un sótano que ya no existe", "en un pasillo sin fin", "entre el sueño y la vigilia", "en el fondo del cojín" },
    coisa = { "un cojín", "una vela apagada", "un cuaderno de sueños", "una pluma suelta", "un ovillo" },
}
D.velhice = {
    gosto = { "té de hinojo", "galletas de lata", "leche tibia", "caldo de gallina", "caramelo de menta" },
    cheiro = { "naftalina", "chal guardado", "humo viejo", "cómoda", "pomada" },
    comparacao = { "una historia contada por décima vez", "una mecedora que cruje", "un bigote blanco", "una regla que solo recuerdan los viejos", "un reloj de péndulo" },
    exclamacao = { "En mis tiempos…", "¡Ay, la espalda!", "¡Habla más fuerte!", "¿Esto ya lo conté?" },
    lugar = { "en una mecedora", "junto a la chimenea", "en un asilo", "en un porche", "en el rincón más tibio del sótano" },
    coisa = { "un bastón", "unas gafas", "un chal de punto", "un álbum de fotos", "un cojín gastado" },
}
D.duplos = {
    gosto = { "polvo de arroz", "pegamento de bigote falso", "cera de máscara", "papel de carta falsificada", "tinta de sello falso" },
    cheiro = { "peluca guardada", "camerino", "pintura de disfraz", "perfume prestado", "espejo empañado" },
    comparacao = { "un gato que entró y otro que salió", "dos retratos iguales", "una firma falsificada", "un espejo que parpadea primero", "un disfraz de gato cualquiera" },
    exclamacao = { "¡No fui yo!", "¿Cuál es el verdadero?", "¡Quítate la máscara!", "¿Quién me vio entrar?" },
    lugar = { "detrás de un espejo", "en un camerino", "en un baile de máscaras", "del otro lado del vidrio", "en un cuarto con dos retratos" },
    coisa = { "una máscara", "un bigote postizo", "un espejo rajado", "un papel falso", "un pañuelo cambiado" },
}
D.viagem_tempo = {
    gosto = { "engranaje oxidado", "polvo de siglo", "metal de reloj", "ceniza de otro tiempo", "electricidad" },
    cheiro = { "aceite de reloj", "ozono", "papel de calendario", "polvo de siglo", "metal caliente" },
    comparacao = { "un reloj que anda hacia atrás", "un libro que aún no se escribió", "un calendario sin año", "una página de un siglo que no llegó", "una aguja temblando" },
    exclamacao = { "¿Qué año es hoy?", "¡Vuelve antes del fuego!", "¡Llegué demasiado tarde!", "¡El futuro no es así!" },
    lugar = { "en una torre de reloj", "dentro de una máquina del tiempo", "en un siglo equivocado", "entre ayer y mañana", "en un sótano de antes del fuego" },
    coisa = { "un reloj de bolsillo", "un calendario arrancado", "una palanca", "un cronómetro", "el periódico de mañana" },
}
D.sobrenatural = {
    gosto = { "cera de vela negra", "hojas de té", "incienso", "aire quieto", "sal gruesa" },
    cheiro = { "incienso", "vela quemada", "baraja vieja", "terciopelo", "sal gruesa en la puerta" },
    comparacao = { "una mesa que se mueve porque alguien la empujó", "una bola de cristal empañada", "un péndulo girando", "una carta sacada al revés", "un escalofrío que avisa antes" },
    exclamacao = { "¡Es solo una corriente de aire!", "¿Quién golpeó la mesa?", "¡Lo sentí!", "¡No mires atrás!" },
    lugar = { "en una sesión a media luz", "en la tienda de una vidente", "alrededor de una mesa redonda", "en el gabinete de un ocultista", "dentro de un círculo de sal" },
    coisa = { "una bola de cristal", "una baraja", "un péndulo", "una vela negra", "un amuleto" },
}
D.classes = {
    gosto = { "pan duro", "sopa de caridad", "champaña", "cáscara de papa", "leche aguada" },
    cheiro = { "sopa de conventillo", "perfume caro", "humo de chimenea", "ropa de segunda mano", "biblioteca de mansión" },
    comparacao = { "una biblioteca de mansión que nadie lee", "un libro compartido entre tres vecinos", "un bolsillo roto", "una limosna de una sola página", "una mansión vista desde la cuneta" },
    exclamacao = { "¡Una limosna!", "¡Qué lujo inútil!", "¡Los libros no tienen dueño!", "¡No quedó nada!" },
    lugar = { "en un conventillo", "en una mansión", "en la escalera de servicio", "en una casa de empeño", "en el desván de una pensión" },
    coisa = { "un sombrero tendido", "una moneda agujereada", "una araña de cristal", "una boleta de empeño", "un zapato remendado" },
}
D.heranca = {
    gosto = { "atole de orfanato", "lacre de testamento", "pan compartido", "papel de notaría", "caramelo guardado" },
    cheiro = { "papel de notaría", "maleta vieja", "retrato guardado", "dormitorio de orfanato", "tinta de firma" },
    comparacao = { "una página heredada de un gato viejo", "un testamento leído en voz alta", "una canasta dejada en la puerta", "un nombre escrito a lápiz en la maleta", "una carta sellada hasta que crezcas" },
    exclamacao = { "¿Quién hereda?", "¡Abran el testamento!", "¡Ahora es tuya!", "¡No tengo a nadie!" },
    lugar = { "en un orfanato", "en una notaría", "en el desván de unos parientes", "en la puerta de una iglesia", "en un sótano donde se reúnen los gatos" },
    coisa = { "un testamento", "un medallón", "una llave heredada", "una carta sellada", "un pañuelo heredado" },
}
D.matrimonio = {
    gosto = { "pastel de boda del día anterior", "té frío", "vino de bodas", "pan tostado quemado", "bombón olvidado" },
    cheiro = { "azahar marchito", "velo guardado", "un perfume que no es de la casa", "cena enfriándose", "carta escondida" },
    comparacao = { "una carta escondida en el bolsillo del abrigo", "un silencio en la cena", "un anillo quitado del dedo", "un retrato de boda torcido", "un cajón cerrado con llave en el cuarto" },
    exclamacao = { "¡Sí, acepto!", "¿De quién es esta carta?", "¡Bodas de plata!", "Lo vi todo. No lo cuento." },
    lugar = { "en un altar", "en un comedor silencioso", "en un cuarto de huéspedes", "en el registro civil", "debajo de la cama de la pareja" },
    coisa = { "una alianza", "un velo", "una carta escondida", "un álbum de boda", "un cajón cerrado con llave" },
}
D.ruinas = {
    gosto = { "polvo de tumba", "arena", "piedra antigua", "papiro", "resina" },
    cheiro = { "tumba cerrada", "papiro", "piedra caliente", "museo sin ventanas", "biblioteca enterrada" },
    comparacao = { "una inscripción que ya nadie sabe leer", "una biblioteca bajo la arena", "una columna caída", "una puerta sellada hace tres mil años", "un gato de piedra vigilando la entrada" },
    exclamacao = { "¡Una inscripción!", "¡No toques el sarcófago!", "¡Alguien se acordó de esto!", "¡Qué maldición!" },
    lugar = { "en una pirámide", "en una tumba", "en un templo en ruinas", "en una excavación", "en una biblioteca enterrada" },
    coisa = { "un papiro", "un escarabajo", "un gato de piedra", "un sarcófago", "una tablilla rota" },
}
D.exilio = {
    gosto = { "pan de otro país", "café de barco", "agua de puerto", "comida de casa recordada", "sal" },
    cheiro = { "maleta de cartón", "bodega de barco", "sello de pasaporte", "tierra de lejos", "brisa marina" },
    comparacao = { "una maleta con un libro en el fondo", "una carta que tarda dos meses", "un nombre mal escrito en la aduana", "una canción de casa que aquí nadie conoce", "una bodega de barco llena de gente y de libros" },
    exclamacao = { "¡Nunca más!", "¡Esconde el libro en la maleta!", "¡Documentos, por favor!", "¡Un día vuelvo!" },
    lugar = { "en un puerto", "en tercera clase", "en una aduana", "en una pensión de inmigrantes", "al otro lado del océano" },
    coisa = { "un pasaporte", "una maleta de cartón", "una carta de casa", "una fotografía arrugada", "un puñado de tierra en un pañuelo" },
}

return D
