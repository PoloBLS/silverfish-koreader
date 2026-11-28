--[[--
Vocabulário de cada tema do Gato-das-Cinzas (português), desde 07/11/2026: a fase 5 da paridade com a traça.
O mesmo formato de traca_banco/dominios_pt.lua (lá estão os
seis tipos e como entram nas frases): gosto (o gosto da página que ele carrega no dente), cheiro, comparacao,
exclamacao, lugar, coisa. Nos temas de política, nenhuma palavra de política (VOICE-CAT.md, seção 4).
_causa: o mau humor com motivo real do livro, por fase (filhote, adulto, velho); {evento} já vem com
"aquela"/"aquele", então nunca depois de preposição.
]]

local D = {}

D.morte = {
    gosto = { "cinza fria", "vela apagada", "terra molhada", "chá de velório", "papel queimado" },
    cheiro = { "vela queimada", "crisântemo", "terra revirada", "fumaça velha", "flor de enterro" },
    comparacao = { "um sino ao longe", "uma vela no fim", "uma carta que ninguém vai abrir", "um relógio parado", "um nome riscado" },
    exclamacao = { "Que descanse em paz!", "Acende uma vela!", "Silêncio, por respeito!", "Guarda o nome!" },
    lugar = { "num cemitério", "atrás de uma lápide", "numa capela vazia", "num velório", "numa cripta" },
    coisa = { "uma coroa de flores", "um véu preto", "uma lápide sem nome", "um retrato com fita preta", "uma vela apagada" },
}
D.amor = {
    gosto = { "carta perfumada", "mel", "bombom", "morango", "chá com açúcar" },
    cheiro = { "rosa", "perfume de carta", "lavanda", "flor de laranjeira", "papel de seda" },
    comparacao = { "um bilhete dobrado", "uma promessa cumprida", "um coração desenhado na margem", "uma valsa", "uma carta escondida no lenço" },
    exclamacao = { "Ai, o amor!", "Que romântico!", "Guarda essa carta!", "Promessa é promessa!" },
    lugar = { "num baile", "debaixo de uma janela", "num jardim de rosas", "numa varanda", "num banco de praça" },
    coisa = { "uma carta de amor", "um anel", "uma rosa seca", "um lenço bordado", "um retrato num medalhão" },
}
D.guerra = {
    gosto = { "pólvora", "ferrugem", "fumaça", "lama", "pão duro" },
    cheiro = { "pólvora", "fumaça", "couro de bota", "lama", "metal quente" },
    comparacao = { "um tambor marchando", "um mapa rasgado", "um canhão ao longe", "uma trincheira molhada", "uma bandeira caída" },
    exclamacao = { "Abaixa!", "Todo mundo pro porão!", "Silêncio na trincheira!", "Fogo!" },
    lugar = { "numa trincheira", "no campo de batalha", "atrás de uma barricada", "num quartel", "na linha de frente" },
    coisa = { "uma medalha", "um capacete amassado", "uma bandeira rasgada", "um mapa de batalha", "uma carta do front" },
}
D.mar = {
    gosto = { "sal", "maresia", "peixe seco", "alga", "água de coco" },
    cheiro = { "maresia", "corda molhada", "alcatrão", "peixe", "madeira de navio" },
    comparacao = { "uma onda quebrando", "um farol piscando", "um navio sem rumo", "uma garrafa com bilhete", "uma âncora no fundo" },
    exclamacao = { "Terra à vista!", "Segura o mastro!", "Baixa a vela!", "Vento a favor!" },
    lugar = { "no convés", "no porão do navio", "num farol", "num cais", "no fundo do mar" },
    coisa = { "uma âncora", "um mapa de tesouro", "uma garrafa com bilhete", "uma bússola", "uma rede de pesca" },
}
D.fe = {
    gosto = { "hóstia", "vinho de missa", "pão abençoado", "água benta", "cera de vela" },
    cheiro = { "incenso", "cera de vela", "pedra fria de igreja", "pergaminho", "flor de altar" },
    comparacao = { "um sino de igreja", "uma oração baixinha", "um vitral aceso", "um rosário entre os dedos", "uma vela num altar" },
    exclamacao = { "Valha-me!", "Amém!", "Que os livros nos guardem!", "Graças!" },
    lugar = { "numa capela", "num mosteiro", "atrás do altar", "numa biblioteca de convento", "num claustro" },
    coisa = { "um rosário", "um livro de salmos", "um vitral", "uma vela de promessa", "um pergaminho antigo" },
}
D.dinheiro = {
    gosto = { "moeda velha", "papel-moeda", "ouro", "cobre", "tinta de recibo" },
    cheiro = { "moeda velha", "cofre fechado", "couro de carteira", "tinta de banco", "papel novo" },
    comparacao = { "um cofre trancado", "uma moeda rolando", "um recibo amassado", "uma herança disputada", "um livro de contas" },
    exclamacao = { "Que fortuna!", "Segue o dinheiro!", "Tudo por umas moedas!", "Quem paga essa conta?" },
    lugar = { "num banco", "atrás de um cofre", "num escritório de contas", "numa casa de penhores", "num leilão" },
    coisa = { "uma moeda de ouro", "um cofre", "um testamento", "um livro de contas", "um recibo" },
}
D.loucura = {
    gosto = { "remédio amargo", "chá de camomila", "giz", "tinta fresca", "nada" },
    cheiro = { "éter", "quarto fechado", "papel de parede velho", "remédio", "vela de madrugada" },
    comparacao = { "um relógio andando pra trás", "uma porta que abre sozinha", "um espelho rachado", "um eco no corredor", "uma escada que não acaba" },
    exclamacao = { "Que delírio!", "Confere a porta de novo!", "Calma, calma!", "Ninguém tá ouvindo isso?" },
    lugar = { "num sótão trancado", "num corredor sem fim", "num quarto de papel de parede amarelo", "num labirinto", "atrás do espelho" },
    coisa = { "um espelho rachado", "uma carta sem sentido", "uma chave que não abre nada", "um relógio sem ponteiros", "um caderno rabiscado" },
}
D.tempo = {
    gosto = { "poeira", "chá frio", "papel amarelado", "pão de ontem", "tinta desbotada" },
    cheiro = { "papel amarelado", "poeira", "relógio de corda", "baú antigo", "sótão" },
    comparacao = { "um relógio de pêndulo", "uma ampulheta virando", "uma foto desbotada", "uma folha caindo", "um calendário rasgado" },
    exclamacao = { "Como o tempo passa!", "Já é tarde!", "Mais um ano!", "Lembra disso?" },
    lugar = { "num sótão", "dentro de um relógio", "num baú antigo", "numa estação vazia", "numa casa abandonada" },
    coisa = { "uma ampulheta", "um relógio de bolso", "um calendário velho", "uma foto antiga", "uma carta datada" },
}
D.cidade = {
    gosto = { "fuligem", "café de esquina", "pão de padaria", "chuva de calçada", "fumaça de bonde" },
    cheiro = { "fuligem", "café", "chuva no asfalto", "sebo de livros", "pão quente" },
    comparacao = { "um bonde passando", "uma janela acesa", "uma esquina sem nome", "um beco escuro", "uma multidão apressada" },
    exclamacao = { "Olha o bonde!", "Que barulheira!", "Cuidado na esquina!", "Pega o atalho!" },
    lugar = { "num beco", "numa esquina", "num sebo", "debaixo de uma ponte", "num telhado" },
    coisa = { "um bilhete de bonde", "um lampião", "uma chave de pensão", "um mapa da cidade", "um jornal de ontem" },
}
D.natureza = {
    gosto = { "folha", "orvalho", "terra", "musgo", "chuva" },
    cheiro = { "terra molhada", "pinho", "musgo", "chuva", "grama cortada" },
    comparacao = { "um rio correndo", "uma árvore velha", "um vento no mato", "uma folha caindo", "uma tempestade chegando" },
    exclamacao = { "Que céu!", "Olha a chuva!", "Escuta o vento!", "Cuidado com a raiz!" },
    lugar = { "no meio do mato", "debaixo de uma árvore", "na beira de um rio", "numa clareira", "numa toca" },
    coisa = { "uma folha seca", "uma pedra lisa", "um galho", "um ninho vazio", "uma pena" },
}
D.comida = {
    gosto = { "pão quente", "sopa", "queijo", "bolo de vó", "chá com mel" },
    cheiro = { "pão quente", "sopa de panela", "canela", "café passado", "bolo saindo do forno" },
    comparacao = { "uma panela no fogo", "uma mesa posta", "uma fatia de bolo", "um banquete", "uma xícara fumegando" },
    exclamacao = { "Que banquete!", "Tá servido!", "Passa o pão!", "Cheiro de comida!" },
    lugar = { "numa cozinha", "numa despensa", "numa padaria", "debaixo da mesa", "numa estalagem" },
    coisa = { "uma colher de pau", "um pão", "uma panela", "um pote de mel", "uma toalha xadrez" },
}
D.familia = {
    gosto = { "almoço de domingo", "bolo de aniversário", "sopa de vó", "chá da tarde", "doce de casa" },
    cheiro = { "casa de vó", "baú de família", "álbum antigo", "lençol limpo", "almoço de domingo" },
    comparacao = { "um álbum de fotos", "uma árvore genealógica", "um testamento lido em voz alta", "uma mesa cheia", "um segredo de família" },
    exclamacao = { "Ai, a família!", "Todo mundo pra mesa!", "Isso fica entre nós!", "Que herança!" },
    lugar = { "numa casa de família", "na sala de jantar", "num casarão", "no quarto dos fundos", "num retrato de parede" },
    coisa = { "um álbum de fotos", "um anel de família", "um testamento", "um retrato antigo", "uma árvore genealógica" },
}
D.infancia = {
    gosto = { "bala", "leite morno", "bolacha", "pirulito", "maçã" },
    cheiro = { "giz de cera", "lápis apontado", "bala", "talco", "caderno novo" },
    comparacao = { "um pião girando", "um balão escapando", "uma pipa no céu", "um esconde-esconde", "um desenho de giz" },
    exclamacao = { "Achei!", "Pega!", "Mais uma vez!", "Não vale!" },
    lugar = { "num quintal", "numa casa na árvore", "debaixo da cama", "num esconderijo de criança", "numa sala de aula" },
    coisa = { "um pião", "uma bolinha de gude", "um caderno de desenho", "um ursinho", "uma pipa" },
}
D.politica = {
    gosto = { "cera de lacre", "tinta de pergaminho", "vinho de banquete", "poeira de trono", "papel timbrado" },
    cheiro = { "cera de lacre", "salão fechado", "tapete antigo", "pergaminho", "vela de palácio" },
    comparacao = { "uma coroa torta", "um trono vazio", "um selo partido", "um discurso comprido", "uma escadaria de palácio" },
    exclamacao = { "Viva a coroa!", "Silêncio no salão!", "Que discurso!", "Abram alas!" },
    lugar = { "num palácio", "num salão de trono", "numa torre", "numa praça cheia", "num corredor de palácio" },
    coisa = { "uma coroa", "um selo de cera", "um cetro", "um pergaminho lacrado", "um estandarte" },
}
D.ciencia = {
    gosto = { "álcool", "giz", "ferro", "pó de laboratório", "tinta de caneta" },
    cheiro = { "álcool", "fumaça de experimento", "ozônio", "papel queimado", "metal" },
    comparacao = { "um tubo de ensaio fervendo", "uma engrenagem girando", "uma estrela num telescópio", "uma fórmula no quadro", "uma faísca" },
    exclamacao = { "Eureca!", "Funcionou!", "Cuidado com a faísca!", "Anota isso!" },
    lugar = { "num laboratório", "num observatório", "numa oficina", "atrás de uma máquina", "numa sala de aula" },
    coisa = { "um tubo de ensaio", "uma lupa", "uma engrenagem", "um telescópio", "um caderno de fórmulas" },
}
D.solidao = {
    gosto = { "chá frio", "pão de uma pessoa só", "silêncio", "café requentado", "nada" },
    cheiro = { "quarto vazio", "chá frio", "poeira", "janela fechada", "casa sem gente" },
    comparacao = { "um farol sem navio", "uma cadeira vazia", "uma carta sem resposta", "um eco", "uma vela sozinha" },
    exclamacao = { "Tem alguém aí?", "Que silêncio!", "Fica um pouco!", "Ninguém?" },
    lugar = { "num quarto vazio", "numa casa sem gente", "numa ilha", "num farol", "num banco de estação" },
    coisa = { "uma cadeira vazia", "uma carta sem resposta", "uma xícara só", "uma chave sem porta", "um retrato virado" },
}
D.arte = {
    gosto = { "tinta a óleo", "carvão", "verniz", "aquarela", "papel de desenho" },
    cheiro = { "tinta fresca", "aguarrás", "carvão", "papel de desenho", "verniz" },
    comparacao = { "um quadro inacabado", "um verso decorado", "uma partitura", "uma estátua", "um poema na margem" },
    exclamacao = { "Que obra!", "Bravo!", "Guarda esse verso!", "Que beleza!" },
    lugar = { "num ateliê", "num museu", "num teatro", "numa sala de concerto", "atrás de uma tela" },
    coisa = { "um pincel", "uma partitura", "um poema", "uma tela em branco", "um caderno de esboços" },
}
D.animais = {
    gosto = { "leite", "peixe", "capim", "ração", "queijo" },
    cheiro = { "pelo molhado", "estrebaria", "toca", "feno", "peixe" },
    comparacao = { "um lobo na neve", "um cavalo galopando", "um corvo na janela", "um gato no telhado", "uma coruja de vigia" },
    exclamacao = { "Miau!", "Olha o bicho!", "Psst, bicho!", "Que bicho esperto!" },
    lugar = { "numa toca", "num estábulo", "num ninho", "num telhado", "num celeiro" },
    coisa = { "uma pena", "uma coleira", "uma pegada", "um ninho", "um sino de gato" },
}
D.noite = {
    gosto = { "orvalho", "chá de madrugada", "escuro", "leite morno", "café frio" },
    cheiro = { "vela", "orvalho", "jasmim de noite", "lampião", "madrugada" },
    comparacao = { "uma lua cheia", "um lampião aceso", "uma coruja de vigia", "uma janela acesa no escuro", "um sino à meia-noite" },
    exclamacao = { "Psst!", "Apaga a luz!", "Meia-noite!", "Quem tá aí?" },
    lugar = { "debaixo da lua", "num telhado de noite", "numa rua escura", "num porão", "perto de um lampião" },
    coisa = { "um lampião", "uma vela", "uma lanterna", "uma coruja de pedra", "um relógio batendo meia-noite" },
}
D.viagem = {
    gosto = { "poeira de estrada", "pão de viagem", "café de estação", "fruta de beira de estrada", "água de cantil" },
    cheiro = { "poeira de estrada", "fumaça de trem", "mala de couro", "estação", "mapa velho" },
    comparacao = { "um trem partindo", "uma estrada sem fim", "um mapa dobrado", "uma mala fechada", "um apito ao longe" },
    exclamacao = { "Partindo!", "Todo mundo a bordo!", "Segue o mapa!", "Olha a estação!" },
    lugar = { "num trem", "numa estação", "numa estalagem", "na beira da estrada", "numa carruagem" },
    coisa = { "uma mala", "um mapa", "uma passagem de trem", "uma bússola", "um cantil" },
}
D.vinganca = {
    gosto = { "veneno", "ferro", "fel", "vinho amargo", "cinza" },
    cheiro = { "veneno", "pólvora", "fumaça", "lâmina", "carta queimada" },
    comparacao = { "uma brasa escondida", "uma lâmina guardada", "uma conta antiga", "uma carta queimada", "uma promessa ruim" },
    exclamacao = { "Isso não fica assim!", "Eu não esqueço!", "Cuidado!", "Agora sim!" },
    lugar = { "num duelo", "atrás de uma cortina", "num corredor escuro", "num baile de máscaras", "numa cela" },
    coisa = { "uma luva atirada", "uma adaga", "um frasco de veneno", "uma máscara", "uma carta anônima" },
}
D.liberdade = {
    gosto = { "ar livre", "vento", "pão repartido", "água de fonte", "chuva" },
    cheiro = { "vento", "campo aberto", "mar aberto", "porta aberta", "manhã" },
    comparacao = { "uma gaiola aberta", "um pássaro voando", "uma porta destrancada", "uma corrente partida", "uma janela escancarada" },
    exclamacao = { "Corre!", "Abre a porta!", "Agora!", "Livre!" },
    lugar = { "a céu aberto", "num campo aberto", "fora da gaiola", "no alto de um morro", "do lado de fora" },
    coisa = { "uma chave", "uma corrente partida", "uma gaiola vazia", "uma porta aberta", "uma asa" },
}
D.saber = {
    gosto = { "papel velho", "tinta", "cola de lombada", "poeira de biblioteca", "pergaminho" },
    cheiro = { "papel velho", "biblioteca", "tinta", "lombada de couro", "poeira de estante" },
    comparacao = { "uma enciclopédia aberta", "um índice bem feito", "uma nota de rodapé comprida", "uma biblioteca inteira", "um dicionário gasto" },
    exclamacao = { "Confere o índice!", "Que nota de rodapé!", "Anotado!", "Isso eu sei!" },
    lugar = { "numa biblioteca", "num arquivo", "numa estante alta", "num sebo", "numa sala de leitura" },
    coisa = { "um dicionário", "um índice", "uma errata", "uma primeira edição", "uma enciclopédia" },
}
D.medo = {
    gosto = { "fumaça", "poeira de porão", "ferrugem", "vela apagada", "susto" },
    cheiro = { "fumaça", "porão fechado", "mofo", "cera derretida", "coisa queimada" },
    comparacao = { "um passo no escuro", "uma porta rangendo", "uma sombra na parede", "um sussurro no corredor", "uma vela apagando" },
    exclamacao = { "Psst! Fica perto!", "Quem tá aí?", "Confere a porta!", "Corre!" },
    lugar = { "num porão escuro", "atrás da parede", "num corredor sem luz", "debaixo da escada", "num sótão" },
    coisa = { "uma vela apagada", "uma chave enferrujada", "um retrato que olha", "uma porta trancada", "uma teia" },
}

-- Causa inventada: o mau humor ganha um motivo real (o acontecimento de destaque de um capítulo recente).
D._causa = {
    eventos = {
        morte = "aquela morte", casamento = "aquele casamento", viagem = "aquela viagem", carta = "aquela carta",
        tempestade = "aquela tempestade", doenca = "aquela febre", festa = "aquela festa", briga = "aquela briga",
        fuga = "aquela fuga", crime = "aquele crime",
    },
    filhote = {
        "Acordei com a orelha baixa. Deve ser {evento} de “{livro}”.",
        "Tô sem vontade de nada hoje. Acho que foi {evento} de “{livro}”.",
        "Não sei por que tô assim. Ou sei: {evento} de “{livro}”.",
        "Não sai da minha cabeça: {evento} de “{livro}”.",
    },
    adulto = {
        "Mau humor. Deve ser {evento} de “{livro}”. Ainda tô arquivando.",
        "Acordei de pelo eriçado. É {evento} de “{livro}”, certeza.",
        "Se eu responder seco hoje, culpa: {evento} de “{livro}”.",
        "Não me pergunta nada hoje. É {evento} de “{livro}”, ainda.",
    },
    velho = {
        "Dia de lenço puxado. É {evento} de “{livro}”.",
        "Na minha idade, {evento} de “{livro}” pesa mais.",
        "Não esqueço {evento} de “{livro}”. A vovó saberia o que dizer.",
        "Hoje o porão tá frio. É {evento} de “{livro}”, ainda.",
    },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.navios = {
    gosto = { "alcatrão", "biscoito de porão", "água de barril", "sal", "corda velha" },
    cheiro = { "alcatrão", "porão de navio", "lona molhada", "maresia", "caixote de carga" },
    comparacao = { "um mastro rangendo à noite", "um navio sem luzes", "um porão cheio de caixotes", "um sino de bordo abafado", "uma âncora no escuro" },
    exclamacao = { "Apaga a lanterna!", "Todos ao porão!", "Vento a favor!", "Corda na mão!" },
    lugar = { "no porão de carga", "atrás dos caixotes", "no cesto da gávea", "debaixo do convés", "num camarote trancado" },
    coisa = { "um diário de bordo", "uma luneta", "um caixote sem nome", "um nó de marinheiro", "uma rosa dos ventos" },
}
D.piratas = {
    gosto = { "rum", "pólvora", "moeda velha", "carne-seca", "papel de mapa" },
    cheiro = { "pólvora", "baú enterrado", "rum", "fumaça de canhão", "mapa velho" },
    comparacao = { "um baú enterrado", "um mapa com X", "uma bandeira de caveira", "um contrabandista no escuro", "um tesouro escondido na parede" },
    exclamacao = { "Esconde o mapa!", "Ouro, não. Livros!", "Iô-hô-hô!", "Ninguém viu nada!" },
    lugar = { "numa caverna de contrabandistas", "debaixo de um coqueiro", "num navio sem bandeira", "no fundo de um baú", "numa ilha sem nome" },
    coisa = { "um mapa do tesouro", "um tapa-olho", "um dobrão", "uma bússola quebrada", "um baú com fundo falso" },
}
D.fronteira = {
    gosto = { "café de fogueira", "poeira", "carne de sol", "água de cantil", "feijão" },
    cheiro = { "couro de sela", "fogueira apagada", "poeira", "pólvora", "cavalo suado" },
    comparacao = { "uma diligência atrasada", "um forasteiro na porta", "um cartaz de procurado", "uma fogueira que ninguém apagou", "um coiote rondando" },
    exclamacao = { "Confere as saídas, forasteiro!", "Mãos ao alto!", "Iá!", "Ninguém atira em livro!" },
    lugar = { "num saloon", "atrás do balcão", "numa diligência", "no curral", "numa cabana na pradaria" },
    coisa = { "uma estrela de xerife", "um cartaz de procurado", "uma sela gasta", "uma espora", "um chapéu de abas largas" },
}
D.trens = {
    gosto = { "carvão", "fuligem", "café de estação", "ferrugem", "pão de viagem" },
    cheiro = { "fumaça de locomotiva", "carvão", "vagão de carga", "graxa", "banco de couro" },
    comparacao = { "um trem noturno sem horário", "um vagão de carga lacrado", "um apito no túnel", "uma plataforma vazia", "uma mala trocada" },
    exclamacao = { "Todos a bordo!", "Desce na próxima!", "Confere o vagão!", "Piuí!" },
    lugar = { "num vagão de carga", "no teto do trem", "num túnel", "numa estação vazia", "debaixo de um banco" },
    coisa = { "uma passagem sem nome", "uma mala de fundo falso", "um relógio de estação", "um apito", "um horário rasgado" },
}
D.detetives = {
    gosto = { "tinta de carimbo", "café frio", "pó de giz", "papel de arquivo", "chá de vigília" },
    cheiro = { "neblina", "papel de arquivo", "casaco molhado", "pó de giz", "delegacia fechada" },
    comparacao = { "uma pegada na lama", "uma porta trancada por dentro", "um álibi furado", "uma lupa na margem", "um nome riscado no registro" },
    exclamacao = { "Ninguém sai desta sala!", "Achei uma pista!", "Isso foi plantado!", "Leia a nota de rodapé!" },
    lugar = { "numa sala de arquivo", "num beco com neblina", "atrás de uma cortina", "numa cena do crime", "num porão de delegacia" },
    coisa = { "uma lupa", "um bloco de anotações", "uma impressão digital", "uma chave sem dono", "uma ficha de arquivo" },
}
D.coroas = {
    gosto = { "pão de banquete", "cera de selo", "pedra fria", "vinho de cálice", "javali assado" },
    cheiro = { "tocha", "pedra fria", "tapeçaria velha", "masmorra", "biblioteca de torre" },
    comparacao = { "uma ponte levadiça subindo", "uma torre com uma janela só", "uma masmorra esquecida", "uma tapeçaria escondendo uma porta", "uma armadura vazia vigiando" },
    exclamacao = { "Fecha a ponte levadiça!", "Às ameias!", "Tem uma porta atrás da tapeçaria!", "Que comece o torneio!" },
    lugar = { "numa torre", "numa masmorra", "atrás de uma tapeçaria", "nas ameias", "numa biblioteca de castelo" },
    coisa = { "um brasão", "um selo de cera", "uma chave de castelo", "um cálice", "uma armadura" },
}
D.caes = {
    gosto = { "biscoito de cachorro", "osso roído", "água de tigela", "pelo", "bolinha babada" },
    cheiro = { "cachorro molhado", "coleira", "osso enterrado", "quintal", "pelo no tapete" },
    comparacao = { "um latido do outro lado do muro", "um rabo que não sabe guardar segredo", "um focinho farejando o porão", "um cachorro de guarda dormindo", "uma orelha em pé" },
    exclamacao = { "Au-au. Que falta de discrição.", "Fica longe dos livros!", "Senta! Eu não. O cachorro.", "Xô, cachorro!" },
    lugar = { "no quintal", "numa casinha de cachorro", "do outro lado do muro", "debaixo da mesa", "num canil" },
    coisa = { "uma coleira", "um osso de borracha", "uma tigela", "uma guia", "uma bolinha mordida" },
}
D.medicos = {
    gosto = { "xarope", "comprimido amargo", "éter", "iodo", "chá de convalescença" },
    cheiro = { "éter", "iodo", "álcool", "lençol fervido", "sabão de hospital" },
    comparacao = { "uma receita ilegível", "um termômetro subindo", "um plantão de madrugada", "uma ficha médica arquivada", "um estetoscópio gelado" },
    exclamacao = { "Respira fundo!", "Repouso absoluto!", "Lê a bula inteira!", "Chamem o médico!" },
    lugar = { "numa enfermaria", "num consultório", "numa maca", "numa sala de espera", "num arquivo de hospital" },
    coisa = { "um estetoscópio", "uma maleta de médico", "uma bula", "um termômetro", "uma ficha médica" },
}
D.fantasmas = {
    gosto = { "cinza fria", "poeira de sótão", "ar frio", "teia de aranha", "vela apagada" },
    cheiro = { "vela apagada", "sótão fechado", "fumaça antiga", "naftalina", "mofo de casarão" },
    comparacao = { "um sussurro no porão", "uma página que vira sozinha", "uma porta que range sozinha", "um retrato que segue com os olhos", "um gato que ninguém viu entrar" },
    exclamacao = { "Quem está aí?", "Três batidas na parede!", "Não é fantasma. É memória.", "Que arrepio!" },
    lugar = { "num casarão abandonado", "no sótão", "num corredor escuro", "atrás de um espelho", "numa escada que range" },
    coisa = { "um castiçal", "uma corrente enferrujada", "um retrato antigo", "uma caixinha de música", "um lençol velho" },
}
D.espaco = {
    gosto = { "comida de tubo", "ar reciclado", "metal frio", "pó de lua", "poeira de meteoro" },
    cheiro = { "ozônio", "fio queimado", "combustível de foguete", "ar de cápsula", "poeira de estrela" },
    comparacao = { "um sinal vindo de longe", "uma nave sem luzes", "uma estação esquecida em órbita", "um planeta sem nome", "uma estrela que já apagou" },
    exclamacao = { "Contagem regressiva!", "Gravidade zero!", "Terra chamando!", "Guarda o mapa estelar!" },
    lugar = { "numa estação espacial", "no lado escuro da lua", "numa cápsula", "em Marte", "no porão de uma nave" },
    coisa = { "um mapa estelar", "um capacete de astronauta", "um rádio de ondas curtas", "um disco voador", "uma caixa-preta" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.clero = {
    gosto = { "pão de convento", "papel de missal", "cera de vela", "sopa de mosteiro", "tinta de copista" },
    cheiro = { "cera de sacristia", "pergaminho", "pedra de claustro", "livro de sermões", "biblioteca de mosteiro" },
    comparacao = { "um monge copiando à luz de vela", "um sermão que ninguém ouviu", "um púlpito vazio", "um sino ao longe", "um missal com nota na margem" },
    exclamacao = { "Amém!", "Silêncio no claustro!", "Guarda o pergaminho!", "Toca o sino!" },
    lugar = { "numa biblioteca de mosteiro", "num claustro", "numa sacristia", "numa cela de monge", "atrás do altar" },
    coisa = { "um missal", "um pergaminho", "um rosário", "uma pena de copista", "um livro de sermões" },
}
D.revolucoes = {
    gosto = { "tinta de prelo", "pão dividido", "fumaça de rua", "papel de panfleto", "café de madrugada" },
    cheiro = { "tinta fresca", "papel de panfleto", "fumaça", "porão cheio", "vela de reunião" },
    comparacao = { "uma prensa escondida no porão", "um panfleto dobrado no cachecol", "uma reunião à luz de vela", "uma senha sussurrada", "uma porta com três batidas" },
    exclamacao = { "Apaga a vela!", "Senha?", "Passa adiante!", "Ninguém viu nada!" },
    lugar = { "numa gráfica clandestina", "num porão de reunião", "atrás de uma estante", "numa barricada", "numa taverna dos fundos" },
    coisa = { "um panfleto", "uma prensa", "um tipo de chumbo", "uma senha escrita a lápis", "um maço de folhas" },
}
D.escolas = {
    gosto = { "giz", "lápis mordido", "merenda", "papel almaço", "tinta de caneta" },
    cheiro = { "giz", "caderno velho", "biblioteca de colégio", "cera de assoalho", "cartilha usada" },
    comparacao = { "uma lição decorada", "um índice copiado à mão", "uma prova escondida na carteira", "uma nota de rodapé que ninguém leu", "um quadro-negro mal apagado" },
    exclamacao = { "Presente!", "Decora isso!", "Silêncio na sala!", "Lê o índice primeiro!" },
    lugar = { "numa sala de aula", "numa biblioteca de colégio", "na última carteira", "num dormitório de internato", "atrás do quadro-negro" },
    coisa = { "uma cartilha", "um caderno", "uma régua", "um apagador", "um dicionário escolar" },
}
D.jardins = {
    gosto = { "hortelã", "terra molhada", "orvalho", "pétala", "fruta do pé" },
    cheiro = { "terra regada", "rosa", "jasmim", "folha de chá", "grama cortada" },
    comparacao = { "um canteiro com uma lata enterrada", "um muro de jardim com tijolo solto", "uma roseira guardando a porta", "um regador esquecido", "uma sebe alta demais para ver por cima" },
    exclamacao = { "Cuidado com o canteiro!", "Ninguém cava aqui!", "Que florada!", "Olha a abelha!" },
    lugar = { "atrás da sebe", "numa estufa", "debaixo de uma roseira", "num banco de jardim", "num pomar de muro alto" },
    coisa = { "um regador", "um vaso de barro", "uma pá de jardineiro", "uma lata enterrada", "uma semente guardada" },
}
D.cavalos = {
    gosto = { "feno", "aveia", "torrão de açúcar", "maçã", "poeira de estrada" },
    cheiro = { "estrebaria", "couro de arreio", "feno", "palha", "cavalo suado" },
    comparacao = { "um galope à noite sem lanterna", "uma carroça com fundo falso", "um relincho no escuro", "uma ferradura na pedra", "um alforje cheio de papel" },
    exclamacao = { "Eia!", "Ôa!", "A galope!", "Ninguém segue a gente!" },
    lugar = { "numa estrebaria", "na garupa", "num celeiro", "numa baia", "numa estrada de terra" },
    coisa = { "uma ferradura", "um alforje", "uma rédea", "uma sela", "uma lanterna de carroça" },
}
D.gatos = {
    gosto = { "peixe roubado", "leite morno", "pelo", "cinza fria", "papel mastigado" },
    cheiro = { "pelo", "fuligem", "almofada de porão", "novelo velho", "peixe" },
    comparacao = { "um gato saindo do porão com uma página na boca", "um ronronar no escuro", "uma fila de gatos recitando", "um bigode que sabe o caminho", "um olho só brilhando" },
    exclamacao = { "Miau!", "Psiu, gatos!", "Cada um a sua página!", "Ninguém revista um gato!" },
    lugar = { "num porão quente", "em cima da estante", "atrás dos tijolos", "numa janela ao sol", "no colo de alguém" },
    coisa = { "um novelo", "um sininho sem badalo", "uma página dobrada", "um pires de leite", "um cachecol velho" },
}
D.ilhas = {
    gosto = { "água de coco", "peixe na brasa", "água de chuva", "caranguejo", "sal" },
    cheiro = { "areia quente", "fogueira de praia", "alga", "madeira de jangada", "coqueiro" },
    comparacao = { "uma garrafa com bilhete", "um esconderijo que só a maré conhece", "uma tartaruga subindo a praia", "uma fogueira acesa para ninguém", "um navio que não para" },
    exclamacao = { "Uma vela no horizonte!", "Apaga a fogueira!", "Terra à vista!", "Esconde a jangada!" },
    lugar = { "numa ilha deserta", "numa gruta da praia", "num recife", "numa cabana de náufrago", "no alto de um coqueiro" },
    coisa = { "uma garrafa com bilhete", "uma jangada", "um diário de náufrago", "uma luneta quebrada", "uma lata de biscoitos enterrada" },
}
D.expedicoes = {
    gosto = { "neve derretida", "biscoito duro", "chá de cantil", "carne de lata", "areia" },
    cheiro = { "lona de barraca", "gelo", "querosene", "camelo", "vento seco" },
    comparacao = { "um mapa com espaços em branco", "uma caravana no horizonte", "um diário de expedição sem as últimas páginas", "um trenó na neve", "uma bandeira no cume" },
    exclamacao = { "Avante!", "Anota no diário!", "Água à vista!", "Ninguém passou daqui!" },
    lugar = { "numa barraca no gelo", "num oásis", "numa caravana", "num acampamento base", "no topo de uma geleira" },
    coisa = { "um diário de expedição", "uma bússola", "um mapa inacabado", "um trenó", "uma lanterna de querosene" },
}
D.robos = {
    gosto = { "óleo de máquina", "ferrugem", "metal frio", "pilha", "faísca" },
    cheiro = { "óleo", "circuito queimado", "ozônio", "engrenagem quente", "poeira de oficina" },
    comparacao = { "um autômato que decorou um livro inteiro", "uma engrenagem rangendo", "uma luz piscando no peito", "uma voz de lata", "uma memória que não apaga" },
    exclamacao = { "Bip-bop!", "Erro! Erro!", "Desliga!", "Lembra disso!" },
    lugar = { "numa oficina", "num laboratório", "numa linha de montagem", "dentro de uma caixa de peças", "num porão de fábrica" },
    coisa = { "uma engrenagem", "uma chave de corda", "um cartão perfurado", "uma placa de circuito", "um parafuso solto" },
}
D.prisoes = {
    gosto = { "pão duro", "sopa rala", "água de caneca", "ferrugem de grade", "mofo" },
    cheiro = { "pedra úmida", "palha velha", "ferrugem", "vela de cela", "papel escondido no colchão" },
    comparacao = { "um livro escondido no colchão", "riscos na parede contando os dias", "uma chave girando na fechadura", "um bilhete passado pela grade", "um túnel cavado com colher" },
    exclamacao = { "Silêncio na cela!", "Esconde o livro!", "Hora da ronda!", "Passa pela grade!" },
    lugar = { "numa cela", "numa masmorra", "atrás das grades", "num pátio de presídio", "num túnel de fuga" },
    coisa = { "um molho de chaves", "uma caneca de lata", "um bilhete dobrado", "uma corrente", "uma colher entortada" },
}
D.monstros = {
    gosto = { "enxofre", "fumaça", "osso roído", "lodo", "escama" },
    cheiro = { "enxofre", "covil", "lodo de pântano", "fumaça", "bafo de fera" },
    comparacao = { "uma sombra grande demais no porão", "um rugido atrás da parede", "uma garra arranhando a porta", "um olho enorme no escuro", "um monstro que também guarda alguma coisa" },
    exclamacao = { "Corre!", "Não acorda o bicho!", "Que bicho é esse?!", "Fica atrás de mim!" },
    lugar = { "num covil", "numa caverna", "no fundo do porão", "atrás de uma parede falsa", "debaixo da ponte" },
    coisa = { "uma escama", "um dente enorme", "um ovo de dragão", "uma garra", "uma pegada gigante" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.livros = {
    gosto = { "tinta de prelo", "cola de lombada", "papel de errata", "poeira de índice", "página de rosto" },
    cheiro = { "tinta fresca", "papel guardado", "livraria de usados", "cola de encadernação", "gaveta de manuscritos" },
    comparacao = { "uma nota de rodapé que salva o livro", "um índice decorado", "a página do impressor", "uma errata colada no fim", "um manuscrito com a margem rabiscada" },
    exclamacao = { "Lê a errata!", "Guarda o índice!", "Primeira edição!", "Esse eu salvo!" },
    lugar = { "numa tipografia", "numa livraria de usados", "atrás de uma estante", "numa gaveta de rascunhos", "no porão de uma editora" },
    coisa = { "um índice", "uma errata", "uma primeira edição", "um tipo de chumbo", "um manuscrito" },
}
D.musica = {
    gosto = { "resina de violino", "bala de mel", "papel de partitura", "chá morno", "madeira de piano" },
    cheiro = { "resina", "partitura velha", "feltro de piano", "veludo de teatro", "vela de concerto" },
    comparacao = { "uma canção que guarda um livro inteiro", "um piano tocando no andar de cima", "uma partitura escondida dentro de outra", "um assobio de senha", "uma nota que se repete" },
    exclamacao = { "Bis!", "Baixinho!", "Decora a melodia!", "Silêncio, vai começar!" },
    lugar = { "num camarote", "atrás do piano", "num fosso de orquestra", "num porão com um violino", "num coreto" },
    coisa = { "uma partitura", "um diapasão", "uma caixinha de música", "um violino sem corda", "um metrônomo" },
}
D.sonhos = {
    gosto = { "leite morno", "nuvem", "cinza fria", "travesseiro", "neblina" },
    cheiro = { "lençol limpo", "fumaça de sonho", "chuva de madrugada", "lã quente", "noite fresca" },
    comparacao = { "um sonho com o porão de antigamente", "uma página que muda quando a gente olha de novo", "uma escada que não termina", "um gato velho que só aparece dormindo", "uma porta que vira outra" },
    exclamacao = { "Acorda!", "Foi só um sonho!", "Que pesadelo!", "Mais cinco minutos!" },
    lugar = { "debaixo da coberta", "num porão que não existe mais", "num corredor sem fim", "entre o sono e a vigília", "no fundo da almofada" },
    coisa = { "uma almofada", "uma vela apagada", "um caderno de sonhos", "uma pena solta", "um novelo" },
}
D.velhice = {
    gosto = { "chá de erva-doce", "biscoito de lata", "leite morno", "canja", "bala de hortelã" },
    cheiro = { "naftalina", "xale guardado", "fumaça antiga", "gaveta de cômoda", "pomada" },
    comparacao = { "uma história contada pela décima vez", "uma cadeira de balanço rangendo", "um bigode branco", "uma regra que só os velhos lembram", "um relógio de pêndulo" },
    exclamacao = { "No meu tempo…", "Ai, as costas!", "Fala mais alto!", "Isso eu já contei?" },
    lugar = { "numa cadeira de balanço", "junto à lareira", "num asilo", "numa varanda", "no canto mais quente do porão" },
    coisa = { "uma bengala", "uns óculos", "um xale de tricô", "um álbum de retratos", "uma almofada gasta" },
}
D.duplos = {
    gosto = { "pó de arroz", "cola de bigode falso", "cera de máscara", "papel de carta forjada", "tinta de carimbo falso" },
    cheiro = { "peruca guardada", "camarim", "tinta de disfarce", "perfume emprestado", "espelho embaçado" },
    comparacao = { "um gato que entrou e outro que saiu", "dois retratos iguais", "uma assinatura forjada", "um espelho que pisca primeiro", "um disfarce de gato qualquer" },
    exclamacao = { "Não fui eu!", "Qual é o verdadeiro?", "Tira a máscara!", "Quem me viu entrar?" },
    lugar = { "atrás de um espelho", "num camarim", "num baile de máscaras", "do outro lado do vidro", "numa sala com dois retratos" },
    coisa = { "uma máscara", "um bigode postiço", "um espelho rachado", "um documento falso", "um cachecol trocado" },
}
D.viagem_tempo = {
    gosto = { "ferrugem de engrenagem", "poeira de século", "metal de relógio", "cinza de outro tempo", "eletricidade" },
    cheiro = { "óleo de relógio", "ozônio", "papel de calendário", "poeira de século", "metal quente" },
    comparacao = { "um relógio andando para trás", "um livro que ainda não foi escrito", "um calendário sem ano", "uma página de um século que não chegou", "um ponteiro tremendo" },
    exclamacao = { "Que ano é hoje?", "Volta antes do fogo!", "Cheguei tarde demais!", "O futuro não é assim!" },
    lugar = { "numa torre de relógio", "dentro de uma máquina do tempo", "num século errado", "entre ontem e amanhã", "num porão de antes do fogo" },
    coisa = { "um relógio de bolso", "um calendário arrancado", "uma alavanca", "um cronômetro", "um jornal de amanhã" },
}
D.sobrenatural = {
    gosto = { "cera de vela preta", "chá de folha", "incenso", "ar parado", "sal grosso" },
    cheiro = { "incenso", "vela queimada", "baralho velho", "veludo", "sal grosso na porta" },
    comparacao = { "uma mesa que se mexe porque alguém empurrou", "uma bola de cristal embaçada", "um pêndulo girando", "uma carta tirada ao contrário", "um arrepio que avisa antes" },
    exclamacao = { "É só corrente de ar!", "Quem bateu na mesa?", "Eu senti!", "Não olha para trás!" },
    lugar = { "numa sessão à meia-luz", "numa tenda de vidente", "em volta de uma mesa redonda", "no gabinete de um ocultista", "dentro de um círculo de sal" },
    coisa = { "uma bola de cristal", "um baralho", "um pêndulo", "uma vela preta", "um amuleto" },
}
D.classes = {
    gosto = { "pão dormido", "sopa de caridade", "champanhe", "casca de batata", "leite aguado" },
    cheiro = { "sopa de cortiço", "perfume caro", "fumaça de chaminé", "roupa de segunda mão", "biblioteca de mansão" },
    comparacao = { "uma biblioteca de mansão que ninguém lê", "um livro dividido entre três vizinhos", "um bolso furado", "uma esmola de uma página", "uma mansão vista da sarjeta" },
    exclamacao = { "Uma esmola!", "Que luxo inútil!", "Livro não tem dono!", "Não sobrou nada!" },
    lugar = { "num cortiço", "numa mansão", "na escada de serviço", "numa casa de penhor", "no sótão de uma pensão" },
    coisa = { "um chapéu estendido", "uma moeda furada", "um lustre", "uma cautela de penhor", "um sapato remendado" },
}
D.heranca = {
    gosto = { "mingau de orfanato", "lacre de testamento", "pão repartido", "papel de cartório", "bala guardada" },
    cheiro = { "papel de cartório", "mala velha", "retrato guardado", "dormitório de orfanato", "tinta de assinatura" },
    comparacao = { "uma página herdada de um gato velho", "um testamento lido em voz alta", "uma cesta deixada na porta", "um nome escrito a lápis na mala", "uma carta lacrada até crescer" },
    exclamacao = { "Quem herda?", "Abram o testamento!", "Agora é sua!", "Eu não tenho ninguém!" },
    lugar = { "num orfanato", "num cartório", "num sótão de parentes", "na porta de uma igreja", "num porão onde os gatos se encontram" },
    coisa = { "um testamento", "um medalhão", "uma chave herdada", "uma carta lacrada", "um cachecol de herança" },
}
D.matrimonio = {
    gosto = { "bolo de casamento amanhecido", "chá frio", "vinho de bodas", "torrada queimada", "bombom esquecido" },
    cheiro = { "flor de laranjeira murcha", "véu guardado", "perfume que não é da casa", "jantar esfriando", "carta escondida" },
    comparacao = { "uma carta escondida no bolso do casaco", "um silêncio no jantar", "um anel tirado do dedo", "um retrato de casamento torto", "uma gaveta trancada no quarto" },
    exclamacao = { "Sim!", "De quem é essa carta?", "Bodas de prata!", "Eu vi tudo. Não conto." },
    lugar = { "num altar", "numa sala de jantar silenciosa", "num quarto de hóspedes", "num cartório", "debaixo da cama do casal" },
    coisa = { "uma aliança", "um véu", "uma carta escondida", "um álbum de casamento", "uma gaveta trancada" },
}
D.ruinas = {
    gosto = { "poeira de tumba", "areia", "pedra antiga", "papiro", "resina" },
    cheiro = { "tumba fechada", "papiro", "pedra quente", "museu sem janelas", "biblioteca soterrada" },
    comparacao = { "uma inscrição que ninguém sabe mais ler", "uma biblioteca debaixo da areia", "uma coluna caída", "uma porta selada há três mil anos", "um gato de pedra vigiando a entrada" },
    exclamacao = { "Uma inscrição!", "Não toca no sarcófago!", "Alguém lembrou disso!", "Que maldição!" },
    lugar = { "numa pirâmide", "numa tumba", "num templo em ruínas", "numa escavação", "numa biblioteca soterrada" },
    coisa = { "um papiro", "um escaravelho", "um gato de pedra", "um sarcófago", "uma tabuleta quebrada" },
}
D.exilio = {
    gosto = { "pão de outro país", "café de navio", "água de porto", "comida de casa lembrada", "sal" },
    cheiro = { "mala de papelão", "porão de navio", "carimbo de passaporte", "terra de longe", "maresia" },
    comparacao = { "uma mala com um livro no fundo", "uma carta que demora dois meses", "um nome escrito errado na alfândega", "uma canção de casa que ninguém aqui conhece", "um porão de navio cheio de gente e de livros" },
    exclamacao = { "Nunca mais!", "Esconde o livro na mala!", "Documentos, por favor!", "Um dia eu volto!" },
    lugar = { "num porto", "na terceira classe", "numa alfândega", "numa pensão de imigrantes", "do outro lado do oceano" },
    coisa = { "um passaporte", "uma mala de papelão", "uma carta de casa", "uma fotografia amassada", "um punhado de terra num lenço" },
}

return D
