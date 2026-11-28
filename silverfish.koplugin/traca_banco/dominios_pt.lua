--[[--
Vocabulário de cada tema (português): as palavras que ela pega do assunto que digeriu (traca_voz.lua,
PLANO-VOZ.md, Etapa 2). Cada tema tem os mesmos seis tipos, para caber nos mesmos lugares das frases:
  gosto       depois de "gosto de":   "sal"
  cheiro      depois de "cheiro de":  "maresia"
  comparacao  depois de "como":       "uma onda quebrando"
  exclamacao  frase solta:            "Terra à vista!"
  lugar       com a preposição:       "no convés"
  coisa       com o artigo:           "uma âncora"
_causa: o mau humor com motivo real do livro ({evento} já vem com "aquela"/"aquele").
Nunca falar do leitor com adjetivo de gênero.
]]

local D = {}

D.morte = {
    gosto = { "vela apagada", "terra molhada", "flor murcha", "cinza", "chá frio de velório" },
    cheiro = { "crisântemo", "vela queimada", "terra revirada", "naftalina", "flor de enterro" },
    comparacao = { "um sino de enterro", "uma vela no fim", "um retrato com fita preta", "uma carta que ninguém vai ler", "um relógio parado" },
    exclamacao = { "Que Deus o tenha!", "Descanse em paz!", "Ai, o luto!", "Cruz-credo!" },
    lugar = { "num cemitério", "atrás de um caixão", "numa capela vazia", "num velório", "debaixo de uma lápide" },
    coisa = { "uma coroa de flores", "um véu preto", "um caixão de papel", "uma lápide sem nome", "um relógio parado" },
}
D.amor = {
    gosto = { "bombom", "carta perfumada", "morango", "beijo roubado", "mel" },
    cheiro = { "rosa", "perfume de carta", "lavanda", "flor de laranjeira", "pó de arroz" },
    comparacao = { "um bilhete dobrado", "um suspiro de varanda", "um coração desenhado na margem", "uma valsa", "um par de luvas esquecido" },
    exclamacao = { "Ai, o amor!", "Que romance!", "Suspiro!", "Coração, aguenta!" },
    lugar = { "numa varanda ao luar", "num baile", "debaixo de uma janela", "num jardim de rosas", "num banco de praça" },
    coisa = { "uma carta de amor", "um anel", "uma rosa seca", "um lenço bordado", "um retrato num medalhão" },
}
D.guerra = {
    gosto = { "pólvora", "ferrugem", "ração de soldado", "fumaça", "lama de trincheira" },
    cheiro = { "pólvora", "fumaça", "couro de bota", "lama", "metal quente" },
    comparacao = { "um tambor de marcha", "uma bala perdida", "um mapa rasgado", "um canhão", "uma trincheira molhada" },
    exclamacao = { "Às armas!", "Fogo!", "Retirada!", "Sentido!" },
    lugar = { "numa trincheira", "no campo de batalha", "atrás de uma barricada", "num quartel", "na linha de frente" },
    coisa = { "uma medalha", "um capacete amassado", "uma baioneta", "uma bandeira rasgada", "um mapa de batalha" },
}
D.mar = {
    gosto = { "sal", "maresia", "água de coco", "peixe seco", "alga" },
    cheiro = { "maresia", "sal", "corda molhada", "alga", "madeira de navio" },
    comparacao = { "uma onda quebrando", "um navio em tempestade", "uma âncora", "uma maré baixa", "um farol aceso" },
    exclamacao = { "Terra à vista!", "Homem ao mar!", "Maré cheia!", "Pelas barbas de Netuno!" },
    lugar = { "no convés", "numa ilha deserta", "no porão de um navio", "num farol", "no fundo do mar" },
    coisa = { "uma âncora", "uma garrafa com bilhete", "uma bússola", "uma concha", "um mapa do tesouro" },
}
D.fe = {
    gosto = { "hóstia", "água benta", "pão de mosteiro", "incenso", "vinho de missa" },
    cheiro = { "incenso", "vela de igreja", "madeira de confessionário", "cera", "mirra" },
    comparacao = { "um sino de igreja", "uma oração baixinha", "um vitral", "uma procissão", "um terço gasto" },
    exclamacao = { "Valha-me Deus!", "Aleluia!", "Amém!", "Santo Deus!" },
    lugar = { "numa igreja vazia", "num mosteiro", "num confessionário", "num altar", "numa capela de estrada" },
    coisa = { "um terço", "uma vela de promessa", "um santinho", "uma bíblia gasta", "um crucifixo" },
}
D.dinheiro = {
    gosto = { "moeda", "nota velha", "ouro", "cofre", "juros" },
    cheiro = { "nota nova", "cofre fechado", "couro de carteira", "tinta de banco", "metal" },
    comparacao = { "um cofre trancado", "uma dívida", "uma moeda falsa", "um extrato bancário", "uma herança disputada" },
    exclamacao = { "Que fortuna!", "Ouro!", "Falência!", "Tostão furado!" },
    lugar = { "num banco", "atrás de um balcão", "num cofre", "numa casa de penhores", "num cartório" },
    coisa = { "uma moeda de ouro", "um testamento", "uma nota promissória", "um cofre", "um livro-caixa" },
}
D.loucura = {
    gosto = { "remédio amargo", "chá de camomila", "giz", "espelho", "papel de parede" },
    cheiro = { "éter", "sótão fechado", "papel de parede velho", "remédio", "vela de madrugada" },
    comparacao = { "um riso no corredor", "um espelho rachado", "um relógio de trás pra frente", "uma escada sem fim", "uma voz no sótão" },
    exclamacao = { "Endoideci!", "Que delírio!", "Ha!", "Socorro, as paredes falam!" },
    lugar = { "num sótão trancado", "num corredor sem fim", "num hospício", "atrás do papel de parede", "dentro de um espelho" },
    coisa = { "um espelho rachado", "uma camisa de força", "um diário rabiscado", "uma chave sem porta", "um papel de parede amarelo" },
}
D.tempo = {
    gosto = { "poeira", "ferrugem", "pão amanhecido", "chá frio", "bolo de ontem" },
    cheiro = { "poeira", "relógio antigo", "álbum de fotos", "sótão", "papel amarelado" },
    comparacao = { "um relógio de areia", "uma ampulheta", "um calendário arrancado", "um ponteiro atrasado", "um retrato desbotado" },
    exclamacao = { "Tic-tac!", "Já é tarde!", "Ah, os anos!", "Que horas são?" },
    lugar = { "numa torre de relógio", "num sótão empoeirado", "num álbum de fotos", "numa estação antiga", "no século passado" },
    coisa = { "um relógio de bolso", "uma ampulheta", "um calendário velho", "um retrato desbotado", "uma vela gasta" },
}
D.cidade = {
    gosto = { "fuligem", "café de esquina", "asfalto", "pastel de feira", "fumaça de bonde" },
    cheiro = { "fuligem", "chuva no asfalto", "café de padaria", "jornal molhado", "fumaça de fábrica" },
    comparacao = { "um bonde lotado", "uma esquina movimentada", "um poste aceso", "uma praça cheia", "um cortiço barulhento" },
    exclamacao = { "Que barulho!", "Olha o bonde!", "Extra! Extra!", "Que multidão!" },
    lugar = { "numa esquina", "num cortiço", "numa praça cheia", "num bonde", "numa rua de paralelepípedo" },
    coisa = { "um jornal amassado", "um bilhete de bonde", "um guarda-chuva", "um poste", "um chapéu esquecido" },
}
D.natureza = {
    gosto = { "folha", "orvalho", "capim", "fruta do pé", "terra" },
    cheiro = { "mato", "chuva na terra", "flor do campo", "eucalipto", "feno" },
    comparacao = { "um galho ao vento", "um rio correndo", "uma árvore velha", "um campo em flor", "uma cerca de pau" },
    exclamacao = { "Que verde!", "Olha o rio!", "Ah, o campo!", "Cheiro de chuva!" },
    lugar = { "no meio do mato", "à beira de um rio", "debaixo de uma árvore", "num campo de trigo", "numa clareira" },
    coisa = { "uma folha seca", "um galho", "uma pedra de rio", "um ninho", "uma flor prensada" },
}
D.comida = {
    gosto = { "bolo de fubá", "pão quente", "geleia", "manteiga", "café com leite" },
    cheiro = { "pão saindo do forno", "café", "canela", "sopa", "bolo" },
    comparacao = { "um banquete", "um pudim tremendo", "uma panela no fogo", "um bolo crescendo", "uma mesa de domingo" },
    exclamacao = { "Que fome!", "Delícia!", "Ao jantar!", "Que banquete!" },
    lugar = { "numa cozinha", "numa mesa de jantar", "numa confeitaria", "numa despensa", "num piquenique" },
    coisa = { "uma colher de pau", "um pudim", "uma cesta de pão", "uma xícara lascada", "um livro de receitas" },
}
D.familia = {
    gosto = { "almoço de domingo", "bolo de vó", "chá da tarde", "pão caseiro", "doce de compota" },
    cheiro = { "casa de vó", "roupa no varal", "almoço de domingo", "armário antigo", "sabonete antigo" },
    comparacao = { "uma mesa de jantar cheia", "um retrato de família", "uma briga na ceia", "uma casa com muitos quartos", "uma herança dividida" },
    exclamacao = { "Ai, a família!", "Que parentes!", "Mãe!", "Todo mundo pra mesa!" },
    lugar = { "na sala de jantar", "na casa da avó", "num quarto de criança", "numa ceia de Natal", "num casarão" },
    coisa = { "um álbum de família", "um testamento", "uma toalha bordada", "um retrato oval", "uma colcha de retalhos" },
}
D.infancia = {
    gosto = { "bala de goma", "algodão-doce", "leite com chocolate", "pirulito", "mingau" },
    cheiro = { "giz de cera", "massinha", "talco", "lápis de cor", "bala" },
    comparacao = { "um pião girando", "uma pipa no céu", "um balanço", "uma cantiga de roda", "um dente de leite" },
    exclamacao = { "Oba!", "Pique!", "Era uma vez!", "Tá com você!" },
    lugar = { "num balanço", "numa casa na árvore", "num quintal", "numa sala de aula", "debaixo da cama" },
    coisa = { "um pião", "uma boneca", "um caderno de caligrafia", "uma bolinha de gude", "um ursinho" },
}
D.politica = {
    gosto = { "discurso velho", "tinta de jornal", "promessa vazia", "café de gabinete", "papel carimbado" },
    cheiro = { "charuto", "tinta de jornal", "gabinete fechado", "papel carimbado", "cera de palácio" },
    comparacao = { "um discurso sem fim", "uma eleição apertada", "um decreto", "uma conspiração no corredor", "um carimbo" },
    exclamacao = { "Ordem!", "Viva a república!", "Abaixo o rei!", "Golpe!" },
    lugar = { "num parlamento", "num palácio", "num comício", "num gabinete fechado", "numa assembleia" },
    coisa = { "um decreto", "uma cédula de voto", "um carimbo", "um discurso amassado", "uma faixa presidencial" },
}
D.ciencia = {
    gosto = { "giz de quadro", "éter", "metal de laboratório", "tinta de fórmula", "pó de lente" },
    cheiro = { "laboratório", "éter", "álcool", "ozônio", "fio queimado" },
    comparacao = { "uma experiência que deu errado", "um tubo de ensaio", "um microscópio", "uma fórmula comprida", "uma faísca elétrica" },
    exclamacao = { "Eureca!", "Hipótese!", "Que descoberta!", "Pela ciência!" },
    lugar = { "num laboratório", "num observatório", "atrás de um microscópio", "numa aula de física", "dentro de uma máquina estranha" },
    coisa = { "um tubo de ensaio", "uma lente", "um caderno de fórmulas", "uma engrenagem", "um telescópio" },
}
D.solidao = {
    gosto = { "chá frio", "pão sozinho", "silêncio", "café de uma xícara só", "sopa rala" },
    cheiro = { "quarto fechado", "chuva na janela", "casa vazia", "lençol guardado", "poeira" },
    comparacao = { "uma cadeira vazia", "um farol sem navio", "uma carta sem resposta", "uma ilha", "um eco" },
    exclamacao = { "Tem alguém aí?", "Ninguém!", "Ah, o silêncio.", "Olá?" },
    lugar = { "num quarto vazio", "numa ilha", "num farol", "numa casa sem ninguém", "numa estação deserta" },
    coisa = { "uma cadeira vazia", "uma xícara só", "uma carta sem resposta", "um guarda-chuva sozinho", "uma vela acesa" },
}
D.arte = {
    gosto = { "tinta a óleo", "verniz", "carvão de desenho", "aquarela", "gesso" },
    cheiro = { "tinta a óleo", "terebintina", "verniz", "ateliê", "partitura velha" },
    comparacao = { "um quadro torto", "uma sinfonia", "uma escultura inacabada", "um soneto", "um palco vazio" },
    exclamacao = { "Bravo!", "Bis!", "Que obra!", "Musa, me ajuda!" },
    lugar = { "num ateliê", "num teatro", "num museu", "num palco", "numa galeria" },
    coisa = { "um pincel", "uma partitura", "um busto de gesso", "uma moldura vazia", "um violino" },
}
D.animais = {
    gosto = { "capim", "osso", "ração", "pena", "pelo" },
    cheiro = { "estábulo", "cachorro molhado", "feno", "ninho", "toca" },
    comparacao = { "um cavalo a galope", "uma coruja", "um gato no telhado", "uma baleia", "um cão fiel" },
    exclamacao = { "Au!", "Miau!", "Que bicho!", "Eia, cavalinho!" },
    lugar = { "num estábulo", "numa toca", "num ninho", "no lombo de um cavalo", "num celeiro" },
    coisa = { "uma ferradura", "uma pena", "uma coleira", "um ninho", "um osso" },
}
D.noite = {
    gosto = { "orvalho", "leite morno", "lua", "vela", "chá de madrugada" },
    cheiro = { "sereno", "vela acesa", "dama-da-noite", "lençol", "orvalho" },
    comparacao = { "uma lua cheia", "uma coruja acordada", "uma vela no fim", "um céu sem estrelas", "um corredor escuro" },
    exclamacao = { "Boa noite!", "Psiu, é madrugada!", "Que lua!", "Shh!" },
    lugar = { "debaixo da lua", "numa rua escura", "num telhado à meia-noite", "num quarto sem luz", "numa torre" },
    coisa = { "uma lamparina", "uma vela", "um castiçal", "um gorro de dormir", "uma lanterna" },
}
D.viagem = {
    gosto = { "poeira de estrada", "café de estação", "pão de viagem", "sal de porto", "fumaça de trem" },
    cheiro = { "mala velha", "fumaça de trem", "estrada de terra", "couro de sela", "carvão de locomotiva" },
    comparacao = { "uma carruagem sacolejando", "um trem apitando", "um mapa dobrado", "uma mala cheia", "uma estrada sem fim" },
    exclamacao = { "Partiu!", "Embarcar!", "Próxima estação!", "Pé na estrada!" },
    lugar = { "numa carruagem", "num trem noturno", "numa estalagem", "numa estação", "numa estrada de terra" },
    coisa = { "uma mala", "um bilhete de trem", "um mapa", "uma bússola", "um passaporte" },
}
D.vinganca = {
    gosto = { "veneno", "ferro", "prato frio", "sangue", "cinza" },
    cheiro = { "pólvora", "ferro", "veneno", "sangue", "fumaça" },
    comparacao = { "uma promessa de sangue", "uma lâmina guardada", "um prato frio", "uma dívida antiga", "um duelo ao amanhecer" },
    exclamacao = { "Vingança!", "Ele vai pagar!", "Olho por olho!", "Nunca esquecerei!" },
    lugar = { "num duelo ao amanhecer", "numa masmorra", "atrás de uma cortina", "numa encruzilhada", "num castelo em ruínas" },
    coisa = { "um punhal", "um frasco de veneno", "uma luva jogada no chão", "uma carta anônima", "uma lista de nomes" },
}
D.liberdade = {
    gosto = { "vento", "ar puro", "pão dividido", "fruta roubada", "chuva" },
    cheiro = { "vento", "campo aberto", "mar aberto", "chuva", "estrada" },
    comparacao = { "um pássaro fora da gaiola", "uma porta aberta", "um grito", "uma corrente partida", "um cavalo solto" },
    exclamacao = { "Liberdade!", "Abram as portas!", "Fora as correntes!", "Voa!" },
    lugar = { "em campo aberto", "fora da gaiola", "no alto de um morro", "numa estrada sem placa", "em mar aberto" },
    coisa = { "uma chave", "uma corrente partida", "uma gaiola aberta", "uma bandeira", "uma pipa" },
}
D.saber = {
    gosto = { "pergaminho", "tinta de pena", "poeira de biblioteca", "giz", "chá de estudo" },
    cheiro = { "biblioteca", "pergaminho", "lombada de couro", "tinta de pena", "vela de estudo" },
    comparacao = { "uma enciclopédia", "uma aula comprida", "uma nota de rodapé", "um dicionário aberto", "uma biblioteca inteira" },
    exclamacao = { "Sapere aude!", "Elementar!", "Que erudição!", "Quod erat demonstrandum!" },
    lugar = { "numa biblioteca", "numa universidade", "num gabinete de estudo", "num mosteiro de copistas", "numa academia" },
    coisa = { "um pergaminho", "uma lupa", "um tinteiro", "um dicionário", "um globo terrestre" },
}
D.medo = {
    gosto = { "suor frio", "vela apagada", "ferrugem", "pó de cripta", "teia de aranha" },
    cheiro = { "porão", "mofo", "vela apagada", "cripta", "terra úmida" },
    comparacao = { "um rangido de porta", "uma sombra no corredor", "um uivo", "um passo no escuro", "um sussurro atrás da cortina" },
    exclamacao = { "Socorro!", "Quem está aí?", "Cruzes!", "Ai, um fantasma!" },
    lugar = { "num porão escuro", "numa cripta", "num castelo assombrado", "num corredor sem luz", "debaixo da escada" },
    coisa = { "uma teia de aranha", "uma chave enferrujada", "um castiçal apagado", "um retrato que segue com os olhos", "um caixão entreaberto" },
}

-- Causa inventada depois: o mau humor ganha um motivo real (o acontecimento de um capítulo recente).
D._causa = {
    eventos = {
        morte = "aquela morte", casamento = "aquele casamento", viagem = "aquela viagem", carta = "aquela carta",
        tempestade = "aquela tempestade", doenca = "aquela febre", festa = "aquela festa", briga = "aquela briga",
        fuga = "aquela fuga", crime = "aquele crime",
    },
    jovem = {
        "Acordei tristinha. Deve ser {evento} de “{livro}”.",
        "Tô murcha hoje. Acho que foi {evento} de “{livro}”.",
        "Não sei por que tô assim. Ou sei: {evento} de “{livro}”.",
        "Não sai da minha cabeça: {evento} de “{livro}”.",
    },
    velha = {
        "Mau humor. Deve ser {evento} de “{livro}”. Nunca me recuperei.",
        "Acordei azeda. Ainda é {evento} de “{livro}”, garanto.",
        "Se estou insuportável, foi {evento} de “{livro}”.",
        "Não me pergunte nada hoje. É {evento} de “{livro}” ainda.",
    },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.navios = {
    gosto = { "alcatrão", "biscoito de bordo", "água de barril", "sal grosso", "corda molhada" },
    cheiro = { "alcatrão", "lona molhada", "madeira de convés", "porão úmido", "maresia" },
    comparacao = { "um mastro rangendo", "uma vela enfunada", "um navio adernando", "um sino de bordo", "uma âncora caindo" },
    exclamacao = { "Içar velas!", "Todos ao convés!", "Barlavento!", "Âncora ao mar!" },
    lugar = { "no tombadilho", "no cesto da gávea", "no porão de carga", "no castelo de proa", "na cabine do capitão" },
    coisa = { "um nó de marinheiro", "um diário de bordo", "uma luneta", "um sino de navio", "uma rosa dos ventos" },
}
D.piratas = {
    gosto = { "rum", "pólvora", "carne-seca", "limão de bordo", "moeda mordida" },
    cheiro = { "pólvora", "rum derramado", "baú velho", "mapa mofado", "fumaça de canhão" },
    comparacao = { "um baú enterrado", "um papagaio xingando", "uma perna de pau no convés", "uma bandeira de caveira", "um X num mapa" },
    exclamacao = { "À abordagem!", "Iô-hô-hô!", "Ouro à vista!", "Caveira e ossos!" },
    lugar = { "numa ilha do tesouro", "debaixo de um coqueiro", "num navio pirata", "numa caverna de contrabandistas", "no fundo de um baú" },
    coisa = { "um mapa do tesouro", "um tapa-olho", "um dobrão", "uma bússola quebrada", "uma garrafa de rum" },
}
D.fronteira = {
    gosto = { "feijão de panela de ferro", "café de fogueira", "poeira de estrada", "carne de sol", "água de cantil" },
    cheiro = { "couro de sela", "fogueira", "poeira", "cavalo suado", "pólvora" },
    comparacao = { "uma boiada passando", "uma diligência atrasada", "uma porta de saloon balançando", "um laço no ar", "um coiote uivando" },
    exclamacao = { "Iá!", "Mãos ao alto!", "Segura o gado!", "Arreda, forasteiro!" },
    lugar = { "num saloon", "numa pradaria", "no curral", "numa diligência", "ao pé de uma fogueira" },
    coisa = { "uma estrela de xerife", "uma sela gasta", "um chapéu de abas largas", "uma espora", "um cartaz de procurado" },
}
D.trens = {
    gosto = { "carvão", "café de vagão-restaurante", "fuligem", "sanduíche de estação", "ferrugem" },
    cheiro = { "fumaça de locomotiva", "carvão", "graxa de trilho", "banco de couro", "fuligem" },
    comparacao = { "um apito na curva", "um trem atrasado", "um vagão sacolejando", "uma plataforma vazia", "uma locomotiva bufando" },
    exclamacao = { "Todos a bordo!", "Próxima estação!", "Piuí!", "Passagens, por favor!" },
    lugar = { "num vagão-leito", "numa plataforma", "num túnel", "na cabine do maquinista", "numa estação de interior" },
    coisa = { "uma passagem perfurada", "um relógio de estação", "uma mala de couro", "um apito", "um horário amassado" },
}
D.detetives = {
    gosto = { "tinta de carimbo", "chá frio de plantão", "pó de impressão digital", "café de delegacia", "papel de dossiê" },
    cheiro = { "neblina de rua", "pó de giz", "casaco molhado", "papel de arquivo", "cera de chão de delegacia" },
    comparacao = { "uma pegada na lama", "uma lupa sobre a mesa", "um álibi furado", "uma porta trancada por dentro", "um suspeito suando" },
    exclamacao = { "Caso encerrado!", "Achei uma pista!", "Ninguém sai desta sala!", "O culpado está entre nós!" },
    lugar = { "numa delegacia", "na cena do crime", "atrás de uma cortina", "num beco com neblina", "numa sala de interrogatório" },
    coisa = { "uma lupa", "um bloco de anotações", "uma impressão digital", "uma chave sem dono", "um retrato falado" },
}
D.coroas = {
    gosto = { "vinho de taça de prata", "pão de banquete", "cera de selo", "javali assado", "ferro de armadura" },
    cheiro = { "pedra fria", "tocha acesa", "tapeçaria velha", "estrebaria real", "incenso de capela" },
    comparacao = { "uma ponte levadiça baixando", "uma trombeta no torreão", "um estandarte ao vento", "um torneio ao meio-dia", "uma armadura vazia no corredor" },
    exclamacao = { "Abram os portões!", "Viva a coroa!", "Às armas!", "Que comece o torneio!" },
    lugar = { "numa torre", "no salão do trono", "numa masmorra", "nas ameias", "atrás de uma tapeçaria" },
    coisa = { "um brasão", "um selo de cera", "uma coroa", "um cálice", "uma chave de castelo" },
}
D.caes = {
    gosto = { "biscoito de cachorro", "osso", "lambida", "pelo", "bolinha babada" },
    cheiro = { "cachorro molhado", "coleira de couro", "osso enterrado", "pelo no sofá", "terra de quintal" },
    comparacao = { "um rabo abanando", "um latido no portão", "um focinho na janela", "um cachorro esperando na porta", "uma orelha em pé" },
    exclamacao = { "Senta!", "Pega!", "Quem é o bom cachorro?", "Au-au!" },
    lugar = { "numa casinha de cachorro", "no quintal", "debaixo da mesa", "no tapete da porta", "num canil" },
    coisa = { "uma coleira", "um osso de borracha", "uma tigela de água", "uma guia", "uma bolinha mordida" },
}
D.medicos = {
    gosto = { "xarope", "comprimido amargo", "éter", "álcool de curativo", "chá de convalescença" },
    cheiro = { "éter", "iodo", "lençol fervido", "sabão de hospital", "álcool" },
    comparacao = { "um estetoscópio gelado", "uma receita ilegível", "uma ala de enfermaria", "um termômetro subindo", "um plantão de madrugada" },
    exclamacao = { "Respire fundo!", "Diga trinta e três!", "Repouso absoluto!", "Chamem o médico!" },
    lugar = { "numa enfermaria", "num consultório", "numa sala de cirurgia", "numa maca", "numa sala de espera" },
    coisa = { "um estetoscópio", "uma maleta de médico", "uma seringa", "um termômetro", "uma receita" },
}
D.fantasmas = {
    gosto = { "cera de vela", "poeira de sótão", "ar frio", "teia de aranha", "chá esquecido" },
    cheiro = { "vela apagada", "sótão fechado", "flor de cemitério", "naftalina", "mofo de casarão" },
    comparacao = { "uma corrente arrastando", "um lençol flutuando", "uma porta que range sozinha", "um sussurro no corredor", "um retrato que segue com os olhos" },
    exclamacao = { "Uuuh!", "Quem está aí?", "Três batidas!", "Que arrepio!" },
    lugar = { "num casarão abandonado", "no sótão", "num corredor escuro", "atrás de um espelho", "numa escada que range" },
    coisa = { "um castiçal", "um lençol velho", "uma corrente enferrujada", "um retrato antigo", "uma caixinha de música" },
}
D.espaco = {
    gosto = { "comida de tubo", "poeira de meteoro", "ar reciclado", "pó de lua", "metal frio" },
    cheiro = { "ozônio", "fio queimado", "ar de cápsula", "combustível de foguete", "poeira de estrela" },
    comparacao = { "uma estrela cadente", "um foguete subindo", "uma nave em órbita", "um planeta sem nome", "um sinal vindo de longe" },
    exclamacao = { "Ignição!", "Gravidade zero!", "Bip-bip!", "Terra chamando!" },
    lugar = { "numa estação espacial", "em Marte", "no cinturão de asteroides", "numa cápsula", "no lado escuro da lua" },
    coisa = { "um capacete de astronauta", "um disco voador", "uma bandeira na lua", "um rádio de ondas curtas", "um mapa estelar" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.clero = {
    gosto = { "pão de convento", "chá de freira", "papel de missal", "doce de convento", "sopa de mosteiro" },
    cheiro = { "cera de sacristia", "batina guardada", "banco de igreja", "livro de sermões", "pedra de claustro" },
    comparacao = { "um sermão de domingo", "um sino chamando para a missa", "um púlpito vazio", "uma fila de confissão", "um coro de freiras" },
    exclamacao = { "Amém!", "Que sermão!", "Silêncio na igreja!", "Toca o sino!" },
    lugar = { "num púlpito", "num claustro", "numa sacristia", "no coro da igreja", "numa cela de convento" },
    coisa = { "um missal", "um rosário", "uma batina", "um sino de capela", "um livro de sermões" },
}
D.revolucoes = {
    gosto = { "pólvora de barricada", "pão racionado", "tinta de panfleto", "fumaça de rua", "vinho de taverna" },
    cheiro = { "pólvora", "papel de panfleto", "pedra de barricada", "fumaça", "taverna cheia" },
    comparacao = { "uma barricada na esquina", "um panfleto passando de mão em mão", "uma multidão cantando", "um sino tocando a rebate", "uma bandeira rasgada" },
    exclamacao = { "Às barricadas!", "Abaixo o tirano!", "Liberdade!", "O povo na rua!" },
    lugar = { "numa barricada", "numa taverna de conspiradores", "numa praça cheia", "numa gráfica clandestina", "num porão de reunião" },
    coisa = { "um panfleto", "uma bandeira rasgada", "uma barricada de cadeiras", "um cartaz colado", "um manifesto" },
}
D.escolas = {
    gosto = { "giz", "merenda", "lápis mordido", "borracha", "tinta de caneta-tinteiro" },
    cheiro = { "giz", "caderno novo", "lancheira", "cera de assoalho de sala", "papel almaço" },
    comparacao = { "um sinal de recreio", "uma prova surpresa", "um ditado na lousa", "uma chamada", "um bilhete passado na carteira" },
    exclamacao = { "Presente!", "Silêncio na sala!", "Prova surpresa!", "Recreio!" },
    lugar = { "numa sala de aula", "no recreio", "na última carteira", "numa biblioteca de colégio", "num dormitório de internato" },
    coisa = { "um caderno", "uma cartilha", "um estojo", "uma régua", "um boletim" },
}
D.jardins = {
    gosto = { "pétala", "mel", "orvalho", "hortelã", "fruta do pé" },
    cheiro = { "terra regada", "rosa", "jasmim", "grama cortada", "adubo" },
    comparacao = { "uma roseira podada", "um caracol no canteiro", "um regador esquecido", "uma abelha zumbindo", "uma sebe bem aparada" },
    exclamacao = { "Que florada!", "Cuidado com o canteiro!", "Choveu nas rosas!", "Olha o caracol!" },
    lugar = { "num canteiro", "numa estufa", "debaixo de uma roseira", "num banco de jardim", "num pomar" },
    coisa = { "um regador", "uma tesoura de poda", "um vaso de barro", "uma semente", "um chapéu de jardineiro" },
}
D.cavalos = {
    gosto = { "aveia", "torrão de açúcar", "feno", "maçã", "capim" },
    cheiro = { "estrebaria", "feno", "couro de arreio", "cavalo suado", "palha" },
    comparacao = { "um galope na estrada", "um relincho no escuro", "uma ferradura batendo na pedra", "uma crina ao vento", "um potro desajeitado" },
    exclamacao = { "Eia!", "Upa!", "Ôa!", "A galope!" },
    lugar = { "numa estrebaria", "na garupa", "num haras", "numa baia", "numa pista de corrida" },
    coisa = { "uma ferradura", "uma rédea", "um estribo", "uma escova de crina", "um torrão de açúcar" },
}
D.gatos = {
    gosto = { "leite derramado", "peixe roubado", "pelo", "ração", "nata" },
    cheiro = { "pelo de gato", "caixa de areia", "novelo", "almofada quente", "peixe" },
    comparacao = { "um rabo balançando devagar", "um bigode tremendo", "um ronronar perto demais", "uma pata atrás do livro", "um olho brilhando no escuro" },
    exclamacao = { "Psiu, o gato!", "Miau!", "Fica quieto, bigode!", "Socorro, garras!" },
    lugar = { "no colo de alguém", "em cima da estante", "numa almofada", "na janela ao sol", "atrás do sofá" },
    coisa = { "um novelo", "um pires de leite", "um sininho de coleira", "um arranhador", "um rato de pano" },
}
D.ilhas = {
    gosto = { "água de coco", "peixe assado na brasa", "caranguejo", "fruta-pão", "água de chuva" },
    cheiro = { "areia quente", "fogueira de praia", "coqueiro", "alga", "madeira de jangada" },
    comparacao = { "uma garrafa chegando à praia", "uma fogueira de náufrago", "uma tartaruga subindo a praia", "um coqueiro torto", "um navio no horizonte" },
    exclamacao = { "Terra à vista!", "Socorro!", "Uma vela no horizonte!", "Estamos sozinhos!" },
    lugar = { "numa ilha deserta", "numa cabana de náufrago", "num recife", "numa lagoa azul", "no alto de um coqueiro" },
    coisa = { "uma jangada", "uma garrafa com bilhete", "um diário de náufrago", "uma rede de pesca", "uma luneta quebrada" },
}
D.expedicoes = {
    gosto = { "neve derretida", "biscoito duro", "chá de cantil", "carne de lata", "areia" },
    cheiro = { "lona de barraca", "gelo", "querosene de lampião", "camelo", "vento seco" },
    comparacao = { "um trenó na neve", "uma caravana no horizonte", "uma bandeira fincada no cume", "uma tempestade de areia", "um mapa com espaços em branco" },
    exclamacao = { "Avante!", "Chegamos ao cume!", "Água à vista!", "Ninguém passou daqui!" },
    lugar = { "numa barraca no gelo", "num oásis", "no topo de uma geleira", "numa caravana", "num acampamento base" },
    coisa = { "uma bússola", "um trenó", "um diário de expedição", "uma bandeira", "um mapa inacabado" },
}
D.robos = {
    gosto = { "óleo de máquina", "ferrugem", "pilha", "metal", "faísca" },
    cheiro = { "óleo", "circuito queimado", "ozônio", "engrenagem quente", "fio" },
    comparacao = { "um robô apertando um parafuso", "uma engrenagem rangendo", "uma luz piscando no peito", "uma voz de lata", "um autômato de corda" },
    exclamacao = { "Bip-bop!", "Erro! Erro!", "Ligar!", "Obedeço!" },
    lugar = { "numa fábrica de robôs", "numa oficina", "num laboratório", "numa linha de montagem", "dentro de uma caixa de peças" },
    coisa = { "uma engrenagem", "um parafuso solto", "uma chave de corda", "um painel de botões", "uma placa de circuito" },
}
D.prisoes = {
    gosto = { "pão duro", "sopa rala", "água de caneca de lata", "ferrugem de grade", "mofo" },
    cheiro = { "pedra úmida", "palha velha", "ferrugem", "vela de cela", "mofo" },
    comparacao = { "uma chave girando na fechadura", "riscos na parede contando os dias", "um carcereiro fazendo a ronda", "uma grade rangendo", "um túnel cavado com colher" },
    exclamacao = { "Silêncio na cela!", "Fuga!", "Soltem o preso!", "Hora da ronda!" },
    lugar = { "numa cela", "numa masmorra", "atrás das grades", "num pátio de presídio", "num túnel de fuga" },
    coisa = { "um molho de chaves", "uma algema", "uma corrente", "uma caneca de lata", "uma colher entortada" },
}
D.monstros = {
    gosto = { "fumaça de dragão", "enxofre", "osso roído", "lodo", "escama" },
    cheiro = { "enxofre", "covil", "lodo de pântano", "fumaça", "bafo de fera" },
    comparacao = { "uma sombra grande demais", "um rugido na caverna", "uma garra arranhando a porta", "um olho enorme no escuro", "um passo que faz o chão tremer" },
    exclamacao = { "Corre!", "Que bicho é esse?!", "Acordou!", "Grrr!" },
    lugar = { "num covil", "debaixo da cama", "numa caverna", "no fundo do lago", "atrás do armário" },
    coisa = { "uma escama", "um dente enorme", "um ovo de dragão", "uma garra", "uma pegada gigante" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.livros = {
    gosto = { "papel de rascunho", "tinta de tinteiro", "cola de encadernação", "papel de prova", "lombada nova" },
    cheiro = { "tinta fresca", "papel guardado", "tipografia", "livraria velha", "cola de encadernação" },
    comparacao = { "um manuscrito com a letra do autor", "uma prova cheia de correções", "um capítulo riscado inteiro", "uma dedicatória apagada", "um prefácio mais longo que o livro" },
    exclamacao = { "Que manuscrito!", "Mais um capítulo!", "Fim!", "Errata!" },
    lugar = { "numa tipografia", "numa livraria de usados", "na mesa de um escritor", "numa gaveta de rascunhos", "numa editora" },
    coisa = { "um manuscrito", "uma pena de escrever", "um tinteiro", "um maço de provas", "uma primeira edição" },
}
D.musica = {
    gosto = { "resina de violino", "bala de garganta", "papel de partitura", "chá com mel", "madeira de piano" },
    cheiro = { "resina", "teclado de piano", "veludo de teatro", "partitura velha", "cera de assoalho de salão" },
    comparacao = { "uma nota desafinada", "um piano fora do tom", "uma valsa no salão", "uma corda que arrebenta", "um aplauso no fim" },
    exclamacao = { "Bravo!", "Bis!", "Lá maior!", "Silêncio, vai começar!" },
    lugar = { "num camarote", "atrás da cortina", "num fosso de orquestra", "na banqueta do piano", "num coreto" },
    coisa = { "uma partitura", "um diapasão", "uma batuta", "uma caixinha de música", "um violino sem corda" },
}
D.sonhos = {
    gosto = { "nuvem", "algodão-doce", "leite morno", "travesseiro", "neblina" },
    cheiro = { "lençol limpo", "lavanda de gaveta", "chuva de madrugada", "travesseiro de pena", "noite fresca" },
    comparacao = { "uma escada que não termina", "uma porta que vira outra porta", "um sonho que volta toda noite", "uma queda sem chão", "um relógio derretendo" },
    exclamacao = { "Acorda!", "Foi só um sonho!", "Que pesadelo!", "Mais cinco minutos!" },
    lugar = { "debaixo da coberta", "numa nuvem", "num corredor sem fim", "entre o sono e a vigília", "no fundo do travesseiro" },
    coisa = { "um travesseiro", "uma lamparina", "um caderno de sonhos", "um apanhador de sonhos", "uma pena solta" },
}
D.velhice = {
    gosto = { "chá de erva-doce", "bolacha de lata", "canja", "biscoito de polvilho", "bala de hortelã" },
    cheiro = { "naftalina", "alfazema", "xale guardado", "gaveta de cômoda", "pomada de reumatismo" },
    comparacao = { "uma cadeira de balanço rangendo", "um álbum de retratos", "uma história contada pela quinta vez", "um par de óculos na ponta do nariz", "um relógio de pêndulo" },
    exclamacao = { "No meu tempo…", "Ai, as costas!", "Fala mais alto!", "Que saudade!" },
    lugar = { "numa cadeira de balanço", "na varanda", "num asilo", "junto à lareira", "numa sala de visitas fechada" },
    coisa = { "uma bengala", "uns óculos", "um álbum de retratos", "um xale de tricô", "uma dentadura no copo" },
}
D.duplos = {
    gosto = { "pó de arroz", "tinta de bigode falso", "água de espelho", "cera de máscara", "papel de carta falsificada" },
    cheiro = { "pó de arroz", "peruca guardada", "tinta de disfarce", "camarim", "perfume emprestado" },
    comparacao = { "um espelho que pisca primeiro", "dois retratos iguais", "uma assinatura falsificada", "um gêmeo que ninguém conhecia", "um disfarce perfeito demais" },
    exclamacao = { "Quem é o verdadeiro?", "Sou eu! Ou não.", "Tira a máscara!", "Que semelhança!" },
    lugar = { "atrás de um espelho", "num camarim", "num baile de máscaras", "numa sala com dois retratos", "do outro lado do vidro" },
    coisa = { "uma máscara", "um bigode postiço", "uma peruca", "um espelho rachado", "um retrato duplo" },
}
D.viagem_tempo = {
    gosto = { "poeira de amanhã", "ferrugem de engrenagem", "ar do ano que vem", "metal de relógio", "eletricidade" },
    cheiro = { "óleo de relógio", "ozônio", "papel de calendário", "poeira de século", "metal quente" },
    comparacao = { "um relógio andando para trás", "um calendário sem ano", "uma carta que chegou antes de ser escrita", "um ponteiro tremendo", "um anacronismo na página" },
    exclamacao = { "Que ano é hoje?", "Cheguei cedo demais!", "Volta!", "O futuro não é assim!" },
    lugar = { "dentro de uma máquina do tempo", "num século errado", "no ano três mil", "numa torre de relógio", "entre ontem e amanhã" },
    coisa = { "um relógio de bolso", "um calendário arrancado", "uma alavanca", "um cronômetro", "um jornal de amanhã" },
}
D.sobrenatural = {
    gosto = { "incenso de sessão", "vela preta", "chá de folha", "cera derretida", "ar parado" },
    cheiro = { "incenso", "vela queimada", "baralho velho", "veludo de cortina", "sal grosso na porta" },
    comparacao = { "uma mesa que se mexe sozinha", "uma bola de cristal embaçada", "um pêndulo girando", "uma carta tirada ao contrário", "um arrepio que avisa antes" },
    exclamacao = { "Tem alguém aqui!", "Os espíritos responderam!", "Não olhe para trás!", "Eu senti!" },
    lugar = { "numa sessão à meia-luz", "numa tenda de vidente", "em volta de uma mesa redonda", "num gabinete de ocultista", "no meio de um círculo de sal" },
    coisa = { "uma bola de cristal", "um baralho de cartas", "um pêndulo", "uma vela preta", "um amuleto" },
}
D.classes = {
    gosto = { "pão dormido", "caviar", "sopa de caridade", "champanhe", "casca de batata" },
    cheiro = { "sopa de cortiço", "perfume caro", "fumaça de chaminé", "couro de carruagem", "roupa de segunda mão" },
    comparacao = { "um mendigo na porta do banquete", "um lustre de cristal", "um bolso furado", "uma moeda dividida em três", "uma mansão vista da sarjeta" },
    exclamacao = { "Uma esmola!", "Que luxo!", "Não sobrou nada!", "Mordomo!" },
    lugar = { "num cortiço", "numa mansão", "na fila da sopa", "numa carruagem", "na escada de serviço" },
    coisa = { "um chapéu estendido", "um lustre", "uma moeda furada", "um cartão de visita dourado", "um sapato remendado" },
}
D.heranca = {
    gosto = { "mingau de orfanato", "lacre de testamento", "pão repartido", "papel de cartório", "bala guardada" },
    cheiro = { "papel de cartório", "dormitório de orfanato", "mala velha", "tinta de assinatura", "retrato guardado" },
    comparacao = { "um testamento lido em voz alta", "uma cesta deixada na porta", "um retrato de pais que ninguém conheceu", "uma carta lacrada até a maioridade", "um nome escrito a lápis na mala" },
    exclamacao = { "Quem herda?", "Abram o testamento!", "Eu não tenho ninguém!", "Um parente rico!" },
    lugar = { "num orfanato", "num cartório", "na porta de uma igreja", "num sótão de parentes", "numa sala de leitura de testamento" },
    coisa = { "um testamento", "um medalhão com retrato", "uma mala com nome", "uma carta lacrada", "uma chave herdada" },
}
D.matrimonio = {
    gosto = { "bolo de casamento amanhecido", "chá frio de café da manhã", "bombom de aniversário esquecido", "vinho de bodas", "torrada queimada" },
    cheiro = { "flor de laranjeira murcha", "perfume que não é da casa", "lençol trocado", "véu guardado", "jantar esfriando" },
    comparacao = { "um anel tirado do dedo", "uma cama com duas metades", "um silêncio no jantar", "uma carta escondida no bolso do casaco", "um retrato de casamento torto" },
    exclamacao = { "Sim!", "De quem é essa carta?", "Até que a morte…", "Bodas de prata!" },
    lugar = { "num altar", "numa sala de jantar silenciosa", "num quarto de hóspedes", "num cartório", "numa lua de mel" },
    coisa = { "uma aliança", "um véu", "um álbum de casamento", "uma carta escondida", "um bolo de três andares" },
}
D.ruinas = {
    gosto = { "poeira de tumba", "areia do deserto", "pedra antiga", "papiro", "resina de múmia" },
    cheiro = { "tumba fechada", "papiro", "pedra quente", "ar de pirâmide", "museu sem janelas" },
    comparacao = { "uma inscrição que ninguém sabe ler", "uma múmia de pé no museu", "uma coluna caída", "uma cidade debaixo da areia", "uma porta selada há três mil anos" },
    exclamacao = { "Uma inscrição!", "Não toque no sarcófago!", "Encontramos!", "Que maldição!" },
    lugar = { "numa pirâmide", "numa tumba", "num templo em ruínas", "numa escavação", "num museu fechado à noite" },
    coisa = { "um papiro", "um escaravelho", "um sarcófago", "uma pá de arqueólogo", "uma estatueta quebrada" },
}
D.exilio = {
    gosto = { "pão de outro país", "café de navio", "comida de casa lembrada", "água de porto", "sal de lágrima" },
    cheiro = { "mala de papelão", "porão de navio de imigrante", "carimbo de passaporte", "roupa de outro clima", "terra de longe" },
    comparacao = { "uma mala amarrada com corda", "uma carta que demora dois meses", "um nome escrito errado na alfândega", "uma janela para o mar errado", "uma canção da terra que ninguém aqui conhece" },
    exclamacao = { "Nunca mais!", "Saudade!", "Documentos, por favor!", "Um dia eu volto!" },
    lugar = { "num porto", "na terceira classe", "numa pensão de imigrantes", "numa alfândega", "do outro lado do oceano" },
    coisa = { "um passaporte", "uma mala de papelão", "uma carta de casa", "uma fotografia amassada", "um punhado de terra num lenço" },
}

return D
