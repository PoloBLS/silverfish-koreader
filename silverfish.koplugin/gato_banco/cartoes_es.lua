--[[--
The Ash Cat's card box (Spanish), adapted from gato_banco/cartoes_pt.lua (the original): same cards, order,
conditions and marks. Omen and father stay switched off, as in the Portuguese.
]]

return {
    {
        id = "pressagio",
        fala = "Cartas sobre la mesa, la suerte de {personagem}. ¿La mía? Anotada en un ladrillo suelto.",
        quando = { tela = "home", assunto = "pressagio" },
        desligado = true,
    },
    {
        id = "vovo_velho",
        fala = "¿Ya te conté de la abuela y los hornos? Cada gato guardaba un pedazo. Ella guardaba el índice.",
        quando = { tela = "home", assunto = "antepassados", gravado = "contou da vovó", fase = "velho" },
    },
    {
        id = "vovo",
        fala = "Hablaron de antepasados. Mi abuela sacaba páginas de las cenizas, una por una, con los dientes. Ella me lo contó.",
        quando = { tela = "home", assunto = "antepassados" },
        grava = "contou da vovó",
        uma_vez = true,
    },
    {
        id = "pai",
        fala = "Un padre dando consejos. ¿El mío? Nunca lo conocí. La abuela decía que guardaba mapas. O tenía prisa.",
        quando = { tela = "home", assunto = "pai" },
        grava = "contou do pai",
        uma_vez = true,
        desligado = true,
    },
}
