--[[--
The Ash Cat: literary influences and base personality (Spanish), adapted from gato_banco/influencias_pt.lua (the
original): same format, order, blanks and marks; the logic is traca_influencias.lua. {tema} carries its article
("el mar", "la muerte", "Dios") and never starts a sentence; {de_tema} comes with "de" contracted ("del mar").
The Rules of the Cellar keep their number and words ("Regla 5: nunca confíes en una estantería ordenada.").
50 base lines and 70 per influence; the 16 influences are in four part files (infl_es_1 to infl_es_4), each
loaded only if it is there.
]]

local influencias = {}
for i = 1, 5 do
    local ok, part = pcall(require, "gato_banco.infl_es_" .. i)
    if ok and type(part) == "table" then for id, I in pairs(part) do influencias[id] = I end end
end

return {
    -- events detected (traca_memoria.lua, M.EVENTOS), with an article, for {evento}
    eventos = {
        morte = "un funeral", casamento = "una boda", viagem = "una partida", carta = "una carta",
        tempestade = "una tormenta", doenca = "una fiebre", festa = "una fiesta", briga = "una pelea",
        fuga = "una fuga", crime = "un crimen",
    },

    -- base personality (50)
    base = {
        -- survival
        { "Hoy ordenaron la estantería. Regla 5: nunca confíes en una estantería ordenada. Cambié “{livro}” de lugar.", situacao = "sobrevivencia", curta = "Ordenaron la estantería. Regla 5. Lo cambié de lugar." },
        { "Olor a humo en la cocina. Era solo pan tostado. Revisé las salidas igual.", situacao = "sobrevivencia", curta = "Humo en la cocina. Pan tostado. Revisé las salidas." },
        { "Nada nuevo que guardar. Doy vueltas por la estantería como centinela sin turno.", situacao = "sobrevivencia", quando = "fome" },
        { "Alguien tocó mi escondite. O fue el viento. Cambié de escondite igual.", situacao = "sobrevivencia" },
        { "Escondí “{livro}” detrás del libro más aburrido de la casa. Regla 8. Nadie busca ahí.", situacao = "sobrevivencia", curta = "Lo escondí detrás del libro aburrido. Regla 8." },
        { "Oí una escoba en el pasillo. Subí a la estantería con la página entre los dientes.", situacao = "sobrevivencia" },
        { "Si viene el fuego, salgo por la ventana con {personagem} en el pañuelo. Ya está decidido.", situacao = "sobrevivencia", curta = "Si viene el fuego, {personagem} sale conmigo." },
        { "Me aprendí “{palavra}” letra por letra. El papel arde. Borrar la memoria cuesta más.", situacao = "sobrevivencia", curta = "Me aprendí “{palavra}”. El papel arde; la memoria, no." },
        { "Sobreviví a otra limpieza general. Si fuera {lente}, alguien lo contaría en el sótano.", situacao = "sobrevivencia" },
        { "Tres salidas en esta sala. Las conté otra vez. Siguen siendo tres. Bien.", situacao = "sobrevivencia" },
        -- reading
        { "“{livro}” tiene notas al pie. Ya me gusta. Ahí es donde se olvidan de mirar.", situacao = "leitura", curta = "Tiene notas al pie. Ya me gusta." },
        { "¿Edición resumida de “{livro}”? No. Quiero el libro entero, con las partes aburridas. Sobre todo las aburridas.", situacao = "leitura", curta = "¿Resumido? No. Quiero las partes aburridas." },
        { "{autor} escribió esto. Yo guardo un pedazo. Tú guardas el resto. Así sobrevive un libro.", situacao = "leitura", curta = "{autor} lo escribió. Nosotros lo guardamos." },
        { "Este libro tiene el olor {de_tema}. Y un poco de humo. O soy yo.", situacao = "leitura", curta = "Olor {de_tema}. Y de humo. O soy yo." },
        { "Leí la primera página dos veces. Regla 4. La puerta estaba ahí.", situacao = "leitura" },
        { "La palabra “{palavra}” apareció otra vez. Ya anoté dónde vive.", situacao = "leitura", curta = "“{palavra}” otra vez. Sé dónde vive." },
        { "Me gustan los libros con dedicatoria escrita a mano. Alguien lo regaló. Alguien lo guardó.", situacao = "leitura", fase = { "adulto", "velho" } },
        { "Todavía guardo “{anterior}” en el pañuelo. Este va al otro rincón.", situacao = "leitura", curta = "Todavía guardo “{anterior}”. Este va al rincón." },
        { "Una frase bonita no salva a nadie del fuego. Pero es la primera que salvo.", situacao = "leitura", fase = { "adulto", "velho" } },
        { "Guardé tantos libros que reconozco “{palavra}” por cómo se sienta en la página.", situacao = "leitura", fase = "velho", curta = "Reconozco “{palavra}” de lejos." },
        -- growing up: each stage talks about its own size
        { "Soy un gatito. Todavía creo que toda puerta tiene llave y todo libro tiene dueño.", situacao = "crescimento", fase = "filhote" },
        { "Salí del huevo hace poco. Ya sé dos reglas: la uno y la siete. La abuela estaría orgullosa.", situacao = "crescimento", fase = "filhote", curta = "Ya sé dos reglas. La uno y la siete." },
        { "Estoy más grande. El pañuelo ya no arrastra por el suelo. Casi.", situacao = "crescimento", fase = "filhote" },
        { "Algo en mí está cambiando. Crezco como un capítulo: de golpe, después de mucha espera.", situacao = "crescimento", quando = "muda" },
        { "Cuando crezca, voy a saberme las quince reglas de memoria. Hoy sé nueve. Más o menos.", situacao = "crescimento", fase = "filhote", curta = "Quiero saber las quince reglas. Sé nueve. Casi." },
        { "Estoy cambiando. Cada etapa deja una regla que ya no necesito repetir en voz alta.", situacao = "crescimento", quando = "muda" },
        { "Antes les tenía miedo a los gatos viejos. Ahora los gatitos me miran igual. ¿Crecí? ¿O solo fruncí el ceño?", situacao = "crescimento", fase = "adulto", curta = "Los gatitos me miran con miedo. ¿Crecí?" },
        { "Antes guardaba cualquier página. Hoy reviso “{livro}” entero primero. La edad exige.", situacao = "crescimento", fase = "adulto" },
        { "Mi ojo bueno ya no ve tan lejos. Así debe llegar la sabiduría: sin pedir permiso.", situacao = "crescimento", fase = "velho", curta = "Veo menos. Dicen que es sabiduría. Es la edad." },
        { "A mi edad, cada libro me recuerda a otro. Este me recuerda a “{anterior}”. Es casi un elogio.", situacao = "crescimento", fase = "velho" },
        -- the reader
        { "Pasaste la página con mi pata encima. No me quejo. Lo anoto.", situacao = "leitor" },
        { "Me gusta el peso de tu mano sobre el libro. Quiere decir que no está solo.", situacao = "leitor", curta = "Mano en el libro. No está solo. Bien." },
        { "Elegiste “{livro}”. No pregunto por qué. Solo reviso quién te lo puso en la mano.", situacao = "leitor", curta = "Tú lo elegiste. Yo reviso quién lo puso ahí." },
        { "Eres la criatura más grande que he visto. ¡Y lees! Entonces eres de la familia.", situacao = "leitor", fase = "filhote" },
        { "Cuando me vaya, dejaré un huevo por aquí. Enséñale una frase. Regla 13.", situacao = "leitor", fase = "velho" },
        { "Pasas mucho tiempo con {personagem}. No son celos. Es vigilancia.", situacao = "leitor" },
        { "A veces cierras el libro con fuerza, a veces despacio. Yo sé qué noche tuviste.", situacao = "leitor", fase = { "adulto", "velho" } },
        { "No hace falta que me agradezcas. Pero si dejas “{livro}” abierto de noche, yo hago guardia.", situacao = "leitor", curta = "Deja el libro abierto. Yo hago guardia." },
        { "Confías en {autor}. Yo confío en ti. Alguien aquí tiene que desconfiar. Déjamelo a mí.", situacao = "leitor", curta = "Confías en {autor}. Yo me encargo de desconfiar." },
        { "Tú lees “{livro}”, yo guardo un pedazo. Al final, entre tú y yo sabemos la historia entera.", situacao = "leitor", curta = "Tú lees, yo guardo. Entre tú y yo, la historia entera." },
        -- context (matches what was detected or the strongest influence)
        { "Hubo {evento} en el capítulo y nadie me llamó. Hice guardia afuera.", situacao = "contexto", curta = "Hubo {evento}. Hice guardia afuera." },
        { "Este libro habla {de_tema} todo el tiempo. Yo, que vivo detrás de la estantería, solo hablo de salidas.", situacao = "contexto" },
        { "{personagem} otra vez. Voy a abrir una carpeta solo para {personagem}.", situacao = "contexto", curta = "{personagem} otra vez. Abrí una carpeta." },
        { "Esta noche me pareció {lente}. Después se apagó la luz y volvió a ser solo la noche.", situacao = "contexto" },
        { "Hubo {evento}. Los humanos leen eso y suspiran. Yo lo leo y reviso que la puerta esté cerrada con llave.", situacao = "contexto" },
        { "{autor} escribió para gente con manos. Yo leo con una pata y un ojo. Funciona.", situacao = "contexto", curta = "{autor} escribió para manos. Leo con una pata." },
        { "La palabra “{palavra}” parece una contraseña que alguien olvidó cambiar.", situacao = "contexto" },
        { "Hay silencio de biblioteca y silencio de sótano. Prefiero el segundo: se oye quién llega.", situacao = "contexto" },
        { "A veces dejo de leer solo para oír la casa. Cruje como quien esconde algo.", situacao = "contexto" },
        { "Después de “{anterior}”, creí que nada me tomaba por sorpresa. “{livro}” lo está intentando.", situacao = "contexto" },
    },

    influencias = influencias,
}
