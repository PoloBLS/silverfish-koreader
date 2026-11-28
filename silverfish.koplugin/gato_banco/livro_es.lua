--[[--
The Ash Cat's lines about what you're reading (Spanish), adapted from gato_banco/livro_pt.lua (the original):
same lists, order and marks.
  livro[stage]       %s = the current book
  personagem[stage]  %s = a frequent character of the book
  palavra[stage]     %s = the last hard word (one line per stage, with trait marks)
Stages: filhote, adulto, velho. Marks <pole:…|…> and <dominio:…|> as in traca_voz.lua.
]]

return {
    livro = {
        filhote = {
            "“%s” es grande. Voy a guardar un pedazo por día.",
            "Todavía estoy guardando “%s”. Despacio, para no perder nada.<dominio: Huele a {cheiro}.|>",
            "¿Será que “%s” termina bien? Cuéntamelo sin contármelo.",
            "Soñé con “%s” anoche. <corajosa:Yo salvaba a todos.|romantica:Fue bonito.|Me dio miedo.>",
            "¿“%s” tiene notas al pie? Ojalá.",
            "A la abuela le gustaría “%s”. Creo.",
            "“%s” hace ruido cuando paso la página. ¿Eso es bueno?",
        },
        adulto = {
            "“%s”. Lomo revisado, salidas también.",
            "Todavía archivando “%s”. <otimista:Ligero. Buena señal.|Pesado. Como era de esperar.>",
            "Quien escribió “%s” conocía un sótano. Se nota.",
            "Después de “%s”, necesito <romantica:un pañuelo|medrosa:una luz encendida|una puerta con llave> y silencio.",
            "“%s” no cambia el mundo. Pero guarda un pedazo de él.",
            "¿“%s”? Linda portada. Voy a revisar el interior.<dominio: Huele a {cheiro}, por cierto.|>",
            "Guardé mi pedazo de “%s”. El resto te toca a ti.",
        },
        velho = {
            "“%s” me recuerda un libro que saqué de las cenizas.",
            "Ya guardé libros peores que “%s”. Y mejores. Este se queda.",
            "“%s” va para los gatitos. A mi manera.",
            "A mi edad, “%s” se lee despacio. Bien.",
            "“%s” huele a edición antigua. <erudita:Revisé el colofón.|Me gustó.>",
            "Sigo pensando en “%s”. <amarga:Termina mal, te apuesto.|otimista:Va a terminar bien. Lo presiento.|Ya veremos.>",
            "Guardé “%s” en el pañuelo. Todavía cabe.",
        },
    },
    personagem = {
        filhote = {
            "%s me <corajosa:desafía. Me gustó|romantica:ablanda el corazón|asusta un poco>.",
            "Me gusta %s. <romantica:Me gusta mucho.|cinica:Por ahora.|¿Eso se puede?>",
            "%s apareció otra vez. Revisé las salidas.",
            "¿Será que %s guarda un secreto? Parece.",
            "Si %s necesitara un escondite, le prestaría el mío.",
            "%s habla bonito. La abuela decía que hay que desconfiar.",
            "Cada vez que aparece %s, yo <medrosa:me escondo|corajosa:me acerco más|presto atención>.",
        },
        adulto = {
            "%s otra vez. La carpeta engorda.",
            "Conozco gente como %s. <otimista:Termina bien, aunque no lo creas.|Termina mal.>",
            "%s habla como quien nunca revisó una puerta.",
            "Si me encontrara con %s, <romantica:guardaría sus cartas|medrosa:saldría por la ventana|le haría unas preguntas>.",
            "%s esconde algo. Yo también. Somos colegas.",
            "Anotado: %s miente en el capítulo equivocado.",
            "%s es de los que dejan la taza encima del libro. Bajo vigilancia.",
        },
        velho = {
            "%s me recuerda a un gato del sótano. Buena gente.",
            "Ya vi a muchos como %s. Algunos sobrevivían.",
            "%s va a la lista de los que vale la pena recordar.",
            "A mi edad, uno perdona a %s. Casi.",
            "%s carga más de lo que muestra. Conozco el peso.",
            "Les voy a contar de %s a los gatitos. A mi manera.",
            "%s otra vez. Me gustan los que vuelven.",
        },
    },
    palavra = {
        filhote = "Guardé la palabra “%s”. <otimista:Sabe a domingo.|medrosa:Creo que es la contraseña de alguien.|erudita:Voy a memorizar la entrada del diccionario.|Ahora es mía.>",
        adulto = "“%s”. Archivado. <erudita:Palabra noble; nadie la usa.|popular:Palabra de diccionario. Sirve.|Puede ser una contraseña.>",
        velho = "“%s”. Esa se la enseño a los gatitos. <amarga:Antes de que la olviden.|otimista:Les va a gustar.|A mi manera.>",
    },
}
