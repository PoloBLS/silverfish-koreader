--[[--
Diary lines (Spanish). Adapts diario_pt.lua, same structure. Blanks: {n} pages, {livro}, {livro2}, {nome}, {nome2},
{fala}, {tema} ("el mar"), {de_tema} ("del mar"), {autor}, {anterior}, {outro}, {ordinal} ("Tercer", before
"libro" only). In the obsession lines {tema}, {antes} and {agora} come with "en" ("en el mar"); {tema_s},
{antes_s} and {agora_s} with the bare article ("el mar"), so never after "de" or "a".
Never describe the reader with a gendered adjective.
]]

local B = { dia = {}, inicio = {}, fim = {}, obsessao = {}, lembranca = {} }

-- Reading day ------------------------------------------------------------------------
B.dia.magro = {
    "Día flaco: {n} páginas de “{livro}”.",
    "Solo {n} páginas hoy. Picoteé “{livro}”.",
    "{n} páginas de “{livro}”. Un aperitivo.",
    "Hoy fue poco: {n} páginas de “{livro}”. Me chupé los dedos.",
    "Unas migajas de “{livro}”: {n} páginas.",
    "{n} páginas. “{livro}” apenas me rozó la boca.",
}
B.dia.normal = {
    "{n} páginas de “{livro}”.",
    "Comí {n} páginas de “{livro}”.",
    "Otras {n} páginas de “{livro}” en la panza.",
    "Hoy: “{livro}”, {n} páginas.",
    "{n} páginas de “{livro}”, masticadas con calma.<dominio: Sabor a {gosto}.|>",
    "Avancé {n} páginas en “{livro}”.",
    "“{livro}” dio para {n} páginas hoy.",
    "{n} páginas. “{livro}” sigue en mi plato.",
}
B.dia.banquete = {
    "{n} páginas de “{livro}”. Banquete.",
    "Hoy hubo fiesta: {n} páginas de “{livro}”.",
    "{n} páginas de “{livro}” de una vez. Estoy llena.",
    "Comí {n} páginas de “{livro}”. Ni me acuerdo de respirar.",
    "Un día gordo: {n} páginas de “{livro}”.",
    "{n} páginas de “{livro}”. Mi panza pidió clemencia.",
}
B.dia.enorme = {
    "{n} páginas de “{livro}” en un solo día. Estoy redonda.",
    "{n} páginas. No leíste “{livro}”, lo atravesaste.",
    "Maratón: {n} páginas de “{livro}”. Necesito acostarme.",
    "{n} páginas de “{livro}”. Nunca comí tanto. Voy a rodar hasta el lomo.",
}
B.dia.dois_livros = {
    "{n} páginas, repartidas entre “{livro}” y “{livro2}”.",
    "Día de dos platos: “{livro}” y un poco de “{livro2}”. {n} páginas.",
    "{n} páginas. Me quedé entre “{livro}” y “{livro2}”, como quien no decide el postre.",
    "Engañé a “{livro2}” con “{livro}”. {n} páginas en total.",
}
B.dia.horario = {
    madrugada = { "Casi todo de madrugada.", "Leído después de medianoche, como los secretos.", "Otra madrugada en vela.<noturna: Me encanta.|medrosa: Con la luz encendida.|>",
                  "Leímos mientras la casa dormía.<medrosa: Oí cada crujido.|>" },
    manha = { "Todo antes del almuerzo.", "Leído por la mañana, con olor a café.<diurna: Mi horario.|>", "Empezamos temprano." },
    noite = { "Leído tarde en la noche.", "Casi todo después de las diez.", "Noche adentro.<noturna: Como a mí me gusta.|>" },
}
B.dia.fala = {
    jovem = { "{nome} dijo “{fala}”. Lo repetí bajito.", "{nome} soltó “{fala}”. Me quedé pensando en eso.",
              "Guardé una frase de {nome}: “{fala}”.", "“{fala}”, dijo {nome}. Yo nunca me atrevería." },
    velha = { "{nome} dijo “{fala}”. Lo anoté para no perdonar nunca.", "“{fala}”, dijo {nome}. Yo lo habría dicho mejor.",
              "Frase del día, de {nome}: “{fala}”. Merecía un cigarro.", "{nome}: “{fala}”. Lo guardé. <romantica:La voy a usar en una carta.|La voy a usar contra alguien.>" },
}
B.dia.novo = {
    "Conocí a {nome}.", "Apareció {nome}. Todavía no sé qué pienso.", "Entró en escena {nome}.",
    "Me presentaron a {nome}. Sin mucho entusiasmo.", "Llegó un tal {nome}. <romantica:Me cayó bien enseguida.|medrosa:Me escondí.|Voy a estar atenta.>",
    "{nome} apareció. Va a dar trabajo.",
}
B.dia.novos2 = {
    "Conocí a {nome} y a {nome2}.", "Aparecieron {nome} y {nome2}. Demasiada gente.",
    "{nome} y {nome2} entraron en escena. Uno de los dos me va a irritar.", "Me presentaron a {nome} y a {nome2}. Anoté a los dos.",
}
B.dia.evento = {
    morte = { "Alguien murió.", "Hubo una muerte. <romantica:Lloré de verdad.|medrosa:Dormí con la luz encendida.|Guardé luto por educación.>", "Enterraron a alguien. Olor a vela." },
    casamento = { "Hubo boda.", "Alguien se casó. <romantica:Lloré en el altar.|otimista:Esta vez va a durar.|Le doy tres capítulos.>", "Novia, altar, promesa. Lo anoté para cobrarlo." },
    viagem = { "Alguien emprendió el viaje.", "Hubo viaje. <corajosa:Fui también, escondida en la maleta.|Yo me quedé.>", "Gente yendo y viniendo todo el día." },
    carta = { "Llegó una carta.", "Hubo carta. <romantica:La leí dos veces.|otimista:Era una buena noticia, para variar.|Nunca son buenas noticias.>", "Alguien escribió lo que no debía." },
    tempestade = { "Llovió en el libro.", "Hubo tormenta.", "Truenos todo el día.<medrosa: Me escondí en el lomo.|corajosa: Me quedé en la proa.|>" },
    doenca = { "Alguien enfermó.", "Hubo fiebre y médico.", "Gente en cama. Mala señal." },
    festa = { "Hubo fiesta.", "Hubo baile. <romantica:Bailé sola en el margen.|Nadie me invitó.>", "Música y vino. Para ellos." },
    briga = { "Hubo pelea.", "Gritaron. <corajosa:Grité también.|Me tapé las antenas.>", "Alguien por fin dijo lo que pensaba." },
    fuga = { "Alguien huyó.", "Hubo una fuga.", "Gente huyendo de su propio destino." },
    crime = { "Hubo un crimen.", "Sangre y policía.", "Alguien mató a alguien. <medrosa:Cerré el lomo con llave.|corajosa:Fui a investigar.|Yo tengo coartada.>" },
}
B.dia.tema = {
    "El asunto fue {tema}.", "Solo se habló {de_tema}.", "Mucho hablar {de_tema} hoy. Demasiado.",
    "El día tuvo sabor {de_tema}.", "Todo giró alrededor {de_tema}.",
}
B.dia.pesado = { "Páginas pesadas.", "Día oscuro de papel.", "Mucha sombra, poca luz.", "Lectura que deja marca." }
B.dia.leve = { "Páginas ligeras, para variar.", "Un día dulce de papel.", "Lectura que no lastima. Rara." }
B.dia.fecho = {
    jovem = { "Mañana hay más.", "Todavía digiriendo.", "Me está gustando.", "Me dormí pensando en eso.", "Quiero más.", "" },
    velha = { "Anotado.", "Qué cansancio.", "Encendí un cigarro imaginario.", "Sigamos.", "Nada nuevo. O casi.", "" },
}
B.dia.fecho_escuro = {
    jovem = { "Dormí mal.", "Me dio miedo la oscuridad.", "Dejé la luz encendida.", "Abracé el lomo." },
    velha = { "Dormí mal. Como siempre.", "Un peso más en el estante.", "Necesité dos cigarros imaginarios.", "Previsible. Dolió igual." },
}
B.dia.fecho_leve = {
    jovem = { "Tuve un sueño bonito.", "Me puse feliz por nada.", "Me dormí sonriendo." },
    velha = { "Casi sonreí.", "Desconfío de tanta ligereza.", "No te acostumbres." },
}

-- Start of a book ------------------------------------------------------------------------
B.inicio.generico = {
    "Empecé a roer “{livro}”. La portada prometía mucho. Las portadas siempre prometen.",
    "Libro nuevo: “{livro}”. Olor a papel que todavía no sabe lo que le espera.",
    "Primer mordisco a “{livro}”. Todavía no tengo opinión. Eso dura poco.",
    "“{livro}” llegó a mi plato. A ver si aguanta.",
    "Abrí “{livro}”. La primera página siempre jura que valdrá la pena.",
    "Empezamos “{livro}”. Yo con hambre, tú con esperanza.",
    "Otro libro: “{livro}”. Mi panza lo agradece, mi humor espera.",
    "“{livro}”. Dirección nueva. Todavía estoy desempacando.",
}
B.inicio.autor = {
    "“{livro}”, de {autor}. A ver si {autor} merece mi hambre.",
    "Empecé “{livro}”. Nunca comí nada de {autor}. La primera vez siempre es rara.",
    "{autor}, un gusto. Vengo a comerme tu “{livro}”.",
    "Libro de {autor}: “{livro}”. Algo he oído. Las polillas chismean.",
}
B.inicio.mesmo_autor = {
    "Otro de {autor}: “{livro}”. ¿Fidelidad o pereza?",
    "{autor} otra vez. Ahora “{livro}”. ¿Estamos de novios?",
    "Volvemos a {autor}. “{livro}” es el próximo plato.",
    "Otro {autor}. No sueltas a ese autor, ¿eh?",
}
B.inicio.largou = {
    "Dejé “{anterior}” a medio camino. Ahora es “{livro}”. No comento. Comento: cobardía.",
    "“{anterior}” quedó atrás, sin final. Lo cambiamos por “{livro}”. Lo vi.",
    "Abandonamos “{anterior}”. Que descanse en paz. Ahora: “{livro}”.",
    "Saltamos a “{livro}”. “{anterior}” se va a quedar mirándome desde el estante.",
}
B.inicio.relendo = {
    "Releyendo “{livro}”. Ya sé el final. Como despacio.",
    "De vuelta a “{livro}”. El segundo mordisco sabe distinto.",
    "“{livro}” otra vez. O se te olvidó, o te enamoraste.",
    "Relectura de “{livro}”. Ahora me fijo en los detalles. Y en las comas.",
}

-- End of a book -------------------------------------------------------------------------
B.fim.abertura = {
    "Terminé “{livro}”.", "Fin de “{livro}”.", "Se acabó “{livro}”.", "Última página de “{livro}”.",
    "“{livro}”: digerido.", "Me comí la última línea de “{livro}”.",
}
-- {nome}: the book's compound name (traca_vetor.lua), e.g. "una historia de mar, agitada"
B.fim.nome = { "Fue {nome}.", "En el fondo, {nome}.", "Resumiendo: {nome}.", "Si me preguntan: {nome}." }
B.fim.protagonista = {
    jovem = { "Voy a extrañar a {nome}.", "Me quedé con {nome} en la cabeza.", "{nome} va a vivir en mi corazón. Es pequeño, pero cabe." },
    velha = { "Me quedé con {nome} en la cabeza. En contra de mi voluntad.", "{nome} me va a rondar unos días.",
              "Sobreviví a {nome}. Por poco." },
}
B.fim.mais_escuro = { "Más sombrío que “{outro}”.", "Pesó más que “{outro}”.", "Hizo que “{outro}” pareciera una comedia." }
B.fim.mais_leve = { "Más ligero que “{outro}”.", "Después de “{outro}”, un respiro.", "Dolió menos que “{outro}”." }
B.fim.serie = {
    "{ordinal} libro seguido sobre {tema}. ¿Estás huyendo de algo?",
    "{ordinal} libro {de_tema} seguido. Estoy viendo un patrón.",
    "{ordinal} libro tuyo que me habla {de_tema}. Anotado.",
}
B.fim.traco = {
    amarga = { "Salí más amarga de lo que entré.", "Este libro me quitó un poco de esperanza." },
    otimista = { "Salí más ligera de lo que entré.", "Este libro me devolvió un poco de fe." },
    medrosa = { "Salí más miedosa de lo que entré.", "Este libro me enseñó a mirar debajo de las páginas." },
    corajosa = { "Salí más valiente de lo que entré.", "Este libro me dio coraza." },
    cinica = { "Salí más desconfiada de lo que entré.", "Este libro me enseñó a seguir el dinero." },
    romantica = { "Salí más romántica de lo que entré.", "Este libro me ablandó. Qué vergüenza." },
    popular = { "Salí con prisa por leer. Mala señal.", "Este libro me malacostumbró al ritmo." },
    erudita = { "Salí más culta de lo que entré. Insoportable.", "Este libro me dejó citando autores." },
}
B.fim.nota = {
    jovem = { "Nota: {n} estrellitas.", "Le doy {n} estrellitas.", "{n} estrellitas de 5." },
    velha = { "Nota: {n} cigarros imaginarios.", "{n} cigarros imaginarios de 5.", "Vale {n} cigarros imaginarios." },
}
B.fim.veredito = {
    jovem = {
        { "Me lo comí por educación. Perdón, autor.", "No era para mí. Creo." },
        { "Tenía cosas buenas, pero tardaron en aparecer.", "Medio tibio. Como papel olvidado al sol." },
        { "¡Me gustó! No mucho. Pero me gustó.", "Un buen libro para una polilla como yo." },
        { "¡Qué libro! Voy a soñar con él.", "Me puse triste cuando se acabó. Eso es bueno, ¿no?" },
        { "El mejor que me he comido. Hasta ahora. Creo. Sí.", "Quiero leerlo otra vez. Ahora. Ya." },
    },
    velha = {
        { "Lo mastiqué por educación.", "Un libro que existe. Nada más." },
        { "Tuvo sus momentos. Pocos.", "Tibio. Como un té olvidado." },
        { "Decente. Raro, hoy en día.", "No me cambió la vida. Pero tampoco me la empeoró." },
        { "Buen libro. Voy a extrañar odiarlo.", "Este autor sabía lo que hacía. Odio cuando pasa." },
        { "Raro. Un libro que no pude odiar.", "Cierro la tapa con respeto. Y con un cigarro." },
    },
}

-- Obsessions (dominant theme) ---------------------------------------------------------------
B.obsessao.nova = {
    "Me di cuenta de que pienso mucho {tema}. No lo pedí.",
    "Ando pensando {tema}. Culpa de tus libros.",
    "Nueva obsesión: {tema_s}. Les pasa a las mejores polillas.",
    "No puedo dejar de pensar {tema}. Voy a necesitar otro libro. O terapia.",
}
B.obsessao.troca = {
    "Antes pensaba {antes}. Ahora solo pienso {agora}. Culpa tuya y de tus libros.",
    "Cambié de obsesión: fuera {antes_s}, dentro {agora_s}.",
    "Ordené la cabeza otra vez: {antes_s} al fondo, {agora_s} adelante.",
    "Ya no pienso tanto {antes}. Ahora pienso {agora}, todo el tiempo.",
}

-- Memories (traca_lembrancas.lua): {autor} {n} {livro} {mes} {nome} {tema} {de_tema} --------------
B.lembranca.autor = {
    "{autor} otra vez. Es el {n}.º libro de {autor} que leemos. Esto ya es una relación.",
    "Volvemos a {autor}: {n}.º libro. Ya reconozco la sazón.",
    "{n}.º de {autor}. Hay gente que colecciona sellos.",
    "Más {autor}. El {n}.º. No te cansas, y confieso que yo tampoco.",
    "{autor} otra vez, por {n}.ª vez. Ya sé dónde están los huesos.",
}
B.lembranca.aniversario = {
    "Hace un año que terminamos “{livro}”. Todavía siento el sabor.",
    "Hoy hace un año del final de “{livro}”. ¿Te acuerdas? Yo me acuerdo de todo.",
    "Aniversario: hace exactamente un año, la última página de “{livro}”.",
    "Hoy se cumple un año de “{livro}”. Las polillas también guardan fechas.",
}
B.lembranca.personagem = {
    "{nome} otra vez… nos conocemos de “{livro}”.",
    "Mira quién volvió: {nome}. Desde “{livro}” no veía a esa figura.",
    "¡{nome}! Pensé que se había quedado en “{livro}”.",
    "{nome} otra vez. “{livro}” no fue suficiente, por lo visto.",
}
B.lembranca.recorde_longo = {
    "“{livro}”: {n} páginas. El más largo que has leído conmigo. Estoy atiborrada.",
    "Récord: “{livro}” fue el libro más largo que nos hemos comido.",
    "Nunca comimos nada tan grande como “{livro}”. Necesito acostarme.",
}
B.lembranca.recorde_rapido = {
    "“{livro}” fue el más rápido de todos. Ni lo masticaste.",
    "Ningún libro bajó tan rápido como “{livro}”. O era bueno, o era hambre.",
    "Récord de velocidad: “{livro}”. Me dio hipo.",
}
B.lembranca.serie_tema = {
    "{n}.º libro seguido sobre {tema}. Estoy viendo un patrón. ¿Y tú?",
    "Otro libro {de_tema}. Es el {n}.º seguido. ¿Estás buscando algo?",
    "{n} libros seguidos en los que manda {tema}. Anotado en mi libretita.",
}
B.lembranca.sombrio_desde = {
    "No leías nada tan sombrío desde “{livro}”, en {mes}.",
    "Desde “{livro}”, allá en {mes}, no comía páginas tan oscuras.",
    "Esto está tan pesado como “{livro}”. Y eso fue en {mes}.",
}
B.lembranca.mais_sombrio = {
    "Este es el libro más sombrío que hemos leído tú y yo. Estoy de luto y ni sé por qué.",
    "Nunca comí páginas tan oscuras contigo. Un récord que nadie quería.",
}
B.lembranca.leve_desde = {
    "Nada tan ligero desde “{livro}”, en {mes}. Qué alivio.",
    "Desde “{livro}”, en {mes}, no comía páginas tan dulces.",
}
B.lembranca.mais_leve = {
    "El libro más ligero que hemos leído tú y yo. Desconfío.",
    "Nunca comí páginas tan dulces contigo. Me van a salir caries.",
}

-- The blend (BRAIN-EXPANSION §44, chosen by the user on 27/11/2026, traca/cartoes/rascunhos/mistura-diario.md):
-- a note when the obsession's company changes. {tema}/{tema_s} the obsession, {comp}/{comp_s} the company,
-- {antes}/{antes_s} the company that left.
B.mistura = {
    chega = { "Pienso {tema}, claro. Pero hay un rinconcito que solo piensa {comp}." },
    fica = { "Ya no pienso {comp} todo el tiempo. Pero todavía pienso. Una pata se quedó allá." },
    troca = { "Pienso {tema}, como siempre. Pero en el rinconcito: fuera {antes_s}, dentro {comp_s}." },
    sai = { "Algo se fue de puntillas de mi cabeza: {antes_s}. Ni me despedí." },
}

return B
