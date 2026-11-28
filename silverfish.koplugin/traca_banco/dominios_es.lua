--[[--
Vocabulary of each theme (Spanish): the words the silverfish picks up from the subject it digested
(traca_voz.lua). Adapts dominios_pt.lua, with the same six kinds of word, so they fit the same places in the lines:
  gosto       after "sabe a" / "sabor a":  "sal"
  cheiro      after "olor a":              "brisa marina"
  comparacao  after "como":                "una ola que rompe"
  exclamacao  on its own:                  "¡Tierra a la vista!"
  lugar       with its preposition:        "en la cubierta"
  coisa       with its article:            "un ancla"
_causa: the bad mood with a real reason from the book ({evento} already comes with "aquella"/"aquel").
Never describe the reader with a gendered word.
]]

local D = {}

D.morte = {
    gosto = { "vela apagada", "tierra mojada", "flor marchita", "ceniza", "té frío de velorio" },
    cheiro = { "crisantemo", "vela quemada", "tierra removida", "naftalina", "flor de entierro" },
    comparacao = { "una campana de entierro", "una vela que se acaba", "un retrato con cinta negra", "una carta que nadie va a leer", "un reloj parado" },
    exclamacao = { "¡Dios lo tenga en su gloria!", "¡Descanse en paz!", "¡Ay, el luto!", "¡Santo cielo!" },
    lugar = { "en un cementerio", "detrás de un ataúd", "en una capilla vacía", "en un velorio", "bajo una lápida" },
    coisa = { "una corona de flores", "un velo negro", "un ataúd de papel", "una lápida sin nombre", "un reloj parado" },
}
D.amor = {
    gosto = { "bombón", "carta perfumada", "fresa", "beso robado", "miel" },
    cheiro = { "rosa", "perfume de carta", "lavanda", "azahar", "polvos de arroz" },
    comparacao = { "una nota doblada", "un suspiro en el balcón", "un corazón dibujado en el margen", "un vals", "un par de guantes olvidados" },
    exclamacao = { "¡Ay, el amor!", "¡Qué romance!", "¡Suspiro!", "¡Corazón, aguanta!" },
    lugar = { "en un balcón a la luz de la luna", "en un baile", "bajo una ventana", "en un jardín de rosas", "en un banco de plaza" },
    coisa = { "una carta de amor", "un anillo", "una rosa seca", "un pañuelo bordado", "un retrato en un medallón" },
}
D.guerra = {
    gosto = { "pólvora", "óxido", "ración de soldado", "humo", "barro de trinchera" },
    cheiro = { "pólvora", "humo", "cuero de bota", "barro", "metal caliente" },
    comparacao = { "un tambor de marcha", "una bala perdida", "un mapa roto", "un cañón", "una trinchera mojada" },
    exclamacao = { "¡A las armas!", "¡Fuego!", "¡Retirada!", "¡Firmes!" },
    lugar = { "en una trinchera", "en el campo de batalla", "detrás de una barricada", "en un cuartel", "en la línea del frente" },
    coisa = { "una medalla", "un casco abollado", "una bayoneta", "una bandera rota", "un mapa de batalla" },
}
D.mar = {
    gosto = { "sal", "salitre", "agua de coco", "pescado seco", "alga" },
    cheiro = { "brisa marina", "sal", "cuerda mojada", "alga", "madera de barco" },
    comparacao = { "una ola que rompe", "un barco en la tormenta", "un ancla", "una marea baja", "un faro encendido" },
    exclamacao = { "¡Tierra a la vista!", "¡Hombre al agua!", "¡Marea alta!", "¡Por las barbas de Neptuno!" },
    lugar = { "en la cubierta", "en una isla desierta", "en la bodega de un barco", "en un faro", "en el fondo del mar" },
    coisa = { "un ancla", "una botella con mensaje", "una brújula", "una concha", "un mapa del tesoro" },
}
D.fe = {
    gosto = { "hostia", "agua bendita", "pan de monasterio", "incienso", "vino de misa" },
    cheiro = { "incienso", "vela de iglesia", "madera de confesionario", "cera", "mirra" },
    comparacao = { "una campana de iglesia", "una oración en voz baja", "un vitral", "una procesión", "un rosario gastado" },
    exclamacao = { "¡Válgame Dios!", "¡Aleluya!", "¡Amén!", "¡Santo Dios!" },
    lugar = { "en una iglesia vacía", "en un monasterio", "en un confesionario", "en un altar", "en una capilla de camino" },
    coisa = { "un rosario", "una vela de promesa", "una estampita", "una biblia gastada", "un crucifijo" },
}
D.dinheiro = {
    gosto = { "moneda", "billete viejo", "oro", "caja fuerte", "intereses" },
    cheiro = { "billete nuevo", "caja fuerte cerrada", "cuero de billetera", "tinta de banco", "metal" },
    comparacao = { "una caja fuerte cerrada", "una deuda", "una moneda falsa", "un estado de cuenta", "una herencia disputada" },
    exclamacao = { "¡Qué fortuna!", "¡Oro!", "¡Bancarrota!", "¡Ni un centavo!" },
    lugar = { "en un banco", "detrás de un mostrador", "en una caja fuerte", "en una casa de empeño", "en una notaría" },
    coisa = { "una moneda de oro", "un testamento", "un pagaré", "una caja fuerte", "un libro de cuentas" },
}
D.loucura = {
    gosto = { "remedio amargo", "té de manzanilla", "tiza", "espejo", "papel tapiz" },
    cheiro = { "éter", "desván cerrado", "papel tapiz viejo", "remedio", "vela de madrugada" },
    comparacao = { "una risa en el pasillo", "un espejo rajado", "un reloj que anda al revés", "una escalera sin fin", "una voz en el desván" },
    exclamacao = { "¡Enloquecí!", "¡Qué delirio!", "¡Ja!", "¡Socorro, las paredes hablan!" },
    lugar = { "en un desván cerrado con llave", "en un pasillo sin fin", "en un manicomio", "detrás del papel tapiz", "dentro de un espejo" },
    coisa = { "un espejo rajado", "una camisa de fuerza", "un diario garabateado", "una llave sin puerta", "un papel tapiz amarillo" },
}
D.tempo = {
    gosto = { "polvo", "óxido", "pan duro", "té frío", "pastel de ayer" },
    cheiro = { "polvo", "reloj antiguo", "álbum de fotos", "desván", "papel amarillento" },
    comparacao = { "un reloj de arena", "arena que se acaba", "un calendario arrancado", "una manecilla atrasada", "un retrato desteñido" },
    exclamacao = { "¡Tic-tac!", "¡Ya es tarde!", "¡Ay, los años!", "¿Qué hora es?" },
    lugar = { "en una torre del reloj", "en un desván polvoriento", "en un álbum de fotos", "en una estación antigua", "en el siglo pasado" },
    coisa = { "un reloj de bolsillo", "un reloj de arena", "un calendario viejo", "un retrato desteñido", "una vela gastada" },
}
D.cidade = {
    gosto = { "hollín", "café de esquina", "asfalto", "empanada de mercado", "humo de tranvía" },
    cheiro = { "hollín", "lluvia en el asfalto", "café de panadería", "periódico mojado", "humo de fábrica" },
    comparacao = { "un tranvía lleno", "una esquina concurrida", "un poste de luz encendido", "una plaza llena", "una casa de vecindad ruidosa" },
    exclamacao = { "¡Qué ruido!", "¡Cuidado con el tranvía!", "¡Extra! ¡Extra!", "¡Qué multitud!" },
    lugar = { "en una esquina", "en una casa de vecindad", "en una plaza llena", "en un tranvía", "en una calle empedrada" },
    coisa = { "un periódico arrugado", "un boleto de tranvía", "un paraguas", "un poste de luz", "un sombrero olvidado" },
}
D.natureza = {
    gosto = { "hoja", "rocío", "pasto", "fruta del árbol", "tierra" },
    cheiro = { "monte", "lluvia en la tierra", "flor de campo", "eucalipto", "heno" },
    comparacao = { "una rama al viento", "un río que corre", "un árbol viejo", "un campo en flor", "una cerca de palos" },
    exclamacao = { "¡Qué verde!", "¡Mira el río!", "¡Ay, el campo!", "¡Olor a lluvia!" },
    lugar = { "en medio del monte", "a la orilla de un río", "bajo un árbol", "en un campo de trigo", "en un claro del bosque" },
    coisa = { "una hoja seca", "una rama", "una piedra de río", "un nido", "una flor prensada" },
}
D.comida = {
    gosto = { "bizcocho de maíz", "pan caliente", "mermelada", "mantequilla", "café con leche" },
    cheiro = { "pan recién horneado", "café", "canela", "sopa", "pastel" },
    comparacao = { "un banquete", "un flan temblando", "una olla al fuego", "un bizcocho que crece", "una mesa de domingo" },
    exclamacao = { "¡Qué hambre!", "¡Delicioso!", "¡A cenar!", "¡Qué banquete!" },
    lugar = { "en una cocina", "en una mesa de comedor", "en una pastelería", "en una despensa", "en un picnic" },
    coisa = { "una cuchara de palo", "un flan", "una canasta de pan", "una taza desportillada", "un recetario" },
}
D.familia = {
    gosto = { "almuerzo de domingo", "pastel de abuela", "té de la tarde", "pan casero", "dulce en almíbar" },
    cheiro = { "casa de abuela", "ropa tendida", "almuerzo de domingo", "armario antiguo", "jabón antiguo" },
    comparacao = { "una mesa llena", "un retrato de familia", "una pelea en la cena", "una casa con muchos cuartos", "una herencia repartida" },
    exclamacao = { "¡Ay, la familia!", "¡Qué parientes!", "¡Mamá!", "¡Todos a la mesa!" },
    lugar = { "en el comedor", "en casa de la abuela", "en un cuarto de niños", "en una cena de Navidad", "en un caserón" },
    coisa = { "un álbum de familia", "un testamento", "un mantel bordado", "un retrato ovalado", "una colcha de retazos" },
}
D.infancia = {
    gosto = { "gomita", "algodón de azúcar", "leche con chocolate", "caramelo", "papilla" },
    cheiro = { "crayón", "plastilina", "talco", "lápiz de color", "caramelo" },
    comparacao = { "un trompo girando", "una cometa en el cielo", "un columpio", "una ronda infantil", "un diente de leche" },
    exclamacao = { "¡Yupi!", "¡A jugar!", "¡Había una vez!", "¡Tú la llevas!" },
    lugar = { "en un columpio", "en una casa del árbol", "en un patio", "en un salón de clases", "debajo de la cama" },
    coisa = { "un trompo", "una muñeca", "un cuaderno de caligrafía", "una canica", "un osito de peluche" },
}
D.politica = {
    gosto = { "discurso viejo", "tinta de periódico", "promesa vacía", "café de despacho", "papel sellado" },
    cheiro = { "puro", "tinta de periódico", "despacho cerrado", "papel sellado", "cera de palacio" },
    comparacao = { "un discurso sin fin", "una elección reñida", "un decreto", "una conspiración en el pasillo", "un sello" },
    exclamacao = { "¡Orden!", "¡Viva la república!", "¡Abajo el rey!", "¡Golpe!" },
    lugar = { "en un parlamento", "en un palacio", "en un mitin", "en un despacho cerrado", "en una asamblea" },
    coisa = { "un decreto", "una boleta electoral", "un sello", "un discurso arrugado", "una banda presidencial" },
}
D.ciencia = {
    gosto = { "tiza de pizarrón", "éter", "metal de laboratorio", "tinta de fórmula", "polvo de lente" },
    cheiro = { "laboratorio", "éter", "alcohol", "ozono", "cable quemado" },
    comparacao = { "un experimento que salió mal", "un tubo de ensayo", "un microscopio", "una fórmula larguísima", "una chispa eléctrica" },
    exclamacao = { "¡Eureka!", "¡Hipótesis!", "¡Qué descubrimiento!", "¡Por la ciencia!" },
    lugar = { "en un laboratorio", "en un observatorio", "detrás de un microscopio", "en una clase de física", "dentro de una máquina extraña" },
    coisa = { "un tubo de ensayo", "una lente", "un cuaderno de fórmulas", "un engranaje", "un telescopio" },
}
D.solidao = {
    gosto = { "té frío", "pan sin compañía", "silencio", "café de una sola taza", "sopa aguada" },
    cheiro = { "cuarto cerrado", "lluvia en la ventana", "casa vacía", "sábana guardada", "polvo" },
    comparacao = { "una silla vacía", "un faro sin barcos", "una carta sin respuesta", "una isla", "un eco" },
    exclamacao = { "¿Hay alguien ahí?", "¡Nadie!", "Ah, el silencio.", "¿Hola?" },
    lugar = { "en un cuarto vacío", "en una isla", "en un faro", "en una casa sin nadie", "en una estación desierta" },
    coisa = { "una silla vacía", "una taza sola", "una carta sin respuesta", "un paraguas solitario", "una vela encendida" },
}
D.arte = {
    gosto = { "pintura al óleo", "barniz", "carboncillo", "acuarela", "yeso" },
    cheiro = { "pintura al óleo", "trementina", "barniz", "taller de pintor", "partitura vieja" },
    comparacao = { "un cuadro torcido", "una sinfonía", "una escultura inacabada", "un soneto", "un escenario vacío" },
    exclamacao = { "¡Bravo!", "¡Otra!", "¡Qué obra!", "¡Musa, ayúdame!" },
    lugar = { "en un taller", "en un teatro", "en un museo", "en un escenario", "en una galería" },
    coisa = { "un pincel", "una partitura", "un busto de yeso", "un marco vacío", "un violín" },
}
D.animais = {
    gosto = { "pasto", "hueso", "alpiste", "pluma", "pelo" },
    cheiro = { "establo", "perro mojado", "heno", "nido", "madriguera" },
    comparacao = { "un caballo al galope", "un búho", "un gato en el tejado", "una ballena", "un perro fiel" },
    exclamacao = { "¡Guau!", "¡Miau!", "¡Qué bicho!", "¡Arre, caballito!" },
    lugar = { "en un establo", "en una madriguera", "en un nido", "a lomo de caballo", "en un granero" },
    coisa = { "una herradura", "una pluma", "un collar de perro", "un nido", "un hueso" },
}
D.noite = {
    gosto = { "rocío", "leche tibia", "luna", "vela", "té de madrugada" },
    cheiro = { "sereno", "vela encendida", "dama de noche", "sábana", "rocío" },
    comparacao = { "una luna llena", "un búho despierto", "una vela que se acaba", "un cielo sin estrellas", "un pasillo oscuro" },
    exclamacao = { "¡Buenas noches!", "¡Pst, es de madrugada!", "¡Qué luna!", "¡Shh!" },
    lugar = { "bajo la luna", "en una calle oscura", "en un tejado a medianoche", "en un cuarto sin luz", "en una torre" },
    coisa = { "un quinqué", "una vela", "un candelero", "un gorro de dormir", "una linterna" },
}
D.viagem = {
    gosto = { "polvo de camino", "café de estación", "pan de viaje", "sal de puerto", "humo de tren" },
    cheiro = { "maleta vieja", "humo de tren", "camino de tierra", "cuero de montura", "carbón de locomotora" },
    comparacao = { "un carruaje traqueteando", "un tren que silba", "un mapa doblado", "una maleta llena", "un camino sin fin" },
    exclamacao = { "¡Nos vamos!", "¡Todos a bordo!", "¡Próxima estación!", "¡Al camino!" },
    lugar = { "en un carruaje", "en un tren nocturno", "en una posada", "en una estación", "en un camino de tierra" },
    coisa = { "una maleta", "un boleto de tren", "un mapa", "una brújula", "un pasaporte" },
}
D.vinganca = {
    gosto = { "veneno", "hierro", "plato frío", "sangre", "ceniza" },
    cheiro = { "pólvora", "hierro", "veneno", "sangre", "humo" },
    comparacao = { "una promesa de sangre", "una navaja guardada", "un plato frío", "una deuda antigua", "un duelo al amanecer" },
    exclamacao = { "¡Venganza!", "¡Me las va a pagar!", "¡Ojo por ojo!", "¡Jamás lo olvidaré!" },
    lugar = { "en un duelo al amanecer", "en una mazmorra", "detrás de una cortina", "en una encrucijada", "en un castillo en ruinas" },
    coisa = { "un puñal", "un frasco de veneno", "un guante arrojado al suelo", "una carta anónima", "una lista de nombres" },
}
D.liberdade = {
    gosto = { "viento", "aire puro", "pan compartido", "fruta robada", "lluvia" },
    cheiro = { "viento", "campo abierto", "mar abierto", "lluvia", "camino" },
    comparacao = { "un pájaro fuera de la jaula", "una puerta abierta", "un grito", "una cadena rota", "un caballo suelto" },
    exclamacao = { "¡Libertad!", "¡Abran las puertas!", "¡Fuera las cadenas!", "¡Vuela!" },
    lugar = { "en campo abierto", "fuera de la jaula", "en lo alto de un cerro", "en un camino sin letreros", "en mar abierto" },
    coisa = { "una llave", "una cadena rota", "una jaula abierta", "una bandera", "una cometa" },
}
D.saber = {
    gosto = { "pergamino", "tinta de pluma", "polvo de biblioteca", "tiza", "té de estudio" },
    cheiro = { "biblioteca", "pergamino", "lomo de cuero", "tinta de pluma", "vela de estudio" },
    comparacao = { "una enciclopedia", "una clase larguísima", "una nota al pie", "un diccionario abierto", "una biblioteca entera" },
    exclamacao = { "¡Sapere aude!", "¡Elemental!", "¡Qué erudición!", "¡Quod erat demonstrandum!" },
    lugar = { "en una biblioteca", "en una universidad", "en un gabinete de estudio", "en un monasterio de copistas", "en una academia" },
    coisa = { "un pergamino", "una lupa", "un tintero", "un diccionario", "un globo terráqueo" },
}
D.medo = {
    gosto = { "sudor frío", "vela apagada", "óxido", "polvo de cripta", "telaraña" },
    cheiro = { "sótano", "moho", "vela apagada", "cripta", "tierra húmeda" },
    comparacao = { "una puerta que rechina", "una sombra en el pasillo", "un aullido", "un paso en la oscuridad", "un susurro detrás de la cortina" },
    exclamacao = { "¡Socorro!", "¿Quién anda ahí?", "¡Cielos!", "¡Ay, un fantasma!" },
    lugar = { "en un sótano oscuro", "en una cripta", "en un castillo embrujado", "en un pasillo sin luz", "debajo de la escalera" },
    coisa = { "una telaraña", "una llave oxidada", "un candelero apagado", "un retrato que te sigue con los ojos", "un ataúd entreabierto" },
}

-- Cause made up afterwards: the bad mood gets a real reason (something that happened in a recent chapter).
D._causa = {
    eventos = {
        morte = "aquella muerte", casamento = "aquella boda", viagem = "aquel viaje", carta = "aquella carta",
        tempestade = "aquella tormenta", doenca = "aquella fiebre", festa = "aquella fiesta", briga = "aquella pelea",
        fuga = "aquella huida", crime = "aquel crimen",
    },
    jovem = {
        "Me desperté tristecita. Debe ser {evento} de “{livro}”.",
        "Hoy ando desinflada. Creo que fue {evento} de “{livro}”.",
        "No sé por qué estoy así. O sí sé: {evento} de “{livro}”.",
        "No se me va de la cabeza: {evento} de “{livro}”.",
    },
    velha = {
        "Mal humor. Debe ser {evento} de “{livro}”. Nunca me recuperé.",
        "Desperté agria. Sigue siendo {evento} de “{livro}”, te lo aseguro.",
        "Si estoy insoportable, fue {evento} de “{livro}”.",
        "No me preguntes nada hoy. Todavía es {evento} de “{livro}”.",
    },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.navios = {
    gosto = { "brea", "galleta de a bordo", "agua de barril", "sal gruesa", "cuerda mojada" },
    cheiro = { "brea", "lona mojada", "madera de cubierta", "bodega húmeda", "brisa marina" },
    comparacao = { "un mástil crujiendo", "una vela hinchada", "un barco escorado", "una campana de a bordo", "un ancla cayendo" },
    exclamacao = { "¡A izar las velas!", "¡Todos a cubierta!", "¡Barlovento!", "¡Ancla al agua!" },
    lugar = { "en el alcázar", "en la cofa", "en la bodega de carga", "en el castillo de proa", "en el camarote del capitán" },
    coisa = { "un nudo marinero", "un cuaderno de bitácora", "un catalejo", "una campana de barco", "una rosa de los vientos" },
}
D.piratas = {
    gosto = { "ron", "pólvora", "cecina", "lima de a bordo", "moneda mordida" },
    cheiro = { "pólvora", "ron derramado", "baúl viejo", "mapa enmohecido", "humo de cañón" },
    comparacao = { "un cofre enterrado", "un loro que maldice", "una pata de palo en cubierta", "una bandera de calavera", "una X en un mapa" },
    exclamacao = { "¡Al abordaje!", "¡Yo-ho-ho!", "¡Oro a la vista!", "¡Calavera y huesos!" },
    lugar = { "en una isla del tesoro", "bajo una palmera", "en un barco pirata", "en una cueva de contrabandistas", "en el fondo de un cofre" },
    coisa = { "un mapa del tesoro", "un parche en el ojo", "un doblón", "una brújula rota", "una botella de ron" },
}
D.fronteira = {
    gosto = { "frijoles de olla", "café de fogata", "polvo del camino", "cecina", "agua de cantimplora" },
    cheiro = { "cuero de montura", "fogata", "polvo", "caballo sudado", "pólvora" },
    comparacao = { "una manada de reses", "una diligencia atrasada", "una puerta de cantina que se balancea", "un lazo en el aire", "un coyote aullando" },
    exclamacao = { "¡Arre!", "¡Manos arriba!", "¡Junta el ganado!", "¡Fuera de aquí, forastero!" },
    lugar = { "en una cantina", "en la pradera", "en el corral", "en una diligencia", "junto a una fogata" },
    coisa = { "una estrella de sheriff", "una montura gastada", "un sombrero de ala ancha", "una espuela", "un cartel de se busca" },
}
D.trens = {
    gosto = { "carbón", "café de vagón restaurante", "hollín", "sándwich de estación", "óxido" },
    cheiro = { "humo de locomotora", "carbón", "grasa de riel", "asiento de cuero", "hollín" },
    comparacao = { "un silbato en la curva", "un tren atrasado", "un vagón traqueteando", "un andén vacío", "una locomotora resoplando" },
    exclamacao = { "¡Todos a bordo!", "¡Próxima estación!", "¡Chu-chu!", "¡Boletos, por favor!" },
    lugar = { "en un coche cama", "en un andén", "en un túnel", "en la cabina del maquinista", "en una estación de pueblo" },
    coisa = { "un boleto perforado", "un reloj de estación", "una maleta de cuero", "un silbato", "un horario arrugado" },
}
D.detetives = {
    gosto = { "tinta de sello", "té frío de guardia", "polvo de huellas", "café de comisaría", "papel de expediente" },
    cheiro = { "niebla de calle", "polvo de tiza", "abrigo mojado", "papel de archivo", "cera de comisaría" },
    comparacao = { "una huella en el barro", "una lupa sobre la mesa", "una coartada rota", "una puerta cerrada por dentro", "un sospechoso sudando" },
    exclamacao = { "¡Caso cerrado!", "¡Una pista!", "¡Nadie sale de este cuarto!", "¡El culpable está entre nosotros!" },
    lugar = { "en una comisaría", "en la escena del crimen", "detrás de una cortina", "en un callejón con niebla", "en una sala de interrogatorios" },
    coisa = { "una lupa", "una libreta", "una huella digital", "una llave sin dueño", "un retrato hablado" },
}
D.coroas = {
    gosto = { "vino de copa de plata", "pan de banquete", "lacre", "jabalí asado", "hierro de armadura" },
    cheiro = { "piedra fría", "antorcha encendida", "tapiz viejo", "caballeriza real", "incienso de capilla" },
    comparacao = { "un puente levadizo bajando", "una trompeta en el torreón", "un estandarte al viento", "un torneo al mediodía", "una armadura vacía en el pasillo" },
    exclamacao = { "¡Abran las puertas!", "¡Viva la corona!", "¡A las armas!", "¡Que empiece el torneo!" },
    lugar = { "en una torre", "en el salón del trono", "en una mazmorra", "en las almenas", "detrás de un tapiz" },
    coisa = { "un escudo de armas", "un sello de lacre", "una corona", "un cáliz", "una llave de castillo" },
}
D.caes = {
    gosto = { "galleta de perro", "hueso", "lengüetazo", "pelo", "pelota babeada" },
    cheiro = { "perro mojado", "collar de cuero", "hueso enterrado", "pelo en el sofá", "tierra del patio" },
    comparacao = { "una cola que se mueve", "un ladrido en la reja", "un hocico en la ventana", "un perro esperando en la puerta", "una oreja parada" },
    exclamacao = { "¡Sentado!", "¡Tráela!", "¿Quién es buen perro?", "¡Guau!" },
    lugar = { "en una casita de perro", "en el patio", "debajo de la mesa", "en el felpudo", "en una perrera" },
    coisa = { "un collar", "un hueso de goma", "un plato de agua", "una correa", "una pelota mordida" },
}
D.medicos = {
    gosto = { "jarabe", "pastilla amarga", "éter", "alcohol de curación", "té de convaleciente" },
    cheiro = { "éter", "yodo", "sábana hervida", "jabón de hospital", "alcohol" },
    comparacao = { "un estetoscopio helado", "una receta ilegible", "una sala de hospital", "un termómetro que sube", "una guardia de madrugada" },
    exclamacao = { "¡Respira hondo!", "¡Di treinta y tres!", "¡Reposo absoluto!", "¡Llamen al médico!" },
    lugar = { "en una sala de hospital", "en un consultorio", "en un quirófano", "en una camilla", "en una sala de espera" },
    coisa = { "un estetoscopio", "un maletín de médico", "una jeringa", "un termómetro", "una receta" },
}
D.fantasmas = {
    gosto = { "cera de vela", "polvo de desván", "aire frío", "telaraña", "té olvidado" },
    cheiro = { "vela apagada", "desván cerrado", "flor de cementerio", "naftalina", "moho de caserón" },
    comparacao = { "una cadena que se arrastra", "una sábana flotando", "una puerta que cruje sola", "un susurro en el pasillo", "un retrato que te sigue con los ojos" },
    exclamacao = { "¡Buuu!", "¿Quién anda ahí?", "¡Tres golpes!", "¡Qué escalofrío!" },
    lugar = { "en un caserón abandonado", "en el desván", "en un pasillo oscuro", "detrás de un espejo", "en una escalera que cruje" },
    coisa = { "un candelabro", "una sábana vieja", "una cadena oxidada", "un retrato antiguo", "una caja de música" },
}
D.espaco = {
    gosto = { "comida de tubo", "polvo de meteoro", "aire reciclado", "polvo lunar", "metal frío" },
    cheiro = { "ozono", "cable quemado", "aire de cápsula", "combustible de cohete", "polvo de estrellas" },
    comparacao = { "una estrella fugaz", "un cohete despegando", "una nave en órbita", "un planeta sin nombre", "una señal que viene de lejos" },
    exclamacao = { "¡Ignición!", "¡Gravedad cero!", "¡Bip-bip!", "¡La Tierra llamando!" },
    lugar = { "en una estación espacial", "en Marte", "en el cinturón de asteroides", "en una cápsula", "en el lado oscuro de la luna" },
    coisa = { "un casco de astronauta", "un platillo volador", "una bandera en la luna", "una radio de onda corta", "un mapa estelar" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.clero = {
    gosto = { "pan de convento", "té de monja", "papel de misal", "dulces de convento", "sopa de monasterio" },
    cheiro = { "cera de sacristía", "sotana guardada", "banco de iglesia", "libro de sermones", "piedra de claustro" },
    comparacao = { "un sermón de domingo", "una campana llamando a misa", "un púlpito vacío", "una fila para confesarse", "un coro de monjas" },
    exclamacao = { "¡Amén!", "¡Qué sermón!", "¡Silencio en la iglesia!", "¡Toca la campana!" },
    lugar = { "en un púlpito", "en un claustro", "en una sacristía", "en el coro de la iglesia", "en una celda de convento" },
    coisa = { "un misal", "un rosario", "una sotana", "una campana de capilla", "un libro de sermones" },
}
D.revolucoes = {
    gosto = { "pólvora de barricada", "pan racionado", "tinta de panfleto", "humo de calle", "vino de taberna" },
    cheiro = { "pólvora", "papel de panfleto", "piedra de barricada", "humo", "taberna llena" },
    comparacao = { "una barricada en la esquina", "un panfleto que pasa de mano en mano", "una multitud cantando", "una campana tocando a rebato", "una bandera rota" },
    exclamacao = { "¡A las barricadas!", "¡Abajo el tirano!", "¡Libertad!", "¡El pueblo en la calle!" },
    lugar = { "en una barricada", "en una taberna de conspiradores", "en una plaza llena", "en una imprenta clandestina", "en un sótano de reunión" },
    coisa = { "un panfleto", "una bandera rota", "una barricada de sillas", "un cartel pegado", "un manifiesto" },
}
D.escolas = {
    gosto = { "tiza", "merienda", "lápiz mordido", "goma de borrar", "tinta de pluma" },
    cheiro = { "tiza", "cuaderno nuevo", "lonchera", "cera del piso del aula", "papel de oficio" },
    comparacao = { "un timbre de recreo", "un examen sorpresa", "un dictado en la pizarra", "un pase de lista", "una nota pasada bajo el pupitre" },
    exclamacao = { "¡Presente!", "¡Silencio en el aula!", "¡Examen sorpresa!", "¡Recreo!" },
    lugar = { "en un aula", "en el recreo", "en el último pupitre", "en una biblioteca de colegio", "en un dormitorio de internado" },
    coisa = { "un cuaderno", "una cartilla", "un estuche", "una regla", "una libreta de calificaciones" },
}
D.jardins = {
    gosto = { "pétalo", "miel", "rocío", "hierbabuena", "fruta del árbol" },
    cheiro = { "tierra regada", "rosa", "jazmín", "pasto cortado", "abono" },
    comparacao = { "un rosal podado", "un caracol en el cantero", "una regadera olvidada", "una abeja zumbando", "un seto bien recortado" },
    exclamacao = { "¡Qué floración!", "¡Cuidado con el cantero!", "¡Llovió en las rosas!", "¡Mira el caracol!" },
    lugar = { "en un cantero", "en un invernadero", "bajo un rosal", "en un banco de jardín", "en una huerta" },
    coisa = { "una regadera", "unas tijeras de podar", "una maceta de barro", "una semilla", "un sombrero de jardinero" },
}
D.cavalos = {
    gosto = { "avena", "terrón de azúcar", "heno", "manzana", "pasto" },
    cheiro = { "caballeriza", "heno", "cuero de arnés", "caballo sudado", "paja" },
    comparacao = { "un galope en el camino", "un relincho en la oscuridad", "una herradura en la piedra", "una crin al viento", "un potrillo torpe" },
    exclamacao = { "¡Arre!", "¡So!", "¡Quieto!", "¡Al galope!" },
    lugar = { "en una caballeriza", "en la grupa", "en un haras", "en un establo", "en un hipódromo" },
    coisa = { "una herradura", "una rienda", "un estribo", "un cepillo de crin", "un terrón de azúcar" },
}
D.gatos = {
    gosto = { "leche derramada", "pescado robado", "pelo", "comida de gato", "nata" },
    cheiro = { "pelo de gato", "caja de arena", "ovillo", "cojín tibio", "pescado" },
    comparacao = { "una cola que se mueve despacio", "un bigote que tiembla", "un ronroneo demasiado cerca", "una pata detrás del libro", "un ojo brillando en la oscuridad" },
    exclamacao = { "¡Shh, el gato!", "¡Miau!", "¡Quieto, bigotes!", "¡Socorro, garras!" },
    lugar = { "en el regazo de alguien", "encima de la estantería", "en un cojín", "en la ventana al sol", "detrás del sofá" },
    coisa = { "un ovillo", "un platito de leche", "un cascabel de collar", "un rascador", "un ratón de trapo" },
}
D.ilhas = {
    gosto = { "agua de coco", "pescado asado en brasas", "cangrejo", "fruta del pan", "agua de lluvia" },
    cheiro = { "arena caliente", "fogata de playa", "palmera", "alga", "madera de balsa" },
    comparacao = { "una botella llegando a la playa", "una fogata de náufrago", "una tortuga subiendo la playa", "una palmera torcida", "un barco en el horizonte" },
    exclamacao = { "¡Tierra a la vista!", "¡Socorro!", "¡Una vela en el horizonte!", "¡Estamos solos!" },
    lugar = { "en una isla desierta", "en una choza de náufrago", "en un arrecife", "en una laguna azul", "en lo alto de una palmera" },
    coisa = { "una balsa", "una botella con mensaje", "un diario de náufrago", "una red de pesca", "un catalejo roto" },
}
D.expedicoes = {
    gosto = { "nieve derretida", "galleta dura", "té de cantimplora", "carne en lata", "arena" },
    cheiro = { "lona de carpa", "hielo", "queroseno de farol", "camello", "viento seco" },
    comparacao = { "un trineo en la nieve", "una caravana en el horizonte", "una bandera clavada en la cumbre", "una tormenta de arena", "un mapa con espacios en blanco" },
    exclamacao = { "¡Adelante!", "¡Llegamos a la cumbre!", "¡Agua a la vista!", "¡Nadie pasó de aquí!" },
    lugar = { "en una carpa sobre el hielo", "en un oasis", "en lo alto de un glaciar", "en una caravana", "en el campamento base" },
    coisa = { "una brújula", "un trineo", "un diario de expedición", "una bandera", "un mapa inacabado" },
}
D.robos = {
    gosto = { "aceite de máquina", "óxido", "pila", "metal", "chispa" },
    cheiro = { "aceite", "circuito quemado", "ozono", "engranaje caliente", "cable" },
    comparacao = { "un robot apretando un tornillo", "un engranaje que cruje", "una luz que parpadea en el pecho", "una voz de lata", "un autómata de cuerda" },
    exclamacao = { "¡Bip-bop!", "¡Error! ¡Error!", "¡Encender!", "¡Obedezco!" },
    lugar = { "en una fábrica de robots", "en un taller", "en un laboratorio", "en una línea de montaje", "dentro de una caja de piezas" },
    coisa = { "un engranaje", "un tornillo suelto", "una llave de cuerda", "un panel de botones", "una placa de circuito" },
}
D.prisoes = {
    gosto = { "pan duro", "sopa aguada", "agua de taza de lata", "óxido de reja", "moho" },
    cheiro = { "piedra húmeda", "paja vieja", "óxido", "vela de celda", "moho" },
    comparacao = { "una llave girando en la cerradura", "marcas en la pared contando los días", "un carcelero haciendo la ronda", "una reja que cruje", "un túnel cavado con una cuchara" },
    exclamacao = { "¡Silencio en la celda!", "¡Fuga!", "¡Suelten al preso!", "¡Hora de la ronda!" },
    lugar = { "en una celda", "en una mazmorra", "tras las rejas", "en un patio de prisión", "en un túnel de fuga" },
    coisa = { "un manojo de llaves", "unas esposas", "una cadena", "una taza de lata", "una cuchara doblada" },
}
D.monstros = {
    gosto = { "humo de dragón", "azufre", "hueso roído", "lodo", "escama" },
    cheiro = { "azufre", "guarida", "lodo de pantano", "humo", "aliento de fiera" },
    comparacao = { "una sombra demasiado grande", "un rugido en la cueva", "una garra arañando la puerta", "un ojo enorme en la oscuridad", "un paso que hace temblar el piso" },
    exclamacao = { "¡Corre!", "¿Qué bicho es ese?", "¡Se despertó!", "¡Grrr!" },
    lugar = { "en una guarida", "debajo de la cama", "en una cueva", "en el fondo del lago", "detrás del armario" },
    coisa = { "una escama", "un diente enorme", "un huevo de dragón", "una garra", "una huella gigante" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.livros = {
    gosto = { "papel de borrador", "tinta de tintero", "cola de encuadernación", "papel de prueba", "lomo nuevo" },
    cheiro = { "tinta fresca", "papel guardado", "imprenta", "librería vieja", "cola de encuadernación" },
    comparacao = { "un manuscrito con la letra del autor", "una prueba llena de correcciones", "un capítulo entero tachado", "una dedicatoria borrada", "un prólogo más largo que el libro" },
    exclamacao = { "¡Qué manuscrito!", "¡Un capítulo más!", "¡Fin!", "¡Fe de erratas!" },
    lugar = { "en una imprenta", "en una librería de viejo", "en el escritorio de un escritor", "en un cajón de borradores", "en una editorial" },
    coisa = { "un manuscrito", "una pluma de escribir", "un tintero", "un fajo de pruebas", "una primera edición" },
}
D.musica = {
    gosto = { "resina de violín", "pastilla para la garganta", "papel pautado", "té con miel", "madera de piano" },
    cheiro = { "resina", "teclas de piano", "terciopelo de teatro", "partitura vieja", "cera de salón" },
    comparacao = { "una nota desafinada", "un piano desafinado", "un vals en el salón", "una cuerda que se rompe", "un aplauso al final" },
    exclamacao = { "¡Bravo!", "¡Otra!", "¡La mayor!", "¡Silencio, ya empieza!" },
    lugar = { "en un palco", "detrás del telón", "en el foso de la orquesta", "en la banqueta del piano", "en un quiosco de música" },
    coisa = { "una partitura", "un diapasón", "una batuta", "una caja de música", "un violín sin una cuerda" },
}
D.sonhos = {
    gosto = { "nube", "algodón de azúcar", "leche tibia", "almohada", "neblina" },
    cheiro = { "sábana limpia", "lavanda de cajón", "lluvia de madrugada", "almohada de plumas", "noche fresca" },
    comparacao = { "una escalera que no termina", "una puerta que se vuelve otra puerta", "un sueño que vuelve cada noche", "una caída sin suelo", "un reloj que se derrite" },
    exclamacao = { "¡Despierta!", "¡Solo fue un sueño!", "¡Qué pesadilla!", "¡Cinco minutos más!" },
    lugar = { "debajo de la cobija", "en una nube", "en un pasillo sin fin", "entre el sueño y la vigilia", "en el fondo de la almohada" },
    coisa = { "una almohada", "una lamparilla", "un cuaderno de sueños", "un atrapasueños", "una pluma suelta" },
}
D.velhice = {
    gosto = { "té de hinojo", "galletas de lata", "caldo de gallina", "polvorón", "caramelo de menta" },
    cheiro = { "naftalina", "agua de lavanda", "chal guardado", "cómoda", "pomada para el reumatismo" },
    comparacao = { "una mecedora que cruje", "un álbum de fotos", "una historia contada por quinta vez", "unas gafas en la punta de la nariz", "un reloj de péndulo" },
    exclamacao = { "En mis tiempos…", "¡Ay, la espalda!", "¡Habla más fuerte!", "¡Qué tiempos aquellos!" },
    lugar = { "en una mecedora", "en el porche", "en un asilo", "junto a la chimenea", "en una sala cerrada" },
    coisa = { "un bastón", "unas gafas", "un álbum de fotos", "un chal de punto", "una dentadura en el vaso" },
}
D.duplos = {
    gosto = { "polvo de arroz", "pegamento de bigote falso", "agua de espejo", "cera de máscara", "papel de carta falsificada" },
    cheiro = { "polvo de arroz", "peluca guardada", "pintura de disfraz", "camerino", "perfume prestado" },
    comparacao = { "un espejo que parpadea primero", "dos retratos iguales", "una firma falsificada", "un gemelo que nadie conocía", "un disfraz demasiado perfecto" },
    exclamacao = { "¿Cuál es el verdadero?", "¡Soy yo! O no.", "¡Quítate la máscara!", "¡Qué parecido!" },
    lugar = { "detrás de un espejo", "en un camerino", "en un baile de máscaras", "en un cuarto con dos retratos", "del otro lado del vidrio" },
    coisa = { "una máscara", "un bigote postizo", "una peluca", "un espejo rajado", "un retrato doble" },
}
D.viagem_tempo = {
    gosto = { "polvo de mañana", "engranaje oxidado", "aire del año que viene", "metal de reloj", "electricidad" },
    cheiro = { "aceite de reloj", "ozono", "papel de calendario", "polvo de siglo", "metal caliente" },
    comparacao = { "un reloj que anda hacia atrás", "un calendario sin año", "una carta que llegó antes de escribirse", "una aguja temblando", "un anacronismo en la página" },
    exclamacao = { "¿Qué año es hoy?", "¡Llegué demasiado temprano!", "¡Vuelve!", "¡El futuro no es así!" },
    lugar = { "dentro de una máquina del tiempo", "en un siglo equivocado", "en el año tres mil", "en una torre de reloj", "entre ayer y mañana" },
    coisa = { "un reloj de bolsillo", "un calendario arrancado", "una palanca", "un cronómetro", "el periódico de mañana" },
}
D.sobrenatural = {
    gosto = { "incienso de sesión", "vela negra", "hojas de té", "cera derretida", "aire quieto" },
    cheiro = { "incienso", "vela quemada", "baraja vieja", "terciopelo de cortina", "sal gruesa en la puerta" },
    comparacao = { "una mesa que se mueve sola", "una bola de cristal empañada", "un péndulo girando", "una carta sacada al revés", "un escalofrío que avisa antes" },
    exclamacao = { "¡Hay alguien aquí!", "¡Los espíritus respondieron!", "¡No mires atrás!", "¡Lo sentí!" },
    lugar = { "en una sesión a media luz", "en la tienda de una vidente", "alrededor de una mesa redonda", "en el gabinete de un ocultista", "dentro de un círculo de sal" },
    coisa = { "una bola de cristal", "una baraja", "un péndulo", "una vela negra", "un amuleto" },
}
D.classes = {
    gosto = { "pan duro", "caviar", "sopa de caridad", "champaña", "cáscara de papa" },
    cheiro = { "sopa de conventillo", "perfume caro", "humo de chimenea", "cuero de carruaje", "ropa de segunda mano" },
    comparacao = { "un mendigo en la puerta del banquete", "una araña de cristal", "un bolsillo roto", "una moneda partida en tres", "una mansión vista desde la cuneta" },
    exclamacao = { "¡Una limosna!", "¡Qué lujo!", "¡No quedó nada!", "¡Mayordomo!" },
    lugar = { "en un conventillo", "en una mansión", "en la fila de la sopa", "en un carruaje", "en la escalera de servicio" },
    coisa = { "un sombrero tendido", "una araña de cristal", "una moneda agujereada", "una tarjeta de visita dorada", "un zapato remendado" },
}
D.heranca = {
    gosto = { "atole de orfanato", "lacre de testamento", "pan compartido", "papel de notaría", "caramelo guardado" },
    cheiro = { "papel de notaría", "dormitorio de orfanato", "maleta vieja", "tinta de firma", "retrato guardado" },
    comparacao = { "un testamento leído en voz alta", "una canasta dejada en la puerta", "un retrato de padres que nadie conoció", "una carta sellada hasta la mayoría de edad", "un nombre escrito a lápiz en la maleta" },
    exclamacao = { "¿Quién hereda?", "¡Abran el testamento!", "¡No tengo a nadie!", "¡Un pariente rico!" },
    lugar = { "en un orfanato", "en una notaría", "en la puerta de una iglesia", "en el desván de unos parientes", "en la sala donde se lee el testamento" },
    coisa = { "un testamento", "un medallón con retrato", "una maleta con nombre", "una carta sellada", "una llave heredada" },
}
D.matrimonio = {
    gosto = { "pastel de boda del día anterior", "té frío de desayuno", "bombón de aniversario olvidado", "vino de bodas", "pan tostado quemado" },
    cheiro = { "azahar marchito", "un perfume que no es de la casa", "sábanas cambiadas", "velo guardado", "cena enfriándose" },
    comparacao = { "un anillo quitado del dedo", "una cama con dos mitades", "un silencio en la cena", "una carta escondida en el bolsillo del abrigo", "un retrato de boda torcido" },
    exclamacao = { "¡Sí, acepto!", "¿De quién es esta carta?", "Hasta que la muerte…", "¡Bodas de plata!" },
    lugar = { "en un altar", "en un comedor silencioso", "en un cuarto de huéspedes", "en el registro civil", "en una luna de miel" },
    coisa = { "una alianza", "un velo", "un álbum de boda", "una carta escondida", "un pastel de tres pisos" },
}
D.ruinas = {
    gosto = { "polvo de tumba", "arena del desierto", "piedra antigua", "papiro", "resina de momia" },
    cheiro = { "tumba cerrada", "papiro", "piedra caliente", "aire de pirámide", "museo sin ventanas" },
    comparacao = { "una inscripción que nadie sabe leer", "una momia de pie en el museo", "una columna caída", "una ciudad bajo la arena", "una puerta sellada hace tres mil años" },
    exclamacao = { "¡Una inscripción!", "¡No toques el sarcófago!", "¡Lo encontramos!", "¡Qué maldición!" },
    lugar = { "en una pirámide", "en una tumba", "en un templo en ruinas", "en una excavación", "en un museo cerrado de noche" },
    coisa = { "un papiro", "un escarabajo", "un sarcófago", "una pala de arqueólogo", "una estatuilla rota" },
}
D.exilio = {
    gosto = { "pan de otro país", "café de barco", "comida de casa recordada", "agua de puerto", "sal de lágrimas" },
    cheiro = { "maleta de cartón", "bodega de barco de emigrantes", "sello de pasaporte", "ropa de otro clima", "tierra de lejos" },
    comparacao = { "una maleta atada con cuerda", "una carta que tarda dos meses", "un nombre mal escrito en la aduana", "una ventana al mar equivocado", "una canción de la tierra que aquí nadie conoce" },
    exclamacao = { "¡Nunca más!", "¡Qué nostalgia!", "¡Documentos, por favor!", "¡Un día vuelvo!" },
    lugar = { "en un puerto", "en tercera clase", "en una pensión de inmigrantes", "en una aduana", "al otro lado del océano" },
    coisa = { "un pasaporte", "una maleta de cartón", "una carta de casa", "una fotografía arrugada", "un puñado de tierra en un pañuelo" },
}

return D
