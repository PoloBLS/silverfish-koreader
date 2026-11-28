--[[--
The Ash Cat's temperament bank (Spanish), adapted from gato_banco/tracos_pt.lua (the original): batch 5a
(traca/cartoes/rascunhos/cat/choices-5a.md).

rotulos[pole]: the word for each side of each axis, in place of the silverfish's (traca_tracos.lua ROTULO);
  no gender.
falas[pole][temperament]: what it says on the home screen when that side is marked, one per stage
  (filhote, adulto, velho: the temperaments in traca_species.lua).
diario[pole][1|2|"volta"]: what it notes when the side becomes marked, strong, or fades (batch 5b-3,
  choices-5b3.md); {livro} = the book when it changed.
]]

local B = { rotulos = {}, falas = {}, diario = {} }

B.rotulos.amarga = "DESENGAÑADO"
B.rotulos.otimista = "ESPERANZADO"
B.rotulos.medrosa = "ASUSTADIZO"
B.rotulos.corajosa = "INTRÉPIDO"
B.rotulos.cinica = "RECELOSO"
B.rotulos.romantica = "LEAL"
B.rotulos.popular = "POP"
B.rotulos.erudita = "ERUDITO"
B.rotulos.diurna = "DIURNO"
B.rotulos.noturna = "NOCTURNO"

B.falas.amarga = {
    filhote = { "Todos se mueren en tus libros. Los estoy contando." },
    adulto = { "Espera lo peor. Después archívalo." },
    velho = { "Ya guardé finales tristes como para llenar un sótano." },
}
B.falas.otimista = {
    filhote = { "El papel se quema. La historia no. La abuela lo prometió." },
    adulto = { "La esperanza es la página que olvidaron quemar." },
    velho = { "Ya vi apagarse el fuego. Todas las veces." },
}
B.falas.medrosa = {
    filhote = { "Tus libros tienen demasiados sótanos. Yo conozco los sótanos." },
    adulto = { "Psst. Luz apagada. Hay algo en las paredes, y no soy yo." },
    velho = { "Sé lo que vive en las paredes. Yo fui eso." },
}
B.falas.corajosa = {
    filhote = { "La abuela nunca vio el mar. Lo estoy leyendo por ella." },
    adulto = { "Olvida las salidas. Hoy usamos la puerta principal." },
    velho = { "Ahora leo en voz alta. Que las paredes tomen nota." },
}
B.falas.cinica = {
    filhote = { "Todos en este libro quieren algo. Yo también: la página." },
    adulto = { "¿Amabilidad? Espera tres capítulos." },
    velho = { "Todo héroe tiene un precio. Guardé los recibos." },
}
B.falas.romantica = {
    filhote = { "Lo prometieron y lo cumplieron. Como la Regla 1, pero para personas." },
    adulto = { "La lealtad es lo único que no escondo." },
    velho = { "La abuela guardaba una carta en el pañuelo. Ahora entiendo." },
}
B.falas.popular = {
    filhote = { "Todo el mundo está leyendo esto. ¿Es malo? Pero es divertido." },
    adulto = { "Me gusta. No me fío de que me guste." },
    velho = { "No les cuentes a los gatitos que me gustó." },
}
B.falas.erudita = {
    filhote = { "Nota al pie número cuarenta. La abuela estaría orgullosa." },
    adulto = { "Primera edición. No respires encima." },
    velho = { "Notas al pie, fe de erratas, la página del impresor. Mi vida entera." },
}
B.falas.diurna = {
    filhote = { "La página de día es más tibia. Lo comprobé." },
    adulto = { "Luz del día. Nada que esconder. Casi nada." },
    velho = { "Luz de la mañana, libro abierto. Viví para ver esto." },
}
B.falas.noturna = {
    filhote = { "De noche hay menos ojos. Oigo mejor las páginas." },
    adulto = { "Psst. Todos durmiendo. Perfecto." },
    velho = { "El turno de noche siempre fue mío. Ahora es nuestro." },
}

B.diario.amarga = { [1] = { "Ando con menos ilusiones. “{livro}” se llevó algunas." }, [2] = { "Ahora espero lo peor de cada capítulo. Suele cumplir." }, volta = { "La esperanza volvió despacito. Yo no la dejé. Vino igual." } }
B.diario.otimista = { [1] = { "Me descubrí tarareando en la puerta. Fue “{livro}”." }, [2] = { "La brasa se volvió un fueguito. Del bueno." }, volta = { "La brasa se quedó quieta. Todavía tibia." } }
B.diario.medrosa = { [1] = { "Hoy salté al pasar una página. Eso es nuevo." }, [2] = { "Ahora todo suena a pasos. Gracias, libros." }, volta = { "Anoche dormí aunque hubo un crujido. Progreso." } }
B.diario.corajosa = { [1] = { "Leí una página en voz alta. Nadie vino. Bien." }, [2] = { "Ya no me escondo detrás de los libros aburridos. Bueno. Menos." }, volta = { "El coraje se fue a tomar una siesta." } }
B.diario.cinica = { [1] = { "Ahora busco el precio de cada favor." }, [2] = { "Sigo el dinero en cada capítulo. Siempre está ahí." }, volta = { "Le creí a un narrador otra vez. Ya veremos." } }
B.diario.romantica = { [1] = { "Guardé una carta de “{livro}”. En el pañuelo." }, [2] = { "Mi corazón es un escondite lleno de cartas." }, volta = { "El lado blando volvió al escondite." } }
B.diario.popular = { [1] = { "Hoy me salté una descripción. La abuela fruncería el ceño." }, [2] = { "Me gusta lo que todos leen. Hice las paces con eso. Casi." }, volta = { "Volví a leer una nota al pie. Se sintió como estar en casa." } }
B.diario.erudita = { [1] = { "Empecé a citar notas al pie. En voz alta. Perdón." }, [2] = { "Ahora leo la fe de erratas por diversión." }, volta = { "Leí una página entera sin notas al pie. Sobreviví." } }
B.diario.diurna = { [1] = { "Turno de día últimamente. Raro, para un gato de sótano." }, [2] = { "Ahora soy gato de día. Los gatos del sótano se reirían." }, volta = { "Las mañanas se quedaron quietas. Volví a las horas oscuras." } }
B.diario.noturna = { [1] = { "Turno de noche otra vez, desde tus madrugadas." }, [2] = { "La medianoche se volvió mi oficina." }, volta = { "Menos medianoche últimamente. El sótano la extraña." } }

-- More since 07/11/2026 (parity with the silverfish, phase 3): gato_banco/tracos_mais_es.lua, written by hand,
-- is appended to the lists above.
do
    local function juntar(a, b)
        for k, v in pairs(b) do
            if type(v) == "table" and type(a[k]) == "table" then
                if type(v[1]) == "string" then
                    for _, x in ipairs(v) do a[k][#a[k] + 1] = x end
                else
                    juntar(a[k], v)
                end
            elseif a[k] == nil then
                a[k] = v
            end
        end
    end
    local ok, M = pcall(require, "gato_banco.tracos_mais_es")
    if ok and type(M) == "table" then juntar(B, M) end
end

return B
