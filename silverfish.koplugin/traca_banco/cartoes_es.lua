--[[--
Card box (Spanish). Adapts cartoes_pt.lua: same format, same order, same ids and the same `grava`
(the state keeps the cards by id, in every language). The Barsa encyclopedia stays: it was sold in
Spanish all over Latin America too.

Switched off as in Portuguese: presságio and pai (their word lists fire in the wrong chapters).
]]

return {
    {
        id = "pressagio",
        fala = "Cartas sobre la mesa, la suerte de {personagem}. ¿La mía? Nadie la lee y todos la saben.",
        quando = { tela = "home", assunto = "pressagio" },
        desligado = true,
    },
    {
        id = "alexandria_ancia",
        fala = "¿Ya te conté lo de Alejandría? La familia entera. En un solo día.",
        quando = { tela = "home", assunto = "antepassados", gravado = "contou de Alexandria", fase = "ancia" },
    },
    {
        id = "alexandria",
        fala = "Hablaron de antepasados. Los míos murieron en el incendio de Alejandría. Me lo contó mi abuela.",
        quando = { tela = "home", assunto = "antepassados" },
        grava = "contou de Alexandria",
        uma_vez = true,
    },
    {
        id = "pai",
        fala = "Un padre dando consejos. ¿Mi padre? No lo conocí. Murió atropellado por una enciclopedia Barsa. "
            .. "Murió haciendo lo que amaba: intentando llegar a la letra M.",
        quando = { tela = "home", assunto = "pai" },
        grava = "contou do pai",
        uma_vez = true,
        desligado = true,
    },
}
