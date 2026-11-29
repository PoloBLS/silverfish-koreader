--[[--
Polilla (Silverfish): the Spanish interface texts and everyday lines.

ui:       Portuguese sentence (the key used by Lingua.t) → Spanish translation. Keys copied from traca_en.lua.
estado:   the same lists as traca_estado.lua, in Spanish (same structure as EN.estado).
contexto: the same lists as traca_contexto.lua, in Spanish (same structure as EN.contexto).

Adapted from the Portuguese original (the English only checks meaning): neutral Latin American Spanish, "tú",
the silverfish is "la Polilla" (feminine), the Ash Cat is "el Gato de Ceniza". The joke comes before fidelity.
See ../translations/es/GUIDE.md.
]]

local ES = {}

ES.ui = {
    -- plugin, menus and notices
    ["Traça"] = "Polilla",
    ["Traça: ver o bichinho"] = "Polilla: ver al bichito",
    ["Sua traça. Funciona sem internet."] = "Tu polilla. Funciona sin internet.",
    ["A Traça virou %s!"] = "¡La Polilla ahora es %s!",
    ["A Traça saiu da lombada. Com fome, claro."] = "La Polilla salió del lomo. Con hambre, claro.",
    ["Nasci do ovo da geração %d.%s"] = "Nací del huevo de la generación %d.%s",
    [" Tenho uma obsessão herdada: %s. Nunca pedi por isso."] = " Tengo una obsesión heredada: %s. Nunca la pedí.",
    ["A Traça da geração %d leu tudo o que podia e deixou um ovo.\n\n“%s”\n\nVeja a LINHAGEM no menu."] =
        "La Polilla de la generación %d leyó todo lo que pudo y dejó un huevo.\n\n“%s”\n\nMira el LINAJE en el menú.",
    ["Idioma da Traça"] = "Idioma de la Polilla",
    ["Idioma…"] = "Idioma…",
    ["Automático (idioma do KOReader)"] = "Automático (idioma de KOReader)",

    -- stages
    ["ovo"] = "huevo", ["ninfa"] = "ninfa", ["jovem"] = "joven", ["adulta"] = "adulta", ["anciã"] = "anciana",
    ["filhote"] = "gatito", ["adulto"] = "adulto", ["velho"] = "viejo",  -- the cat's stages (traca_species.lua)
    -- the cat's screen texts (traca_species.lua)
    ["FILHOTE"] = "GATITO", ["ADULTO"] = "ADULTO", ["VELHO"] = "VIEJO",
    ["Acordar o gato (teste)"] = "Despertar al gato (prueba)", ["Acordar a Traça (teste)"] = "Despertar a la Polilla (prueba)",
    -- the brood screen (traca_tela.lua, TracaTela:pintarNinhada)
    ["NINHADA"] = "NIDADA", ["O BANDO TODO"] = "TODA LA BANDA", ["O BANDO"] = "LA BANDA",
    ["NA ATIVA"] = "EN ACCIÓN", ["LENDO"] = "LEYENDO",
    ["DIA"] = "DÍA", ["DIAS"] = "DÍAS", ["GERAÇÃO"] = "GENERACIÓN",
    ["PRONTO!"] = "¡LISTO!", ["EM SEGREDO"] = "EN SECRETO",
    ["COMENDO AGORA"] = "COMIENDO AHORA", ["GUARDANDO AGORA"] = "GUARDANDO AHORA",
    ["OVO DE TRAÇA"] = "HUEVO DE POLILLA", ["OVO DE GATO"] = "HUEVO DE GATO",
    ["Acordar %s?\n%s vai dormir com o tempo parado: sem fome e sem envelhecer."] =
        "¿Despertar a %s?\n%s va a dormir con el tiempo detenido: sin hambre y sin envejecer.",
    ["Chocar este ovo?\n%s vai dormir com o tempo parado: sem fome e sem envelhecer."] =
        "¿Incubar este huevo?\n%s va a dormir con el tiempo detenido: sin hambre y sin envejecer.",
    ["Acordar"] = "Despertar", ["Chocar"] = "Incubar",
    -- the farewells when going to sleep, the cat's lineage and its egg (traca_species.lua)
    ["Uma soneca entre duas páginas. A minha preferida."] = "Una siesta entre dos páginas. Mi favorita.",
    ["Quem acordar: as margens são minhas."] = "Quien despierte: los márgenes son míos.",
    ["Sem fome enquanto eu durmo. Só sonho com papel."] = "Sin hambre mientras duermo. Solo sueño con papel.",
    ["Durmo com um olho aberto. O bom."] = "Duermo con un ojo abierto. El bueno.",
    ["Você guarda o resto do livro, cúmplice. Como sempre."] = "Tú guardas el resto del libro, cómplice. Como siempre.",
    ["Regra 14: se alguém me viu entrar, não fui eu que saí."] =
        "Regla 14: si alguien me vio entrar, no fui yo el que salió.",
    ["GERAÇÃO %d · EM VIDA"] = "GENERACIÓN %d · VIVO",
    ["Árvore vazia. Ótimo. Menos nomes pra acharem."] = "Árbol vacío. Perfecto. Menos nombres para que encuentren.",
    ["(de dentro do ovo:) Psst. Tá seguro aí fora?"] = "(desde dentro del huevo:) Psst. ¿Es seguro allá afuera?",
    -- the cat's batch 3 (traca_species.lua)
    ["NOTAS DO PORÃO"] = "NOTAS DEL SÓTANO", ["OBSESSÃO %s"] = "OBSESIÓN %s", ["O LEGADO"] = "EL LEGADO",
    ["PÁGINAS ARQUIVADAS"] = "PÁGINAS ARCHIVADAS",
    ["Regra 13: ensina uma frase a um filhote. Eu ensinei."] = "Regla 13: enséñale una frase a un gatito. Yo lo hice.",
    ["Fecha a porta devagar. Eles ainda escutam."] = "Cierra la puerta despacio. Todavía escuchan.",
    ["O lenço é seu agora. Não deixa ninguém tocar."] = "El pañuelo es tuyo ahora. No dejes que nadie lo toque.",
    ["Quem destrói um bom livro mata a própria razão. Milton sabia."] =
        "Quien destruye un buen libro mata a la razón misma. Milton lo sabía.",
    ["DAS CINZAS"] = "DE LAS CENIZAS", ["TIROU A 1ª PÁGINA DAS CINZAS"] = "SACÓ LA 1ª PÁGINA DE LAS CENIZAS",
    ["100 PÁGINAS ARQUIVADAS"] = "100 PÁGINAS ARCHIVADAS", ["1.000 PÁGINAS ARQUIVADAS"] = "1.000 PÁGINAS ARCHIVADAS",
    ["5.000 PÁGINAS ARQUIVADAS"] = "5.000 PÁGINAS ARCHIVADAS", ["10.000 PÁGINAS ARQUIVADAS"] = "10.000 PÁGINAS ARCHIVADAS",
    ["EM CAMPO"] = "EN MISIÓN", ["SABE AS REGRAS DE COR"] = "SABE LAS REGLAS DE MEMORIA",
    ["ENSINA AS REGRAS"] = "ENSEÑA LAS REGLAS",
    ["ARQUIVO VIVO"] = "ARCHIVO VIVO", ["JOGO DUPLO"] = "DOBLE JUEGO", ["NOTAS NA MARGEM"] = "NOTAS AL MARGEN",
    -- the creature's name (traca_nome.lua, TracaTela:pedirNome)
    ["Como vai se chamar?"] = "¿Cómo se va a llamar?", ["Nome"] = "Nombre", ["Nome…"] = "Nombre…",
    ["Agora não"] = "Ahora no", ["Cancelar"] = "Cancelar", ["Sortear"] = "Al azar", ["Pronto"] = "Listo",
    ["Até %d caracteres"] = "Hasta %d caracteres", ["Use até %d caracteres."] = "Usa hasta %d caracteres.",
    ["Use só letras, números, espaços e hífen."] = "Usa solo letras, números, espacios y guiones.",
    -- the welcome screen's name step (traca_boasvindas.lua)
    ["(de dentro do ovo:) E eu vou me chamar como? Capricha."] = "(desde dentro del huevo:) ¿Y cómo me voy a llamar? Esmérate.",
    ["DIGITE UM NOME"] = "ESCRIBE UN NOMBRE",
    ["GATO-DAS-CINZAS"] = "GATO DE CENIZA", ["ESTOQUE"] = "RESERVA", ["%s PÁG. ARQUIVADAS"] = "%s PÁG. ARCHIVADAS",
    ["%s PÁG. ARQUIVADA"] = "%s PÁG. ARCHIVADA",
    ["OS GATOS QUE VIERAM ANTES"] = "LOS GATOS DE ANTES",
    ["TUDO A SALVO"] = "TODO A SALVO", ["O SUFICIENTE"] = "LO SUFICIENTE", ["RESTAM POUCAS"] = "QUEDAN POCAS",
    ["NADA DE NOVO"] = "NADA NUEVO", ["NADA A GUARDAR"] = "NADA QUE GUARDAR",
    ["NAS CINZAS"] = "EN LAS CENIZAS",
    ["COM ORGULHO"] = "CON ORGULLO", ["DE VIGIA"] = "DE GUARDIA", ["OUVINDO COISAS"] = "OYENDO COSAS", ["COM MEDO"] = "CON MIEDO",
    ["TUDO LIMPO"] = "TODO LIMPIO", ["EM SERVIÇO"] = "DE SERVICIO", ["DESCONFIANDO"] = "DESCONFIANDO", ["ROSNANDO"] = "GRUÑENDO",
    ["EM PAZ"] = "EN PAZ", ["DE VIGÍLIA"] = "EN VELA", ["OSSOS VELHOS"] = "HUESOS VIEJOS",
    ["O ovo rachou! Saiu um filhote, e a primeira coisa que fez foi conferir as saídas."] =
        "¡El huevo se agrietó! Salió un gatito, y lo primero que hizo fue revisar las salidas.",
    ["O filhote cresceu. Agora pergunta menos e confere mais a porta."] =
        "El gatito creció. Ahora pregunta menos y revisa más la puerta.",
    ["Chegou a vez do gato de ensinar as Regras, não só de seguir."] =
        "Al gato le llegó el turno de enseñar las Reglas, no solo de seguirlas.",
    ["Saiu do esconderijo. Conferiu as saídas duas vezes antes de dar oi."] =
        "Salió del escondite. Revisó las salidas dos veces antes de saludar.",
    ["O gato da geração %d desceu ao porão uma última vez, para deixar as páginas onde as próximas gerações vão procurar.\n\n“%s”\n\nVeja a LINHAGEM no menu."] =
        "El gato de la generación %d bajó al sótano una última vez, para dejar sus páginas donde las próximas generaciones van a buscar.\n\n“%s”\n\nMira el LINAJE en el menú.",
    ["O ovo rachou! Nasceu uma ninfa. Ela já parece preocupada."] = "¡El huevo se agrietó! Nació una ninfa. Ya parece preocupada.",
    ["A Traça trocou de pele e cresceu. Continua nervosa."] = "La Polilla cambió de piel y creció. Sigue nerviosa.",
    ["A Traça virou adulta. Leu o suficiente para ficar desconfiada do mundo."] =
        "La Polilla ya es adulta. Leyó lo suficiente para desconfiar del mundo.",
    ["A Traça virou anciã. Sabe demais. Carrega o peso de todos os livros."] =
        "La Polilla ya es anciana. Sabe demasiado. Carga con el peso de todos los libros.",

    -- belly and mood
    ["CHEIA"] = "LLENA", ["SATISFEITA"] = "SATISFECHA", ["BELISCANDO"] = "PICOTEANDO", ["COM FOME"] = "CON HAMBRE", ["FAMINTA"] = "HAMBRIENTA",
    ["CHOCANDO"] = "INCUBANDO",
    ["ANIMADINHA"] = "ANIMADITA", ["TRANQUILA"] = "TRANQUILA", ["ANSIOSA"] = "ANSIOSA", ["APAVORADA"] = "ATERRADA",
    ["QUASE CONTENTE"] = "CASI CONTENTA", ["CONFORMADA"] = "RESIGNADA", ["RANZINZA"] = "GRUÑONA", ["INSUPORTÁVEL"] = "INSOPORTABLE",

    -- milestones
    ["PRIMEIRA MORDIDA"] = "PRIMER MORDISCO", ["COMEU A 1ª PÁGINA"] = "COMIÓ LA 1ª PÁGINA",
    ["CEM PÁGINAS"] = "CIEN PÁGINAS", ["100 PÁGINAS COMIDAS"] = "100 PÁGINAS COMIDAS",
    ["MIL PÁGINAS"] = "MIL PÁGINAS", ["1.000 PÁGINAS COMIDAS"] = "1.000 PÁGINAS COMIDAS",
    ["CINCO MIL"] = "CINCO MIL", ["5.000 PÁGINAS COMIDAS"] = "5.000 PÁGINAS COMIDAS",
    ["DEZ MIL"] = "DIEZ MIL", ["10.000 PÁGINAS COMIDAS"] = "10.000 PÁGINAS COMIDAS",
    ["NASCEU"] = "NACIÓ", ["SAIU DO OVO"] = "SALIÓ DEL HUEVO",
    ["PRIMEIRA MUDA"] = "PRIMERA MUDA", ["VIROU JOVEM"] = "YA ES JOVEN",
    ["ADULTA"] = "ADULTA", ["LEU O BASTANTE PARA DESCONFIAR"] = "LEYÓ LO BASTANTE PARA DESCONFIAR",
    ["ANCIÃ"] = "ANCIANA", ["SABE DEMAIS"] = "SABE DEMASIADO",
    ["PRIMEIRO LIVRO"] = "PRIMER LIBRO", ["TERMINOU 1 LIVRO"] = "TERMINÓ 1 LIBRO",
    ["ESTANTE"] = "ESTANTE", ["TERMINOU 5 LIVROS"] = "TERMINÓ 5 LIBROS",
    ["PRATELEIRA CHEIA"] = "REPISA LLENA", ["TERMINOU 10 LIVROS"] = "TERMINÓ 10 LIBROS",
    ["BIBLIÓFAGA"] = "BIBLIÓFAGA", ["TERMINOU 25 LIVROS"] = "TERMINÓ 25 LIBROS",
    ["BIBLIOTECA"] = "BIBLIOTECA", ["TERMINOU 50 LIVROS"] = "TERMINÓ 50 LIBROS",
    ["MARATONA"] = "MARATÓN", ["50 PÁGINAS NUM DIA"] = "50 PÁGINAS EN UN DÍA",
    ["MADRUGADA"] = "MADRUGADA", ["LEU DEPOIS DAS 2H"] = "LEYÓ PASADAS LAS 2",
    ["OBSESSÃO"] = "OBSESIÓN", ["UM TEMA TOMOU CONTA"] = "UN TEMA SE IMPUSO",
    ["DIVIDIDA"] = "DIVIDIDA", ["DOIS TEMAS OPOSTOS"] = "DOS TEMAS OPUESTOS",
    ["COLECIONADORA"] = "COLECCIONISTA", ["50 SUBLINHADOS"] = "50 SUBRAYADOS",
    -- BookBrood (a engrenagem → BookBrood, 2.0.1)
    ["BookBrood: a Traça no celular"] = "BookBrood: Silverfish para tu celular",
    ["Muita gente pediu a Traça no celular, então estou trabalhando nisso: o BookBrood. Nele você vai poder registrar livros de papel, organizar sua biblioteca e muito mais, e vêm aí novas criaturas. A Traça do KOReader continua existindo e recebendo atualizações."] = "Mucha gente pidió Silverfish en el celular, así que estoy trabajando en ello: BookBrood. Vas a poder registrar libros de papel, organizar tu biblioteca y mucho más, y vienen nuevas criaturas. Silverfish para KOReader sigue existiendo y va a seguir recibiendo actualizaciones.",
    ["Aponte a câmera do celular para o código e entre na lista de espera."] = "Apunta la cámara del celular al código y únete a la lista de espera.",
    ["LINHAGEM"] = "LINAJE", ["UMA GERAÇÃO COMPLETA"] = "UNA GENERACIÓN COMPLETA",

    -- main screen and archive
    ["TRAÇA"] = "POLILLA", ["ARQUIVO"] = "ARCHIVO",
    ["A CRIATURA"] = "LA CRIATURA",
    ["CADERNO"] = "CUADERNO", ["SEUS SUBLINHADOS"] = "TUS SUBRAYADOS",
    ["DIÁRIO"] = "DIARIO", ["MEMÓRIAS DELA"] = "SUS MEMORIAS",
    ["CONQUISTAS"] = "LOGROS", ["MARCOS E LIVROS LIDOS"] = "HITOS Y LIBROS LEÍDOS",
    ["AS TRAÇAS QUE VIERAM ANTES"] = "LAS POLILLAS DE ANTES",
    ["PERCEPÇÃO"] = "PERCEPCIÓN",
    ["Nenhum sublinhado. Ou você não lê, ou não sente nada. Segure o dedo numa frase do livro e destaque."] =
        "Ningún subrayado. O no lees, o no sientes nada. Mantén el dedo sobre una frase del libro y subráyala.",
    ["SUBLINHADO"] = "SUBRAYADO", ["SUBLINHADOS"] = "SUBRAYADOS",
    ["< LIVROS"] = "< LIBROS",
    ["JAN FEV MAR ABR MAI JUN JUL AGO SET OUT NOV DEZ"] = "ENE FEB MAR ABR MAY JUN JUL AGO SEP OCT NOV DIC",
    ["DIVIDIDA ENTRE %s E %s"] = "DIVIDIDA ENTRE %s Y %s",
    ["OBCECADA %s"] = "OBSESIONADA %s",
    ["AINDA SEM OPINIÕES. LEIA MAIS."] = "AÚN SIN OPINIONES. LEE MÁS.",
    ["Meu diário está vazio. Como a sua estante."] = "Mi diario está vacío. Como tu estante.",
    ["BARRIGA"] = "PANZA", ["%s · %d PÁG. HOJE"] = "%s · %d PÁG. HOY", ["HUMOR"] = "ÁNIMO",
    ["%s PÁG. COMIDAS"] = "%s PÁG. COMIDAS", ["%s PÁG. COMIDA"] = "%s PÁG. COMIDA",
    ["%s · %s letras comidas"] = "%s · %s letras comidas",  -- the sleep screen's footer
    ["GER. %d"] = "GEN. %d",
    ["OVO"] = "HUEVO", ["NINFA"] = "NINFA", ["JOVEM"] = "JOVEN", ["ANCIÃ"] = "ANCIANA",
    ["O OVO"] = "EL HUEVO", ["NASCER"] = "NACER", ["PÁG. PARA"] = "PÁG. PARA", ["PÁGS. PARA"] = "PÁGS. PARA",
    ["LIVROS TERMINADOS"] = "LIBROS TERMINADOS", ["PÁGINAS COMIDAS"] = "PÁGINAS COMIDAS", ["DIAS LENDO"] = "DÍAS LEYENDO",
    ["LIVRO"] = "LIBRO", ["LIVROS"] = "LIBROS",
    ["GERAÇÃO %d · VIVA"] = "GENERACIÓN %d · VIVA", ["DESDE "] = "DESDE ", ["%s PÁG. · %s"] = "%s PÁG. · %s",
    ["HERDOU: "] = "HEREDÓ: ", ["GERAÇÃO %d"] = "GENERACIÓN %d", ["%s PÁG. · %d LIVROS"] = "%s PÁG. · %d LIBROS",
    ["Sou a primeira. Ainda. Um dia eu deixo um ovo e vocês me esquecem."] =
        "Soy la primera. Por ahora. Un día dejaré un huevo y ustedes me olvidarán.",
    ["< LINHAGEM"] = "< LINAJE", ["%s PÁGINAS · %d LIVROS"] = "%s PÁGINAS · %d LIBROS",
    [" · última palavra: “"] = " · última palabra: “", ["CITAÇÃO FAVORITA"] = "CITA FAVORITA",
    ["ÚLTIMAS MEMÓRIAS"] = "ÚLTIMAS MEMORIAS", ["Últimas palavras: “"] = "Últimas palabras: “",
    ["LIVROS DA GERAÇÃO %d"] = "LIBROS, GENERACIÓN %d",

    -- dev panel
    ["Ainda não percebi nada. Leia umas páginas com esta versão."] = "Todavía no noté nada. Lee unas páginas con esta versión.",
    ["LIVRO: "] = "LIBRO: ", ["PERSONAGENS (VEZES · FALAS · CAPÍTULOS)"] = "PERSONAJES (VECES · DIÁLOGOS · CAPÍTULOS)",
    ["LUGARES: "] = "LUGARES: ", ["TEMAS: "] = "TEMAS: ",
    ["ÚLTIMOS CAPÍTULOS (PÁG · CLIMA · EVENTOS)"] = "ÚLTIMOS CAPÍTULOS (PÁG · CLIMA · EVENTOS)",
    ["ÚLTIMO COMENTÁRIO DE CAPÍTULO: "] = "ÚLTIMO COMENTARIO DE CAPÍTULO: ", [" (JÁ DITO)"] = " (YA DICHO)",
    ["MORTE"] = "MUERTE", ["CASAMENTO"] = "BODA", ["VIAGEM"] = "VIAJE", ["CARTA"] = "CARTA",
    ["TEMPESTADE"] = "TORMENTA", ["DOENÇA"] = "ENFERMEDAD", ["FESTA"] = "FIESTA", ["BRIGA"] = "PELEA", ["FUGA"] = "FUGA",
    ["CRIME"] = "CRIMEN",

    -- taps and menus
    ["Hm. Tá. Pode continuar."] = "Hm. Bueno. Puedes seguir.",
    ["(escondida na lombada; leia uma página para ela sair)"] = "(escondida en el lomo; lee una página para que salga)",
    ["Já chega de carinho por agora."] = "Ya basta de cariño por ahora.",

    ["Tela de descanso: ligada"] = "Salvapantallas: activado", ["Tela de descanso: desligada"] = "Salvapantallas: desactivado",
    ["Abrir ao iniciar: ligado"] = "Abrir al iniciar: activado", ["Abrir ao iniciar: desligado"] = "Abrir al iniciar: desactivado",
    ["Atalho por gesto: ligado"] = "Atajo por gesto: activado", ["Atalho por gesto: desligado"] = "Atajo por gesto: desactivado",
    ["Modo dev…"] = "Modo dev…", ["TRAÇA · MODO DEV"] = "POLILLA · MODO DEV",
    ["Faminta"] = "Hambrienta", ["Ranzinza"] = "Gruñona", ["Feliz"] = "Feliz",
    ["Noite: ligada"] = "Noche: activada", ["Noite: desligada"] = "Noche: desactivada",
    ["Sair da lombada"] = "Salir del lomo", ["Esconder na lombada"] = "Esconderse en el lomo",
    ["O que ela percebeu"] = "Lo que notó", ["Fim do ciclo (teste)"] = "Fin del ciclo (prueba)",
    ["Ver boas-vindas"] = "Ver bienvenida",
    ["Simulação de endgame"] = "Simulación del final", ["Voltar ao estado real"] = "Volver al estado real",
    ["Nenhuma simulação em koreader/traca/simulacao.lua."] = "Ninguna simulación en koreader/traca/simulacao.lua.",
    ["SIMULAÇÃO"] = "SIMULACIÓN",
    ["A Traça teve um problema e vai ficar quieta até você reiniciar o KOReader. Sua leitura não foi afetada."] =
        "La Polilla tuvo un problema y se quedará quieta hasta que reinicies KOReader. Tu lectura no se vio afectada.",
    ["A Traça tropeçou. Toque para fechar."] = "La Polilla tropezó. Toca para cerrar.",
    -- what traca_carregador.lua finds about the plugin's own files (2.0.2)
    ["A atualização da Traça não terminou: alguns arquivos dela estão faltando ou são de outra versão. Instale a Traça de novo. Sua criatura está segura."] =
        "La actualización de la Polilla no terminó: faltan algunos de sus archivos o son de otra versión. Instala la Polilla de nuevo. Tu criatura está a salvo.",
    ["Encontrei outra pasta da Traça: %s (versão %s). Só esta (versão %s) vai rodar. Pode apagar a outra; sua criatura não fica nela."] =
        "Encontré otra carpeta de la Polilla: %s (versión %s). Solo esta (versión %s) va a funcionar. Puedes borrar la otra; tu criatura no se guarda ahí.",
    ["A Traça foi atualizada com o KOReader aberto. Reinicie o KOReader para terminar."] =
        "La Polilla se actualizó con KOReader abierto. Reinicia KOReader para terminar.",
    ["Falha de teste: ligada"] = "Falla de prueba: activada", ["Falha de teste: desligada"] = "Falla de prueba: desactivada", ["Sair do teste (volta ao normal)"] = "Salir de la prueba (vuelve a lo normal)",
    ["Exportar telas (PNG)"] = "Exportar pantallas (PNG)", ["%d telas salvas em %s"] = "%d pantallas guardadas en %s",
    ["Exportar todas as simulações"] = "Exportar todas las simulaciones",
    ["Exportando as simulações de koreader/traca/simulacoes…"] = "Exportando las simulaciones de koreader/traca/simulacoes…",
    ["%d simulações, %d telas salvas em koreader/traca/demo"] = "%d simulaciones, %d pantallas guardadas en koreader/traca/demo",

    -- welcome
    ["(algo tremeu dentro do ovo…)"] = "(algo tembló dentro del huevo…)",
    ["CHOCAR"] = "INCUBAR", ["CONTINUAR"] = "CONTINUAR", ["PRONTO"] = "LISTO",
    ["(o ovo rachou… ela só sai quando você ler as primeiras páginas)"] =
        "(el huevo se agrietó… solo saldrá cuando leas las primeras páginas)",
    ["(de dentro do ovo:) Onde você vai me achar? Escolha. Eu espero. Mal."] =
        "(desde dentro del huevo:) ¿Dónde me vas a encontrar? Elige. Yo espero. Mal.",
    ["ABRIR AO INICIAR"] = "ABRIR AL INICIAR", ["A TRAÇA APARECE QUANDO O KOREADER ABRE"] = "LA POLILLA APARECE AL ABRIR KOREADER",
    ["ATALHO POR GESTO"] = "ATAJO POR GESTO", ["SEGURE O DEDO NO CANTO SUPERIOR DIREITO"] = "MANTÉN EL DEDO ARRIBA A LA DERECHA",
    ["CARTÃO NA HOME"] = "TARJETA DE INICIO", ["NA TELA INICIAL DO SIMPLE UI"] = "EN EL INICIO DE SIMPLE UI",
    ["SIMPLE UI NÃO INSTALADO"] = "SIMPLE UI NO INSTALADO",
    ["NA PRATELEIRA INICIAL DO BOOKSHELF"] = "EN LA REPISA DE INICIO DE BOOKSHELF",
    ["NO SIMPLE UI E NA PRATELEIRA DO BOOKSHELF"] = "EN SIMPLE UI Y EN LA REPISA DE BOOKSHELF",
    ["PRECISA DO SIMPLE UI OU DO BOOKSHELF 6.1"] = "REQUIERE SIMPLE UI O BOOKSHELF 6.1",

    -- traits
    ["AMARGA"] = "AMARGA", ["OTIMISTA"] = "OPTIMISTA", ["MEDROSA"] = "MIEDOSA", ["CORAJOSA"] = "VALIENTE",
    ["CÍNICA"] = "CÍNICA", ["ROMÂNTICA"] = "ROMÁNTICA", ["POP"] = "POP", ["ERUDITA"] = "ERUDITA",
    ["DIURNA"] = "DIURNA", ["NOTURNA"] = "NOCTURNA", ["JEITO"] = "CARÁCTER", ["esse livro"] = "este libro",
    ["TRAÇOS: "] = "RASGOS: ", ["CITADOS: "] = "CITADOS: ", ["NARRADOR: "] = "NARRADOR: ",
    ["PRIMEIRA PESSOA"] = "PRIMERA PERSONA", ["TERCEIRA PESSOA"] = "TERCERA PERSONA", ["MULHER"] = "MUJER", ["HOMEM"] = "HOMBRE",

    -- diary (written by the memory; %s is a theme with its preposition: "en el mar")
    ["Comecei a roer “%s”. A capa prometia muito. Capas sempre prometem."] =
        "Empecé a roer “%s”. La tapa prometía mucho. Las tapas siempre prometen.",
    ["Antes eu pensava %s. Agora só penso %s. Culpa sua e dos seus livros."] =
        "Antes pensaba %s. Ahora solo pienso %s. Culpa tuya y de tus libros.",
    ["Percebi que penso muito %s. Não pedi por isso."] = "Me di cuenta de que pienso mucho %s. No lo pedí.",
    ["Uma parte de mim pensa %s. A outra leu demais sobre %s."] = "Una parte de mí piensa %s. La otra leyó demasiado sobre %s.",
}

-- Everyday lines (same structure as traca_estado.lua) ------------------------------------
ES.estado = {}

ES.estado.ULTIMAS = {
    "Leí todo lo que pude. El resto te toca a ti, huevo.",
    "Dejo un huevo y una opinión. Los dos van a dar trabajo.",
    "Cierren la tapa despacio. Siempre odié el ruido.",
    "No lloren. Lean. Es lo mismo, pero con más papel.",
    "Fue una vida de pegamento y de frases. Pudo haber sido peor. Pudo haber sido un best seller.",
}

ES.estado.FALAS = {
    ovo = {
        _todas = {
            "…",
            "(el huevo tembló un poquito)",
            "Toc, toc. Lee un poco más y salgo.",
            "(algo ahí adentro refunfuñó)",
            "(un olor a papel viejo sale del huevo)",
            "(el huevo parece estar juzgándote)",
        },
    },
    jovem = {
        feliz = {
            "Me comí una página entera y no pasó nada malo. <medrosa:Todavía. Estoy atenta.|otimista:Y no va a pasar.|Todavía.>",
            "Buen papel. Buen pegamento. Desconfío.",
            "Bueno… eso estuvo rico. ¿Va a salir mal después?",
            "Hoy entendí una metáfora. Sola. Creo.",
            "{exclamacao|} Me comí un párrafo entero sin atragantarme. Estoy creciendo.",
            "¿Este libro es bueno o soy yo que tengo hambre?",
            "Si supiera leer tan rápido como como…",
            "Feliz. No se lo cuentes a nadie. Tengo una reputación.",
            "Hoy leí una palabra de cinco sílabas. Ella también me leyó a mí.",
            "Si tuviera cola, la estaría moviendo. Tengo antenas. Las estoy moviendo.",
            "Este libro me abrazó. <romantica:Lo dejé.|medrosa:O me aplastó. No sé.|O me aplastó. Estuvo bien.>",
            "Creo que me caes bien. No se lo cuentes a las otras polillas.",
            "Me comí una coma sin querer. Ahora todo tiene una pausa.",
        },
        normal = {
            "¿Este libro terminará bien? Los libros nunca terminan bien.",
            "Aquí estoy. <corajosa:Firme y lista.|medrosa:Temblando, pero aquí.|Medio nerviosa, pero aquí.>",
            "Si dejas de leer, yo… está bien. Creo.",
            "Dicen que los libros gruesos tienen más relleno.<dominio: Este tiene relleno de {gosto}.|>",
            "Una polilla mayor me dijo que al final todo es papel.",
            "Intenté fumar una vez. Tosí el lomo entero.",
            "Cuando sea grande, quiero leer el diccionario. Entero.",
            "Lees con tanta prisa. ¿Alguien te está esperando?",
            "A veces creo que los personajes me ven. <medrosa:Por eso me escondo.|romantica:Y sonríen.|>",
            "¿Por qué los libros huelen a {cheiro|lluvia vieja}?",
            "Una polilla mayor dijo que leo demasiado rápido. Ella lee demasiado lento.",
            "<corajosa:Antes le tenía miedo al final de los libros. Ahora corro hacia él.|amarga:Le tengo miedo al final de los libros. Con razón.|Le tengo miedo al final de los libros. Y al principio. Y a la mitad.>",
            "Si muerdo el nombre del autor, ¿lo siente?",
            "<corajosa:Hoy soy valiente. Mañana también.|Hoy decidí ser valiente. Mañana ya veremos.>",
            "¿Existirá un libro sobre polillas? Me lo comería por curiosidad.",
            "A veces leo la misma línea tres veces. Para estar segura de que existe.",
        },
        triste = {
            "Tengo hambre. Y <romantica:mal de amores|miedo>. Más hambre.",
            "¿Te olvidaste de mí? Está bien, todos se olvidan.",
            "¿Una paginita nada más… por favor?",
            "Mastiqué {coisa|el marcapáginas}. Era lo que quedaba.",
            "Me ruge la panza. Parece {comparacao|un capítulo de suspenso}.",
            "Si desaparezco, búscame {lugar|entre las páginas 40 y 41}.",
            "Conté las letras de la tapa. Todas. Dos veces. Es lo que hay.",
            "Hambre de historias. De cualquier historia.",
            "Ahora hasta el índice parece un banquete.",
        },
        dormindo = {
            "Zzz… soñando que se caía el estante… <corajosa:y yo lo sostenía sola…|>",
            "Zzz… no apagues la luz… <medrosa:déjala encendida…|digo, apágala…>",
            "Zzz… un bibliotecario… con insecticida… no…",
            "Zzz… una página más… solo una más… <noturna:la noche es nuestra…|>",
        },
        casulo = {
            "Me escondí en el lomo. Afuera es peligroso. Lee una página y vuelvo.",
            "Estoy aquí adentro. Oscuro, calentito y sin letras. Horrible.",
        },
        repouso = {
            "Zzz… soñando con <romantica:papel de carta|erudita:pergamino|{coisa|papel de arroz}>…",
            "Zzz… el pegamento… tan suave… <dominio:con sabor a {gosto}…|>",
            "Zzz… ¿quién apagó la luz del mundo? <medrosa:Enciéndela…|>",
            "Zzz… soñando con una biblioteca sin fin… <medrosa:y sin salida…|corajosa:y yo explorándola toda…|>",
            "Zzz… la tapa es tan calentita… <romantica:parece un abrazo…|>",
        },
        palavra = "Me comí la palabra “%s”. <otimista:Sabía a domingo.|medrosa:Creo que estaba embrujada.|erudita:La guardo para un soneto.|Creo que me cayó mal.>",
    },
    velha = {
        feliz = {
            "Hm. No era un mal libro, después de todo.",
            "Comí. Satisfecha. No te acostumbres.",
            "{exclamacao|} Una página decente. Raro, hoy en día.",
            "Ese párrafo merecía un cigarrillo después.",
            "Buen libro. Voy a extrañar odiarlo.",
            "Hoy la literatura me perdonó la vida. Mañana veremos.",
            "Satisfecha. <otimista:Así empiezan las comedias.|Así empiezan las tragedias.>",
            "Qué prosa. <otimista:Me hace creer en la humanidad. Sin casi.|Casi me hace creer en la humanidad. Casi.>",
            "Un libro decente. Voy a anotar la fecha, para recordar cuando el mundo valía la pena.",
            "Satisfecha. No es felicidad, es digestión.",
            "Este autor sabía lo que hacía. Odio cuando pasa eso.",
            "Buen capítulo. <romantica:Me emocioné y no lo voy a disimular.|Con permiso, mientras finjo que no me emocioné.>",
        },
        normal = {
            "Ya leí demasiado para <otimista:perder la esperanza|tener esperanza>.",
            "Todo libro termina. Como todo.",
            "Cuanto más leo, menos entiendo el mundo.",
            "Lee. O no. El final es el mismo.",
            "Encendí un cigarrillo. Metafórico. Papel y fuego no combinan.",
            "Toda biblioteca es un cementerio con buena iluminación.",
            "Los clásicos son libros que todos citan y nadie se come.",
            "El prólogo es donde el autor pide perdón por adelantado.",
            "Fui joven y optimista. <otimista:Lo sigo siendo.|Duró un capítulo.>",
            "Notas al pie: donde la verdad se va a esconder.",
            "Ya nadie lee. Por eso yo como.<dominio: Hoy el menú fue {gosto}.|>",
            "La vida es una novela mal editada.",
            "El best seller de hoy es el papel de envolver de mañana.",
            "Leí tantos finales felices que <romantica:todavía lloro en todos|perdí la fe en los finales>.",
            "Todo narrador miente. Los honestos mienten mejor.",
            "Cultura es lo que queda cuando olvidas lo que leíste. Yo me acuerdo de todo. Qué mala suerte.",
            "La juventud lee para encontrarse. La vejez lee para esconderse.",
            "Ya me comí a Shakespeare. <erudita:En el original. Lo recomiendo.|popular:Prefiero las telenovelas.|Indigesto. Lo recomiendo.>",
            "Los poetas mueren jóvenes. Las polillas, no. Injusticia.",
            "No odio a la gente. Solo a la que dobla la esquina de las páginas.",
            "Mi opinión sobre el mundo cabe en una nota al pie. Pequeña e ignorada.",
        },
        triste = {
            "Hambre. Como siempre. Como todos.<dominio: Extraño el sabor a {gosto}.|>",
            "Nadie se acuerda ni de las polillas.",
            "¿Sabes qué es peor que un libro malo? Ningún libro.",
            "Me estoy consumiendo entre dos tapas. Qué poético. Qué inútil.",
            "Déjame aquí con mi cigarrillo imaginario y mi hambre real.",
            "Estante vacío, alma vacía. Panza también.",
            "Hambre y lucidez. <otimista:Por lo menos la lucidez.|La peor combinación.>",
            "Nadie lee. Nadie me alimenta. La civilización se acabó.",
            "Tengo tanta hambre que consideraría <erudita:un manual de instrucciones. En alemán|popular:una revista de chismes. Con gusto|un manual de instrucciones>.",
        },
        dormindo = {
            "Zzz… refunfuñando sobre <dominio:{coisa}|el estado de la literatura>…",
            "Zzz… el pegamento de antes era mejor… <otimista:el de hoy también sirve…|>",
            "Zzz… ningún best seller… por favor…",
            "Zzz… soñando con una librería de viejo cerrada solo para mí…",
        },
        casulo = {
            "Escondida en el lomo. Despiértame cuando el mundo mejore. O cuando leas.",
            "No estoy aquí. Estoy entre las páginas, donde es más honesto.",
        },
        repouso = {
            "Zzz… fumando un cigarrillo en sueños… <erudita:y citando a Baudelaire…|>",
            "Zzz… la última página <otimista:a veces sorprende|siempre decepciona>…",
            "Zzz… refunfuñando en <popular:buen español|latín>…",
            "Zzz… corrigiendo el mundo… <otimista:menos errores de los que esperaba…|cuántos errores…>",
        },
        palavra = "“%s”. Me la comí. <erudita:Palabra noble; este siglo no la merece.|popular:Palabra de diccionario. Insípida.|Ya nadie usa esa palabra.>",
    },
}

ES.estado.FALAS_LIVRO = {
    jovem = {
        "“%s” sabe a <medrosa:vela apagada|corajosa:aventura|{gosto|misterio}>. O a moho.",
        "Todavía estoy masticando “%s”. Despacio, para que dure.<dominio: Sabe a {gosto}.|>",
        "¿“%s” terminará bien? Cuéntamelo sin contármelo.",
        "Anoche soñé con “%s”. <corajosa:Yo era la heroína.|romantica:Fue un sueño bonito.|Me dio miedo.>",
    },
    velha = {
        "¿“%s”? Me comí peores. Me comí mejores. Sigo con hambre.<dominio: Este olía a {cheiro}.|>",
        "Todavía digiriendo “%s”. <otimista:Liviano. Como debería ser la vida.|Pesado. Como la vida.>",
        "El autor de “%s” sufría. Se nota en el pegamento.",
        "Después de “%s”, necesito <romantica:un pañuelo|medrosa:una luz encendida|un cigarrillo> y un silencio.",
        "“%s” no cambia el mundo. Pero a mí me cambió un poco. Para peor.",
    },
}
ES.estado.FALAS_PERSONAGEM = {
    jovem = { "%s me <corajosa:desafía. Me gusta|romantica:deja las antenas temblando|asusta un poco>.", "Me gusta %s. <romantica:Me gusta mucho.|cinica:Por ahora.|¿Es peligroso?>", "%s apareció otra vez. Me puse nerviosa." },
    velha = { "%s otra vez. ¿Este libro no tiene a nadie más?", "Ya conozco a la gente como %s. <otimista:Acaba bien, aunque parezca mentira.|Acaba mal.>",
              "%s habla como quien nunca leyó un libro.", "Si me encontrara con %s, <romantica:le pediría un autógrafo|medrosa:huiría|le daría un mordisco>." },
}

ES.estado.FALAS_MUDA_PERTO = {
    jovem = {
        "Faltan unas %d páginas para que cambie de piel. Estoy nerviosa.",
        "Otras %d páginas y crezco. ¿Y si quedo fea?",
        "Conté: %d páginas para mi próxima piel. Conté de nuevo. Todavía %d.",
        "Dentro de %d páginas seré otra. ¿Prometes que me vas a reconocer?",
    },
    velha = {
        "Otras %d páginas y cambio de piel. Otra vez. Qué cansancio.",
        "%d páginas para la próxima muda. Envejecer es solo eso: cambiar de cáscara y quejarse.",
        "Faltan %d páginas. Piel nueva, opiniones viejas.",
        "En %d páginas cambio. El mundo sigue igual. Como siempre.",
    },
}
ES.estado.FALAS_MUDA_IMINENTE = {
    ovo = { "(el huevo se está agrietando…)", "Toc. Toc. TOC. ¡Lee un poquito más!", "(algo ahí adentro está empujando la cáscara)" },
    jovem = {
        "Me pica. Creo que hoy cambio de piel.",
        "Me cruje la espalda. ¿Es ahora? ¡Es ahora!",
        "Solo unas páginas más… siento cómo se suelta la piel vieja.",
        "¡No mires! Estoy a punto de cambiar de piel.",
    },
    velha = {
        "Me pica. Allá vamos otra vez. Otra piel, otro peso.",
        "Siento que la cáscara se agrieta. O es la edad. Lee rápido y lo descubrimos.",
        "Estoy a punto de cambiar. Dudo que eso mejore algo.",
        "Casi cambiando de piel. Déjame un poco de dignidad.",
    },
}

-- Lines with reading data (same keys as traca_contexto.lua) ------------------------------
-- {hora} is "2:13": in the small hours (0 to 4) it can be 1 o'clock, so those lines avoid "son las" / "a las".
ES.contexto = {
    madrugada = {
        jovem = {
            "Ya es tardísimo: {hora}. ¿No deberíamos estar durmiendo? <noturna:Me encanta esta hora.|Yo con miedo a la oscuridad y tú leyendo.>",
            "{hora} y tú aquí. ¿Todo bien? Yo estoy bien. Creo. Tengo sueño.",
            "{hora} y leyendo. Parece prohibido. <medrosa:Me dio miedo.|noturna:Nuestro horario favorito.|Me gustó.>",
            "{hora}: a esta hora las letras se agrandan. O mis ojos se achican.",
            "¡{hora}! Si alguien pregunta, estábamos durmiendo.<dominio: Soñando {lugar}.|>",
        },
        velha = {
            "{hora}. A esta hora solo hay polillas, poetas e insomnes. ¿Tú cuál eres?",
            "{hora}. Nada bueno se ha leído después de medianoche. Salvo todo lo que vale la pena.",
            "Leyendo a deshoras: {hora}. <noturna:La mejor hora, siempre lo dije.|diurna:Estas no son horas para gente decente.|Mañana culparás al libro. Yo te culpo a ti.>",
            "{hora} de la madrugada. Yo con mi cigarrillo imaginario, tú con la luz de la pantalla. Dos vicios.",
            "{hora}. La hora en que toda frase parece verdad. Cuidado con lo que subrayas.",
        },
    },
    recorde = {
        jovem = {
            "¡{n} páginas hoy! ¡Récord! Se lo voy a contar a todas las polillas. No tengo amigas, pero se lo voy a contar.",
            "Nunca comí tanto en un día: {n} páginas. Mi panza está orgullosa y asustada.",
            "Récord de {n} páginas. Creo que crecí un milímetro.",
        },
        velha = {
            "{n} páginas. Récord. No esperes aplausos; espera indigestión.",
            "Nuevo récord: {n} páginas en un día. ¿Estás huyendo de algo?",
            "{n} páginas. Nunca comí tanto. Anota la fecha, que después me voy a quejar de ella.",
        },
    },
    maratona = {
        jovem = {
            "{n} páginas hoy. <corajosa:Aguanto cien más.|Tengo la panza redondita.>",
            "¡Ya van {n} páginas! Ya no camino, ruedo.",
            "{n} páginas… ¿no te cansas? Yo me canso solo de masticar.<dominio: Tengo sabor a {gosto} en la boca.|>",
        },
        velha = {
            "{n} páginas hoy. Mi panza te lo agradece; mi dignidad, no tanto.",
            "{n} páginas. <erudita:Proust lo aprobaría. Quizás.|Eso no es leer, es mudarse de casa.>",
            "Ya van {n} páginas. Parpadea. Toma agua. Después vuelve, claro.",
        },
    },
    sumiu = {
        jovem = {
            "{n} días sin papel. Conté cada hora. <medrosa:Con miedo de que no volvieras.|Fueron muchas.>",
            "Desapareciste {n} días. <medrosa:Pensé que te había pasado algo.|romantica:Se me encogió el corazón.|Pensé que me habías cambiado por otra polilla.>",
            "¡{n} días! Del hambre, casi me como mi propia sombra. <medrosa:Me asustó.|corajosa:Luché con ella.|dominio:Sabía a {gosto}.|>",
        },
        velha = {
            "{n} días sin leer. <otimista:Está bien, empezamos de nuevo.|¿Cayó la civilización y nadie me avisó?>",
            "{n} días. Me quedé aquí, rumiando la solapa del libro<erudita: y una tesis|dominio: y soñando con {coisa}|>.",
            "{n} días sin ti. <romantica:Te extrañé. Listo, lo dije.|No voy a preguntar dónde estabas. No estabas leyendo, eso es lo que importa.>",
        },
    },
    tarde = {
        jovem = {
            "Ya son las {hora}. Solo un capítulo más, ¿no? Yo sé cómo termina esto.",
            "<noturna:{hora}… estoy bien despiertita. Sigue.|{hora}… se me cierran los ojitos, pero sigue.>",
            "Leer a las {hora} es como contar un secreto. Bajito.",
        },
        velha = {
            "{hora}. La hora en que todo lector jura que se duerme después de este capítulo.",
            "Son las {hora}. El libro no se va a escapar. Tú sí, rumbo a la cama.",
            "{hora}. Todavía despierta <noturna:por gusto. La noche es mía|por tu culpa. No es que me importe>.",
        },
    },
    cedo = {
        jovem = {
            "¿Leyendo a las {hora}? ¿Antes del café? <diurna:¡Me encanta la mañana!|noturna:Yo ni he dormido todavía.|Qué valentía.>",
            "{hora} y ya me estás dando de comer. ¡Qué buenos días!",
            "¿Madrugaste para leer? Yo madrugué para comer. Somos un equipo.",
        },
        velha = {
            "{hora}. Leer antes del café. <diurna:El único orden natural de las cosas.|No lo entiendo, pero lo respeto.>",
            "Son las {hora}. Los pájaros cantan, tú lees, yo como. El único orden natural que apruebo.",
            "Lectura a las {hora}. El día ni empezó y ya es mejor que ayer.",
        },
    },
    sessao = {
        jovem = {
            "¡{n} páginas sin parar! ¿Puedo respirar?",
            "Leíste {n} páginas de un tirón. ¿Todo bien allá afuera?",
            "{n} páginas seguidas. Este libro te atrapó. A mí también.",
        },
        velha = {
            "{n} páginas seguidas. O el libro es bueno, o tu vida empeoró.",
            "{n} páginas sin pausa. Parpadea. Los ojos no se cambian como los lomos.",
            "Una sesión de {n} páginas. Los monjes copistas lo aprobarían.",
        },
    },
    sequencia = {
        jovem = {
            "¡{n} días seguidos leyendo! Me estás malacostumbrando.",
            "Día {n} seguido con comida. Creo que me tienes cariño.<dominio: Hoy hubo {gosto}.|>",
            "{n} días sin fallar. <romantica:Esto ya es noviazgo.|otimista:Van a ser cien.|No pares ahora, ¿sí?>",
        },
        velha = {
            "{n} días seguidos. Constancia: la virtud más aburrida y más rara.",
            "{n} días leyendo sin falta. <otimista:Creo en ti.|cinica:A ver cuánto dura.|Casi empiezo a creer en ti.>",
            "Día {n} seguido. No te voy a felicitar. Listo, te felicité.",
        },
    },
    bom_dia = {
        jovem = {
            "{n} páginas hoy. Me estoy poniendo rellenita.",
            "{exclamacao|} ¡Ya van {n} páginas hoy! Unas cuantas más y me convierto en otra polilla.",
            "{n} páginas hoy. <amarga:Por lo menos eso.|Está siendo un buen día, ¿no?>",
        },
        velha = {
            "{n} páginas hoy. Respetable. No espectacular, pero respetable.<dominio: Con sabor a {gosto}.|>",
            "{n} páginas hoy. Ya se le puede llamar lectura.",
            "{n} páginas. Un día decente. <otimista:Últimamente hay más.|Raros, los días decentes.>",
        },
    },
    nada_hoje = {
        jovem = {
            "Ninguna página hoy… está bien, espero. Espero mucho.",
            "Hoy todavía no comí nada. Ni una coma.",
            "El día se acaba y el libro sigue cerrado. Me quedé mirando la tapa.",
        },
        velha = {
            "Ninguna página hoy. El día todavía no terminó. Pero lo está intentando.",
            "Hoy: cero páginas. Anotado en mi diario de decepciones.",
            "El libro pasó el día cerrado. Yo también, por dentro.",
        },
    },
    reta_final = {
        jovem = {
            "{pct} de “{livro}”. ¡Se está acabando! ¡No quiero que se acabe!",
            "Recta final de “{livro}”. <corajosa:Voy hasta el final sin parpadear.|medrosa:Voy a comer con los ojos cerrados.|Voy a comer despacio para que dure.>",
            "Falta poco para terminar “{livro}”. ¿Y después qué voy a comer?",
        },
        velha = {
            "{pct} de “{livro}”. La recta final. <otimista:Aquí es donde brillan los buenos autores.|Aquí es donde los autores lo arruinan todo.>",
            "Casi al final de “{livro}”. No me lo cuentes. Me voy a comer el final de todas formas.",
            "Últimas páginas de “{livro}”. Prepárate para el vacío poslibro. Yo ya vivo ahí.",
        },
    },
    metade = {
        jovem = {
            "¡Mitad de “{livro}”! Se está poniendo bueno. O malo. Todavía no sé.",
            "Ya me comí la mitad de “{livro}”. La otra mitad me está mirando.",
        },
        velha = {
            "Mitad de “{livro}”. De aquí en adelante, cuesta abajo.",
            "A mitad de “{livro}”. El punto en que los autores suelen perderse.",
        },
    },
    comeco = {
        jovem = {
            "Empezando “{livro}”… huele a {cheiro|papel nuevo}. O a problemas.",
            "Primeras páginas de “{livro}”. <corajosa:Ya estoy emocionada.|Ya estoy nerviosa.>",
        },
        velha = {
            "Comienzo de “{livro}”. Toda tapa promete. A ver qué cumple.",
            "Primeros mordiscos de “{livro}”. <otimista:Promete.|Todavía no lo odio. Todavía.>",
        },
    },
    fim_de_semana = {
        jovem = {
            "¡Fin de semana leyendo! El mejor tipo de fin de semana.",
            "El fin de semana es día de papel. Yupi.",
        },
        velha = {
            "Fin de semana y tú leyendo. ¿Nada de fiestas? Perfecto. Las fiestas están sobrevaloradas.",
            "Fin de semana. El mundo sale, tú lees. Buena elección.",
        },
    },
}

return ES
