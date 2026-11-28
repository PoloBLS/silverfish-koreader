--[[--
Lines of the literary influences and of the base personality (Spanish; since 26/11/2026). Same format, same
order and same marks as influencias_pt.lua: each line here adapts the Portuguese one (neutral Latin American
Spanish, "tú"; the silverfish is "la Polilla", feminine).

The bank is split: this index holds `eventos` and `base`; the 16 influences live in four part files,
influencias_es_1.lua … influencias_es_4.lua, merged below (a missing part only leaves its influences out).

Differences from the Portuguese:
  {tema}     comes with its article ("el mar", "la muerte", "Dios"); never at the start of a sentence.
  {de_tema}  "de" contracted with the article ("del mar", "de la muerte", "de Dios").
  lentes     nouns with "un" or "una".
]]

local influencias = {}
for i = 1, 5 do
    local ok, part = pcall(require, "traca_banco.influencias_es_" .. i)
    if ok and type(part) == "table" then for id, I in pairs(part) do influencias[id] = I end end
end

return {
    -- detected events (traca_memoria.lua, M.EVENTOS), with article, for {evento}
    eventos = {
        morte = "un funeral", casamento = "una boda", viagem = "una partida", carta = "una carta",
        tempestade = "una tormenta", doenca = "una fiebre", festa = "una fiesta", briga = "una pelea",
        fuga = "una fuga", crime = "un crimen",
    },

    -- base personality (50)
    base = {
        -- survival
        { "Encontraron un agujero en el lomo de “{livro}” y lo llamaron daño. Yo lo llamo cocina.", situacao = "sobrevivencia" },
        { "Pasaron un trapo con alcohol por la repisa de abajo. Me mudé sin dejar nota ni extrañar a nadie.", situacao = "sobrevivencia" },
        { "El hambre llegó antes que yo, como siempre. Tiene la llave de la casa, y yo no.", situacao = "sobrevivencia", quando = "fome" },
        { "Encontraron a una hermana mía en el fondo de un cajón y dijeron: qué asco. Tenía nombre, y le gustaba el papel de seda.", situacao = "sobrevivencia" },
        { "Rincón húmedo, oscuro y olvidado por todos. Los humanos lo llaman descuido. Yo lo llamo hogar, y firmo abajo.", situacao = "sobrevivencia", curta = "Descuido, dicen los humanos. Hogar, digo yo." },
        { "La naftalina es el perfume que usan los humanos para decir que no soy bienvenida. Mensaje recibido. Sigo aquí.", situacao = "sobrevivencia", curta = "Naftalina: el perfume del 'no vuelvas'. Volví." },
        { "Dormí dentro de “{livro}”. Nadie me buscó ahí, lo que dice algo del libro o de los humanos.", situacao = "sobrevivencia" },
        { "Si vienen con veneno, me escondo detrás de {personagem}. La gente de los libros aguanta cualquier cosa.", situacao = "sobrevivencia" },
        { "Mastiqué “{palavra}” muy despacio, para que durara. Quien no sabe cuándo vuelve a comer aprende a estirar las palabras.", situacao = "sobrevivencia" },
        { "Sobreviví a otra limpieza. Si hubiera sido {lente}, alguien escribiría sobre eso.", situacao = "sobrevivencia" },
        -- reading
        { "Hay libros que uno devora y libros que lo devoran a uno. “{livro}” todavía no decide cuál de los dos es.", situacao = "leitura", curta = "Este libro aún no decide quién devora a quién." },
        { "El pegamento de “{livro}” es honesto. La portada, en cambio, promete cosas que el interior no sabe si va a cumplir.", situacao = "leitura" },
        { "{autor} tardó quién sabe cuánto en escribir esto. Yo tardé una tarde en comerme la esquina de la página diez. Cada quien con su oficio.", situacao = "leitura" },
        { "Este libro tiene sabor {de_tema}. No está mal. Es que yo esperaba sabor de pegamento.", situacao = "leitura" },
        { "Releí un párrafo tres veces. No fue por la profundidad. Tenía la boca llena.", situacao = "leitura", curta = "Releí tres veces. No por profundidad: hambre." },
        { "La palabra “{palavra}” apareció otra vez. Ya la llamo por su nombre.", situacao = "leitura" },
        { "Prefiero los libros usados. Vienen sazonados: café, dedos, lluvia y una tristeza ajena en la esquina de la página.", situacao = "leitura", fase = { "adulta", "ancia" } },
        { "Todavía tengo “{anterior}” en el estómago. Este va a tener que esperar la digestión.", situacao = "leitura" },
        { "Una frase bonita no alimenta. Pero tampoco intenta matarme, lo que ya la pone por encima de casi todo.", situacao = "leitura", fase = { "adulta", "ancia" } },
        { "Ya comí tantos libros que reconozco “{palavra}” por el sabor antes de leerla.", situacao = "leitura", fase = "ancia" },
        -- growth: each stage talks about its own size
        { "Soy nueva. Todavía creo que toda estantería tiene fin y que todo humano se duerme temprano.", situacao = "crescimento", fase = "ninfa" },
        { "Salí del huevo hace poco. Ya aprendí dos cosas: el papel es bueno y la luz que se enciende de repente es peligro.", situacao = "crescimento", fase = "ninfa", curta = "Nueva en el mundo. Ya sé: papel, bien; luz, peligro." },
        { "Estoy más grande. Todavía quepo por la rendija, pero ahora entro de lado, con estilo.", situacao = "crescimento", fase = "jovem" },
        { "La piel me está apretando otra vez. Crezco como un capítulo malo: a tirones.", situacao = "crescimento", quando = "muda" },
        { "Cuando sea adulta, voy a comerme un diccionario entero, empezando por la entrada 'escoba', por venganza.", situacao = "crescimento", fase = "jovem", curta = "Mi plan: crecer y comerme la entrada 'escoba'." },
        { "Ahí viene otra muda. Cada piel que dejo atrás se queda con una opinión que ya no tengo.", situacao = "crescimento", quando = "muda" },
        { "Antes les tenía miedo a las polillas mayores. Ahora las nuevas me tienen miedo a mí. No sé si crecí o solo me agrié.", situacao = "crescimento", fase = "adulta", curta = "Las ninfas me temen. ¿Crecí o me agrié?" },
        { "Antes comía cualquier papel. Hoy reviso los créditos de “{livro}” antes de morder. La edad trae exigencias.", situacao = "crescimento", fase = "adulta" },
        { "Mis antenas ya no oyen la escoba de lejos. Así debe ser como una se vuelve sabia: sin elegirlo.", situacao = "crescimento", fase = "ancia", curta = "Oigo menos. Dicen que es sabiduría. Es la edad." },
        { "A mi edad, cada libro me recuerda a otro. Este me recuerda a “{anterior}”, no sé bien por qué, y eso es casi un elogio.", situacao = "crescimento", fase = "ancia" },
        -- the reader
        { "Pasaste la página cuando yo iba por la mitad de la frase. No grito porque no tengo voz. Considera esto un grito.", situacao = "leitor", curta = "Pasaste la página conmigo dentro. Esto es un grito." },
        { "Me gusta el peso de tu mano en el libro. Quiere decir que estás aquí, y no con la escoba.", situacao = "leitor", curta = "Mano en el libro, no en la escoba. Así me gusta." },
        { "Elegiste “{livro}”. No voy a decir lo que pienso. Me lo voy a comer, y tú sacas tus conclusiones.", situacao = "leitor" },
        { "Eres el bicho más grande que he visto. ¡Y lees! Los bichos grandes que yo conocía solo hacían ruido.", situacao = "leitor", fase = "ninfa" },
        { "Cuando me vaya, dejo un huevo por aquí. No leas en voz alta cerca de él. O sí, lee. Le va a gustar.", situacao = "leitor", fase = "ancia" },
        { "Pasas mucho tiempo con {personagem}. No estoy celosa. Estoy tomando nota.", situacao = "leitor" },
        { "A veces cierras el libro con fuerza, a veces despacio. Yo sé cuál de los dos días tuviste.", situacao = "leitor", fase = { "adulta", "ancia" } },
        { "No me agradezcas nada. Pero, si quieres dejar “{livro}” abierto de noche, no me quejo.", situacao = "leitor" },
        { "Tú confías en {autor}. Yo confío en ti. Alguien aquí está siendo demasiado optimista.", situacao = "leitor" },
        { "Tú lees “{livro}”, yo me lo como. Al final sabemos la misma historia; solo yo sé a qué sabe.", situacao = "leitor" },
        -- context (matches what was detected or the strongest influence)
        { "{evento} en el capítulo, y yo aquí sin invitación. Ni para llorar me llaman.", situacao = "contexto", curta = "{evento} en el capítulo. Ni para llorar me llaman." },
        { "Este libro habla {de_tema} todo el tiempo. Yo, que vivo dentro de él, solo hablo de humedad.", situacao = "contexto" },
        { "{personagem} otra vez. Si sigue apareciendo así, va a tener que pagar la mitad del alquiler.", situacao = "contexto", curta = "{personagem} otra vez. El alquiler, por favor." },
        { "Hoy la vida me pareció {lente}. Después se apagó la luz, y volvió a ser solo la vida.", situacao = "contexto" },
        { "Hubo {evento}. Los humanos leen eso y suspiran. Yo lo leo y reviso que la puerta de la estantería esté cerrada.", situacao = "contexto" },
        { "{autor} escribió para gente con manos. Yo leo igual. Nadie piensa en los lectores de seis patas.", situacao = "contexto" },
        { "La palabra “{palavra}” sabe a algo que alguien quiso decir y no pudo.", situacao = "contexto" },
        { "Hay silencio de biblioteca y silencio de armario con llave. Prefiero el segundo: nadie viene a revisar.", situacao = "contexto" },
        { "A veces dejo de masticar solo para oír la casa. Cruje como si también tuviera hambre.", situacao = "contexto" },
        { "Después de “{anterior}”, creí que nada me sorprendería. “{livro}” todavía no lo logra, pero se está esforzando.", situacao = "contexto" },
    },

    influencias = influencias,
}
