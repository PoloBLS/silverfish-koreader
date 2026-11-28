--[[--
Como a Traça lê um livro em espanhol (traca_memoria.lua): as palavras de cada tema, evento, assunto e clima, e
as listas que acham personagens e lugares.

Temas, eventos, assuntos, clima e palavras genéricas têm índice próprio, usado só em página em espanhol: lá,
"son" (são), "sin" (sem) e "pan" (pão) não disparam nada do inglês. As outras listas (NEGACAO, TITULOS…)
completam as de traca_memoria.lua enquanto a página lida for em espanhol, e só então.

Tudo em minúsculas, menos as listas de palavras com maiúscula (NAO_NOMES, TITULOS, REFERENCIAS, lugares…).
Palavras soltas são exatas: o plural ou o verbo conjugado que importa entra na lista.
]]

local ES = {}

-- Palavras funcionais para reconhecer a língua da página: frequentes em espanhol e ausentes do português e do
-- inglês ("los" e "las" ficam de fora: "vê-los", "encontrá-las"; "donde" e "está" também: existem em português).
ES.FUNCIONAL = [[el y del es pero muy su sus yo él fue había cuando también estaba tenía entonces ahora hay
    usted eso esto dijo una uno ese esa mientras aunque después siempre hasta]]

-- Palavras que a regra de sempre conta para o português e que o espanhol também usa muito: não contam a favor do
-- português quando se decide se a página é espanhol (o português contra o inglês não muda).
ES.COMPARTILHADAS = [[que para como mas ella dos]]

-- Temas: as mesmas chaves de M.TEMAS.
ES.TEMAS = {
    morte = { "muerte", "morir", "murió", "muerto", "muerta", "muertos", "muertas", "tumba", "entierro", "cadáver",
              "luto", "funeral", "funerales", "sepulcro", "difunto", "difunta", "cementerio", "ataúd", "moría",
              "murieron" },
    amor = { "amor", "amores", "amar", "amaba", "amo", "beso", "besos", "besó", "besar", "besaba", "pasión",
             "corazón", "amante", "amantes", "querida", "querido", "novia", "novio", "ternura", "cariño",
             "enamorado", "enamorada", "adoraba" },
    guerra = { "guerra", "guerras", "batalla", "soldado", "soldados", "ejército", "enemigo", "enemigos", "arma",
               "armas", "tiro", "sangre", "guerrero", "guerreros", "combate", "regimiento", "cañón", "fusil" },
    mar = { "mar", "barco", "navío", "ola", "olas", "playa", "marinero", "marineros", "océano", "puerto",
            "naufragio", "orilla", "tripulación", "velero", "buque" },
    fe = { "dios", "dioses", "alma", "fe", "iglesia", "oración", "rezar", "pecado", "cielo", "infierno", "diablo",
           "sagrado", "sagrada", "sacerdote", "misa", "ángel" },
    dinheiro = { "dinero", "oro", "rico", "rica", "ricos", "pobre", "pobres", "deuda", "deudas", "banco", "precio",
                 "herencia", "fortuna", "riqueza", "riquezas", "acreedor", "acreedores", "salario", "monedas" },
    loucura = { "loco", "loca", "locura", "delirio", "sueños", "pesadilla", "fiebre", "alucinación", "demencia",
                "insensato", "delirante" },
    tempo = { "tiempo", "reloj", "años", "memoria", "recuerdo", "recuerdos", "pasado", "nostalgia", "viejo",
              "vieja" },
    cidade = { "ciudad", "calle", "calles", "plaza", "tranvía", "café", "multitud", "esquina", "barrio" },
    natureza = { "árbol", "árboles", "bosque", "selva", "río", "lluvia", "viento", "flor", "flores", "campo",
                 "pájaro", "hojas", "colina", "colinas", "monte" },
    comida = { "comida", "comer", "comió", "pan", "vino", "cena", "almuerzo", "banquete", "hambre", "cocina",
               "sopa", "carne", "fruta", "azúcar" },
    familia = { "familia", "madre", "padre", "hermano", "hermana", "hijo", "hija", "hijos", "hijas", "abuela",
                "abuelo", "heredero", "parientes", "marido", "esposa", "esposo", "prima", "primo", "primas", "primos",
                "mamá", "papá" },
    infancia = { "infancia", "niño", "niña", "niños", "niñas", "jugar", "juguete", "juguetes", "escuela",
                 "inocencia", "bebé" },
    politica = { "rey", "reina", "imperio", "gobierno", "revolución", "pueblo", "ley", "leyes", "trono", "príncipe",
                 "ministro", "partido", "partidos", "política", "político" },
    ciencia = { "ciencia", "experimento", "laboratorio", "química", "máquina", "invención", "electricidad",
                "científico", "anatomía" },
    solidao = { "soledad", "solitario", "solitaria", "aislado", "aislada", "silencio", "abandono", "exilio",
                "ausencia", "abandonado", "abandonada", "desamparo" },
    arte = { "arte", "pintura", "poema", "poesía", "artista", "cuadro", "teatro", "canción", "verso", "versos",
             "pintor", "música" },
    animais = { "caballo", "caballos", "perro", "perros", "gato", "lobo", "serpiente", "culebra", "ballena", "rata",
                "insecto", "pájaros", "bicho", "bestia" },
    noite = { "noche", "luna", "oscuridad", "estrellas", "madrugada", "vela", "farol", "crepúsculo", "medianoche" },
    viagem = { "viaje", "camino", "tren", "viajero", "horizonte", "equipaje", "mapa", "extranjero", "partió",
               "caminaba", "caminar" },
    vinganca = { "venganza", "vengar", "odio", "traición", "traicionó", "rencor", "culpa", "castigo", "enemistad" },
    liberdade = { "libertad", "libre", "libres", "prisión", "preso", "esclavo", "esclavos", "esclavitud", "cadenas",
                  "cautiverio", "cárcel" },
    saber = { "libro", "libros", "leer", "lectura", "biblioteca", "saber", "verdad", "conocimiento", "filosofía",
              "estudio" },
    medo = { "miedo", "terror", "pavor", "monstruo", "fantasma", "embrujado", "grito", "escalofrío", "espanto" },
    navios = { "mástil", "mástiles", "cubierta", "ancla", "anclas", "popa", "proa", "estribor", "babor", "timón", "velamen", "aparejo", "zarpar", "zarpó", "grumete", "contramaestre" },
    fronteira = { "rancho", "corral", "sheriff", "pradera", "vaquero", "vaqueros", "ganado", "lazo", "carreta", "carretas", "pampa", "pampas", "gaucho", "gauchos", "estancia", "estancias", "potro", "rodeo", "peón", "peones" },
    trens = { "ferrocarril", "ferrocarriles", "locomotora", "locomotoras", "rieles", "vagón", "vagones", "maquinista", "andén", "trenes" },
    detetives = { "detective", "detectives", "inspector", "comisario", "sospechoso", "sospechosos", "coartada", "investigación", "interrogatorio" },
    coroas = { "castillo", "castillos", "armadura", "trompetas", "cortesanos", "torneo", "estandarte", "heraldo" },
    caes = { "perrito", "perritos", "cachorro", "cachorros", "ladrido", "ladridos", "ladró", "ladrar", "perrera", "hocico", "gruñó", "sabueso", "sabuesos", "galgo" },
    piratas = { "pirata", "piratas", "bucanero", "bucaneros", "corsario", "corsarios", "tesoro", "tesoros", "saqueo", "botín", "doblones", "galeón", "alfanje" },
    medicos = { "médico", "médicos", "cirujano", "cirujanos", "cirugía", "pacientes", "hospital", "hospitales", "enfermera", "enfermeras", "clínica", "diagnóstico", "consultorio" },
    fantasmas = { "fantasmas", "aparición", "apariciones", "espectro", "espectros", "espectral", "aparecido", "aparecidos", "embrujada" },
    espaco = { "planeta", "planetas", "interestelar", "galaxia", "galaxias", "órbita", "astronave", "espacial", "alienígena", "alienígenas", "extraterrestre", "extraterrestres", "astronauta", "asteroide", "meteoro", "cohete", "marciano", "marcianos" },
    clero = { "sermón", "sermones", "púlpito", "predicador", "cura", "curas", "vicario", "párroco", "parroquia", "congregación", "obispo", "monja", "monjas", "convento", "monasterio", "monje", "monjes", "sotana", "sacristía", "capellán" },
    revolucoes = { "revoluciones", "revolucionario", "revolucionarios", "rebelde", "rebeldes", "rebelión", "barricada", "barricadas", "insurrección", "motín", "levantamiento", "conspiradores", "patriotas", "guillotina" },
    escolas = { "colegio", "colegios", "internado", "alumno", "alumnos", "alumna", "alumnas", "lección", "lecciones", "recreo", "pizarra", "cuaderno", "cuadernos", "examen", "exámenes", "latín", "gramática", "uniforme" },
    jardins = { "jardín", "jardines", "jardinero", "cantero", "rosal", "rosales", "rosas", "lirios", "tulipanes", "seto", "invernadero", "podar", "regadera", "huerta", "huerto" },
    cavalos = { "riendas", "rienda", "yegua", "jinete", "jinetes", "galope", "galopar", "galopó", "estribo", "estribos", "crin", "cascos", "establo", "caballeriza", "herradura", "trotar", "trote", "brida", "potrillo" },
    gatos = { "gatito", "gatitos", "ronronear", "ronroneaba", "ronroneó", "maullido", "maulló", "maullar", "bigotes", "garras", "ovillo", "felino" },
    ilhas = { "isla", "islas", "islote", "náufrago", "náufragos", "arrecife", "arrecifes", "laguna", "balsa", "remos", "canoa", "huracán" },
    expedicoes = { "expedición", "expediciones", "explorador", "exploradores", "glaciar", "glaciares", "iceberg", "trineo", "trineos", "iglú", "cumbre", "desierto", "desiertos", "caravana", "oasis", "dunas", "camello", "camellos" },
    robos = { "robot", "robots", "autómata", "autómatas", "androide", "androides", "engranajes", "circuito", "circuitos", "cíborg" },
    prisoes = { "celda", "celdas", "carcelero", "carceleros", "presidiario", "presidiarios", "condenado", "condenados", "rejas", "mazmorra", "penitenciaría", "recluso", "reclusos", "centinela" },
    monstros = { "monstruos", "monstruoso", "monstruosa", "dragón", "dragones", "fiera", "fieras", "ogro", "ogros", "abominación", "licántropo" },
    livros = { "manuscrito", "manuscritos", "editor", "editores", "tipografía", "novelista", "novelistas", "poeta", "poetas", "escritor", "escritores", "tintero", "librería", "librero", "libreros", "borrador", "borradores", "folletín" },
    musica = { "orquesta", "melodía", "músico", "músicos", "ópera", "cantante", "cantantes", "piano", "violín", "violonchelo", "flauta", "sinfonía", "concierto", "partitura" },
    sonhos = { "soñar", "soñaba", "soñó", "soñé", "ensueño", "ensueños", "sonámbulo", "pesadillas", "ensoñación" },
    velhice = { "vejez", "viejito", "viejita", "viejitos", "anciano", "anciana", "ancianos", "abuelita", "abuelito", "nietos", "nietas", "bisabuela", "bisabuelo", "reumatismo", "bastón", "dentadura", "jubilado", "jubilación", "asilo", "arrugas", "chal", "mecedora" },
    duplos = { "sosia", "gemelo", "gemelos", "impostor", "impostores", "disfraz", "disfrazado", "identidad", "parecido" },
    viagem_tempo = { "paradoja", "anacronismo", "cronómetro", "futurista", "milenio", "milenios", "dimensión", "dimensiones", "prehistórico", "prehistórica", "dinosaurio", "dinosaurios" },
    sobrenatural = { "sobrenatural", "ocultismo", "espiritismo", "médium", "vidente", "clarividencia", "telepatía", "premonición", "hipnotismo", "magnetismo" },
    classes = { "miseria", "mendigo", "mendigos", "limosna", "limosnas", "conventillo", "mayordomo", "lujo", "palacete", "millonario", "indigente", "alquiler", "casera", "pensión", "empeño", "céntimo", "centavo", "servidumbre" },
    heranca = { "huérfano", "huérfana", "huérfanos", "orfanato", "testamento", "heredó", "heredar", "desheredado", "desheredada", "legado", "notario", "albacea", "tutor", "adoptado", "adoptada", "adopción", "bastardo", "expósito" },
    matrimonio = { "adulterio", "divorcio", "viuda", "viudo", "viudez", "suegra", "suegro", "noviazgo", "prometida", "prometido", "infidelidad" },
    ruinas = { "ruinas", "momia", "momias", "faraón", "faraones", "jeroglífico", "jeroglíficos", "pirámide", "pirámides", "arqueólogo", "arqueología", "excavación", "sarcófago", "inscripciones" },
    exilio = { "exiliado", "exiliados", "destierro", "desterrado", "emigrante", "emigrantes", "emigró", "inmigrante", "inmigrantes", "inmigración", "refugiado", "refugiados", "pasaporte", "muelle", "vapores", "patria", "apátrida" },
}

-- Comuns demais para fazer um tema sozinhas: só contam com outra palavra do mesmo tema na página.
ES.GENERICAS = [[tiempo años viejo vieja calle calles multitud esquina plaza niño niña niños escuela noche luna
    vela estrellas libro libros leer lectura saber verdad estudio pobre rico rica banco precio oro madre padre
    hijo hija hermano hermana corazón alma cielo dios libre libres sangre enemigo ola playa barco puerto flor flores
    viento río campo pájaro árbol cena almuerzo cocina vino pan rey reina príncipe pueblo ley teatro canción cuadro
    verso sueños fiebre culpa silencio camino caballo perro marido esposa prima primo]]

-- Eventos: as mesmas chaves de M.EVENTOS ("sobre" e "nota" ficam fora de carta: são palavras de todo dia).
ES.EVENTOS = {
    morte = { "murió", "muerto", "muerta", "entierro", "enterraron", "ataúd", "luto", "velorio", "funeral",
              "cadáver", "falleció" },
    casamento = { "boda", "bodas", "casamiento", "casaron", "casó", "novia", "novio", "altar", "nupcias", "anillo",
                  "matrimonio" },
    viagem = { "partió", "partida", "viaje", "viajó", "camino", "carruaje", "llegó", "llegada", "embarcó",
               "partieron", "partir" },
    carta = { "carta", "cartas", "escribió", "correo", "misiva", "esquela" },
    tempestade = { "tempestad", "tormenta", "trueno", "relámpago", "relámpagos", "vendaval", "temporal" },
    doenca = { "enfermedad", "enfermo", "enferma", "fiebre", "médico", "tos", "lecho" },
    festa = { "fiesta", "baile", "danza", "bailaron", "banquete", "música" },
    briga = { "pelea", "riña", "discusión", "gritó", "insulto", "insultó", "pelearon", "disputa" },
    fuga = { "huyó", "huida", "fuga", "escapó", "escondió", "persecución", "huir", "huyeron" },
    crime = { "crimen", "asesinato", "mató", "asesino", "robo", "policía", "ladrón" },
}

-- Assuntos do capítulo: as mesmas chaves de traca_banco/assuntos.lua.
ES.ASSUNTOS = {
    pai = { "padre", "papá", "hijo", "consejo", "heredero", "paterno", "bendición" },
    pressagio = { "cartas", "baraja", "naipes", "suerte", "destino", "profecía", "presagio", "augurio", "agüero",
                  "adivina", "adivino", "vidente", "sino", "predicción", "pitonisa" },
    antepassados = { "antepasado", "antepasados", "abuelo", "bisabuelo", "linaje", "genealogía", "descendencia",
                     "herencia", "apellido", "blasón", "ancestral", "escudo de armas" },
}

-- Clima sem dicionário de sentimento: palavras que esquentam (+1) ou esfriam (-1) a página.
ES.CLIMA_MAIS = [[feliz felices alegría alegre risa rió sonrió sonrisa bello bella hermoso hermosa dulce esperanza
    paz luz amable cariño ternura felicidad encantado encantada delicioso]]
ES.CLIMA_MENOS = [[triste tristeza dolor miedo lloró llanto lágrimas oscuro sombra sombras odio rabia ira sufrimiento
    desesperación frío angustia horror melancolía infeliz infelices desdicha pena espanto]]

-- Expressões feitas que enganariam a contagem (padrões Lua, em minúsculas).
ES.EXPRESSOES = {
    "muert[oa]s? de risa", "muert[oa]s? de cansancio", "muert[oa]s? de hambre", "muert[oa]s? de miedo",
    "morir%a* de risa", "mar de gente", "guerra fría", "por el amor de dios", "dios mío", "gracias a dios",
    "si dios quiere", "todo el tiempo", "de vez en cuando", "a veces", "corazón de oro", "de memoria",
    "sin duda", "vale la pena", "valía la pena", "merece la pena", "menos mal",
}

-- As listas abaixo completam as de traca_memoria.lua em página em espanhol.

ES.NEGACAO = [[no nunca jamás ni nada nadie ningún ninguna ninguno sin tampoco]]

ES.DETERMINANTES = [[el la los las un una unos unas su sus mi mis tu tus nuestro nuestra nuestros nuestras este
    esta estos estas ese esa esos esas aquel aquella aquellos aquellas al del cada algún alguna]]

ES.EU = [[yo me mí conmigo mi mis mío mía míos mías]]

ES.PREP_LUGAR = [[en a hacia]]

ES.VERBO_FALA = [[dijo decía preguntó respondió contestó gritó murmuró exclamó susurró habló continuó añadió
    replicó repuso repitió observó insistió explicó declaró prosiguió interrumpió advirtió suplicó]]

ES.VERBO_PESSOA = [[dijo habló preguntó respondió gritó murmuró susurró miró sonrió rió lloró pensó sintió suspiró
    volvió salió entró llegó partió murió mató besó abrazó corrió levantó sentó paró vio oyó recordó despertó
    durmió tembló dudó insistió continuó tomó cogió abrió cerró quiso sabía amaba odiaba asintió]]

ES.NAO_NOMES = [[El La Los Las Lo Le Les Un Una Unos Unas Y O Pero Sin Con Para Por Sobre Entre Hasta Desde Contra
    Hacia Según Tras Ante Bajo Durante Mientras Aunque Si Sí No Ni Que Qué Quien Quién Quienes Como Cómo Donde
    Dónde Cuando Cuándo Porque Pues Entonces Luego Después Antes Ahora Ya Aún Todavía Siempre Nunca Jamás Hoy Ayer
    Mañana Aquí Allí Allá Ahí Acá Yo Tú Él Ella Ellos Ellas Nosotros Nosotras Vosotros Usted Ustedes Mi Mis Tu Tus
    Su Sus Este Esta Estos Estas Ese Esa Esos Esas Aquel Aquella Eso Esto Aquello Todo Toda Todos Todas Nada Nadie
    Algo Alguien Cada Otro Otra Otros Mucho Mucha Muchos Poco Más Menos Muy Bien Mal Tan Tanto Así También Tampoco
    Señor Señora Señorita Señores Don Doña Dios Capítulo Parte Libro Calle Plaza Avenida Iglesia Castillo Ciudad
    Rey Reina Príncipe Princesa Conde Condesa Duque Duquesa Marqués Marquesa Barón General Coronel Capitán
    Doctor Padre Madre Fray Sor Hermano Hermana Tío Tía Abuelo Abuela Santo Santa San Virgen Majestad Alteza
    Excelencia Vuestra Vuestro Nuestro Nuestra Primero Primera Segundo Segunda Gran Grande Pequeño Pequeña Nuevo
    Nueva Viejo Vieja Norte Sur Este Oeste Enero Febrero Marzo Abril Mayo Junio Julio Agosto Septiembre Setiembre
    Octubre Noviembre Diciembre Lunes Martes Miércoles Jueves Viernes Sábado Domingo Navidad Pascua Ah Oh Ay Eh
    Era Fue Había Estaba Tenía Dijo Hay Es Son Está Estoy Soy Fui Voy Va Vamos Bueno Buena Buenos Buenas Gracias
    Adiós Hola Mire Oiga Vaya Claro Acaso Quizá Quizás Tal Usía Vuesa Merced Imperio República Reino Universidad
    Academia Guerra Revolución Cielo Infierno Paraíso Fin Español Española Españoles Francés Francesa Inglés
    Inglesa Alemán Italiano Americano Americana]]

ES.PAPEL_TEATRO = [[Rey Reina Príncipe Princesa Duque Conde Criado Criada Nodriza Doctor Capitán Fraile Bufón
    Mensajero Gracioso Galán Dama]]

ES.ABREVIACAO = [[Sr Sra Srta Sres Dr Dra Ud Uds Vd Vds Dn Da Excmo Excma Ilmo Ilma Rvdo]]

ES.ANTES_LUGAR = [[río calle plaza avenida playa monte sierra isla laguna lago cabo puerto fuerte barrio hacienda
    rancho villa ciudad pueblo valle bahía golfo san santa santo]]

ES.DEPOIS_LUGAR = [[]]

ES.TITULOS = [[Don Doña Sr Sra Srta Señor Señora Señorita Dr Dra Doctor Doctora Padre Fray Sor Hermano Hermana Tío
    Tía Capitán Coronel Teniente Sargento General Conde Condesa Duque Duquesa Marqués Marquesa Barón Baronesa
    Profesor Profesora Maestro Maestra Abuelo Abuela Ño Ña]]

-- título antes do nome → gênero (em minúsculas)
ES.TITULO_M = [[don señor sr doctor dr padre fray hermano tío capitán coronel teniente sargento general conde duque
    marqués barón profesor maestro abuelo rey príncipe compadre]]
ES.TITULO_F = [[doña señora sra señorita srta doctora dra sor hermana tía condesa duquesa marquesa baronesa
    profesora maestra abuela reina princesa comadre]]

ES.REFERENCIAS = [[Cervantes Quijote Lope Calderón Quevedo Góngora Garcilaso Unamuno Lorca Machado Galdós Bécquer
    Darío Neruda Borges Cortázar Platón Aristóteles Sócrates Napoleón Jesús Cristo Moisés Biblia Corán Venus
    Júpiter Apolo Ulises Edipo Prometeo Narciso Satanás Lucifer Homero Dante Shakespeare Goethe Colón Bolívar]]

ES.LUGARES_CONHECIDOS = [[España Francia Inglaterra Escocia Irlanda Italia Alemania Prusia Austria Suiza Holanda
    Bélgica Rusia Polonia Grecia Turquía Egipto Persia India China Japón Portugal Brasil Argentina Chile Perú
    México Cuba Colombia Venezuela Uruguay Paraguay Bolivia Ecuador Guatemala Honduras Nicaragua Panamá América
    Europa África Asia Londres París Roma Lisboa Madrid Berlín Viena Moscú Venecia Florencia Nápoles Ginebra
    Jerusalén Constantinopla Sevilla Barcelona Valencia Toledo Salamanca Granada Córdoba Cádiz Málaga Zaragoza
    Bilbao Castilla Aragón Andalucía Galicia Cataluña Navarra León Mancha Extremadura Asturias Lima Bogotá
    Caracas Quito Santiago Montevideo Habana Mediterráneo Atlántico Pacífico Ebro Tajo Guadalquivir Andes
    Pirineos Alpes Sena Támesis Nilo Danubio Rin]]

ES.INTERJEICOES = [[Ah Oh Ay Eh Ea Bah Huy Ojalá Caramba Diablos Hola Uf Puf Ja Vaya]]

ES.LUGAR_ANTES = [[estado ciudad villa pueblo aldea río sierra calle plaza barrio puerto isla laguna monte avenida
    valle bahía playa cabo hacienda provincia]]

ES.PREPOSICAO = [[de del en para con por a al hacia desde]]

ES.PESSOA_NOME = [[hombre mujer moza mozo muchacho muchacha niña niño viejo vieja señor señora sargento teniente
    coronel padre médico médica criado criada esclavo esclava viuda viudo novia novio marido esposa hijo hija
    madre hermano hermana tío tía abuelo abuela amigo amiga gitano gitana patrón patrona]]

ES.FALA_EXTRA = [[repuso replicó explicó indagó bramó declaró concedió protestó admitió prosiguió completó
    interrumpió acudió observó ponderó atajó gimió quejó dijera hablara]]

ES.GENTE_EXTRA = [[mandó contó atendió halló cambió observaba comía comió bebía bebió llegara sonreía lloraba miraba
    pensaba sentía decía quería gustaba amó casó nació rezó rezaba cantó cantaba bailó escribió leyó besaba abrazaba
    fumaba fumó dormía despertaba soñó soñaba guiñó enrojeció gemía sollozó tosió arrodilló volvió acercó despidió
    agradeció prometió juró decidió resolvió esperó esperaba calló callaba oía escuchaba leía escribía caminó huyó
    volviera saliera entrara muriera naciera]]

return ES
