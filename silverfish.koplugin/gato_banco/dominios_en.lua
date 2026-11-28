--[[--
The Ash Cat's vocabulary for each theme (English), since 07/11/2026: phase 5 of the parity with the silverfish.
Same format and order as gato_banco/dominios_pt.lua (see
traca_banco/dominios_en.lua for how each kind fits a sentence). No politics words in the politics theme.
_causa: a bad mood with a real reason from the book, by stage; {evento} comes with "that".
]]

local D = {}

D.morte = {
    gosto = { "cold ash", "a snuffed candle", "wet earth", "funeral tea", "burnt paper" },
    cheiro = { "burnt candles", "chrysanthemums", "turned earth", "old smoke", "funeral flowers" },
    comparacao = { "a distant bell", "a candle burning down", "a letter nobody will open", "a stopped clock", "a crossed-out name" },
    exclamacao = { "Rest in peace!", "Light a candle!", "Quiet, out of respect!", "Keep the name!" },
    lugar = { "in a graveyard", "behind a headstone", "in an empty chapel", "at a wake", "in a crypt" },
    coisa = { "a wreath", "a black veil", "a nameless headstone", "a portrait with a black ribbon", "a snuffed candle" },
}
D.amor = {
    gosto = { "a perfumed letter", "honey", "chocolates", "strawberries", "sweet tea" },
    cheiro = { "roses", "a perfumed letter", "lavender", "orange blossom", "tissue paper" },
    comparacao = { "a folded note", "a promise kept", "a heart drawn in the margin", "a waltz", "a letter hidden in a scarf" },
    exclamacao = { "Oh, love!", "How romantic!", "Keep that letter!", "A promise is a promise!" },
    lugar = { "at a ball", "under a window", "in a rose garden", "on a balcony", "on a park bench" },
    coisa = { "a love letter", "a ring", "a dried rose", "an embroidered handkerchief", "a portrait in a locket" },
}
D.guerra = {
    gosto = { "gunpowder", "rust", "smoke", "mud", "hard bread" },
    cheiro = { "gunpowder", "smoke", "boot leather", "mud", "hot metal" },
    comparacao = { "a marching drum", "a torn map", "a distant cannon", "a wet trench", "a fallen flag" },
    exclamacao = { "Get down!", "Everyone to the cellar!", "Quiet in the trench!", "Fire!" },
    lugar = { "in a trench", "on the battlefield", "behind a barricade", "in the barracks", "on the front line" },
    coisa = { "a medal", "a dented helmet", "a torn flag", "a battle map", "a letter from the front" },
}
D.mar = {
    gosto = { "salt", "sea spray", "dried fish", "seaweed", "coconut water" },
    cheiro = { "sea air", "wet rope", "tar", "fish", "ship's timber" },
    comparacao = { "a breaking wave", "a blinking lighthouse", "a ship adrift", "a message in a bottle", "an anchor on the seabed" },
    exclamacao = { "Land ahoy!", "Hold the mast!", "Lower the sail!", "Fair wind!" },
    lugar = { "on deck", "in the ship's hold", "in a lighthouse", "on a quay", "at the bottom of the sea" },
    coisa = { "an anchor", "a treasure map", "a message in a bottle", "a compass", "a fishing net" },
}
D.fe = {
    gosto = { "communion wafer", "altar wine", "blessed bread", "holy water", "candle wax" },
    cheiro = { "incense", "candle wax", "cold church stone", "parchment", "altar flowers" },
    comparacao = { "a church bell", "a whispered prayer", "a lit stained-glass window", "a rosary between fingers", "a candle on an altar" },
    exclamacao = { "Heaven help us!", "Amen!", "May the books keep us!", "Thank goodness!" },
    lugar = { "in a chapel", "in a monastery", "behind the altar", "in a convent library", "in a cloister" },
    coisa = { "a rosary", "a book of psalms", "a stained-glass window", "a votive candle", "an old parchment" },
}
D.dinheiro = {
    gosto = { "old coins", "banknotes", "gold", "copper", "receipt ink" },
    cheiro = { "old coins", "a locked safe", "wallet leather", "bank ink", "new paper" },
    comparacao = { "a locked safe", "a rolling coin", "a crumpled receipt", "a disputed inheritance", "a ledger" },
    exclamacao = { "What a fortune!", "Follow the money!", "All for a few coins!", "Who pays this bill?" },
    lugar = { "in a bank", "behind a safe", "in a counting house", "in a pawnshop", "at an auction" },
    coisa = { "a gold coin", "a safe", "a will", "a ledger", "a receipt" },
}
D.loucura = {
    gosto = { "bitter medicine", "camomile tea", "chalk", "fresh paint", "nothing" },
    cheiro = { "ether", "a shut room", "old wallpaper", "medicine", "a candle at dawn" },
    comparacao = { "a clock running backwards", "a door that opens by itself", "a cracked mirror", "an echo in the hallway", "a staircase that never ends" },
    exclamacao = { "What a delirium!", "Check the door again!", "Easy, easy!", "Can nobody hear that?" },
    lugar = { "in a locked attic", "in an endless hallway", "in a room with yellow wallpaper", "in a maze", "behind the mirror" },
    coisa = { "a cracked mirror", "a letter that makes no sense", "a key that opens nothing", "a clock with no hands", "a scribbled notebook" },
}
D.tempo = {
    gosto = { "dust", "cold tea", "yellowed paper", "yesterday's bread", "faded ink" },
    cheiro = { "yellowed paper", "dust", "a wind-up clock", "an old trunk", "the attic" },
    comparacao = { "a pendulum clock", "an hourglass turning", "a faded photo", "a falling leaf", "a torn calendar" },
    exclamacao = { "How time flies!", "It's late already!", "Another year!", "Remember that?" },
    lugar = { "in an attic", "inside a clock", "in an old trunk", "in an empty station", "in an abandoned house" },
    coisa = { "an hourglass", "a pocket watch", "an old calendar", "an old photo", "a dated letter" },
}
D.cidade = {
    gosto = { "soot", "corner-café coffee", "bakery bread", "pavement rain", "tram smoke" },
    cheiro = { "soot", "coffee", "rain on tarmac", "second-hand books", "warm bread" },
    comparacao = { "a passing tram", "a lit window", "a nameless corner", "a dark alley", "a hurrying crowd" },
    exclamacao = { "Mind the tram!", "What a racket!", "Careful at the corner!", "Take the shortcut!" },
    lugar = { "in an alley", "on a corner", "in a second-hand bookshop", "under a bridge", "on a rooftop" },
    coisa = { "a tram ticket", "a street lamp", "a boarding-house key", "a city map", "yesterday's paper" },
}
D.natureza = {
    gosto = { "leaves", "dew", "earth", "moss", "rain" },
    cheiro = { "wet earth", "pine", "moss", "rain", "cut grass" },
    comparacao = { "a running river", "an old tree", "wind in the bushes", "a falling leaf", "a storm coming" },
    exclamacao = { "What a sky!", "Here comes the rain!", "Listen to the wind!", "Mind the roots!" },
    lugar = { "deep in the woods", "under a tree", "on a riverbank", "in a clearing", "in a burrow" },
    coisa = { "a dry leaf", "a smooth stone", "a twig", "an empty nest", "a feather" },
}
D.comida = {
    gosto = { "warm bread", "soup", "cheese", "Grandmother's cake", "tea with honey" },
    cheiro = { "warm bread", "soup on the stove", "cinnamon", "fresh coffee", "cake just out of the oven" },
    comparacao = { "a pot on the stove", "a laid table", "a slice of cake", "a feast", "a steaming cup" },
    exclamacao = { "What a feast!", "Help yourself!", "Pass the bread!", "Smells like dinner!" },
    lugar = { "in a kitchen", "in a pantry", "in a bakery", "under the table", "at an inn" },
    coisa = { "a wooden spoon", "a loaf", "a pot", "a jar of honey", "a checked tablecloth" },
}
D.familia = {
    gosto = { "Sunday lunch", "birthday cake", "Grandmother's soup", "afternoon tea", "home-made sweets" },
    cheiro = { "Grandmother's house", "a family trunk", "an old album", "clean sheets", "Sunday lunch" },
    comparacao = { "a photo album", "a family tree", "a will read out loud", "a full table", "a family secret" },
    exclamacao = { "Oh, family!", "Everyone to the table!", "This stays between us!", "What an inheritance!" },
    lugar = { "in a family home", "in the dining room", "in a big old house", "in the back room", "in a portrait on the wall" },
    coisa = { "a photo album", "a family ring", "a will", "an old portrait", "a family tree" },
}
D.infancia = {
    gosto = { "sweets", "warm milk", "biscuits", "lollipops", "apples" },
    cheiro = { "crayons", "sharpened pencils", "sweets", "talcum powder", "a new exercise book" },
    comparacao = { "a spinning top", "a balloon getting away", "a kite in the sky", "a game of hide-and-seek", "a chalk drawing" },
    exclamacao = { "Found you!", "Tag!", "Again!", "That's not fair!" },
    lugar = { "in a back garden", "in a tree house", "under the bed", "in a child's hiding place", "in a classroom" },
    coisa = { "a spinning top", "a marble", "a sketchbook", "a teddy bear", "a kite" },
}
D.politica = {
    gosto = { "sealing wax", "parchment ink", "banquet wine", "throne dust", "headed paper" },
    cheiro = { "sealing wax", "a closed hall", "an old carpet", "parchment", "palace candles" },
    comparacao = { "a crooked crown", "an empty throne", "a broken seal", "a long speech", "a palace staircase" },
    exclamacao = { "Long live the crown!", "Silence in the hall!", "What a speech!", "Make way!" },
    lugar = { "in a palace", "in a throne room", "in a tower", "in a crowded square", "in a palace corridor" },
    coisa = { "a crown", "a wax seal", "a sceptre", "a sealed parchment", "a banner" },
}
D.ciencia = {
    gosto = { "alcohol", "chalk", "iron", "laboratory dust", "pen ink" },
    cheiro = { "alcohol", "experiment smoke", "ozone", "burnt paper", "metal" },
    comparacao = { "a boiling test tube", "a turning cog", "a star in a telescope", "a formula on the blackboard", "a spark" },
    exclamacao = { "Eureka!", "It worked!", "Mind the spark!", "Write that down!" },
    lugar = { "in a laboratory", "in an observatory", "in a workshop", "behind a machine", "in a classroom" },
    coisa = { "a test tube", "a magnifying glass", "a cog", "a telescope", "a notebook of formulas" },
}
D.solidao = {
    gosto = { "cold tea", "bread for one", "silence", "reheated coffee", "nothing" },
    cheiro = { "an empty room", "cold tea", "dust", "a shut window", "a house with nobody in it" },
    comparacao = { "a lighthouse with no ships", "an empty chair", "a letter with no reply", "an echo", "a lone candle" },
    exclamacao = { "Is anyone there?", "How quiet!", "Stay a while!", "Nobody?" },
    lugar = { "in an empty room", "in a house with nobody in it", "on an island", "in a lighthouse", "on a station bench" },
    coisa = { "an empty chair", "a letter with no reply", "a single cup", "a key with no door", "a portrait turned to the wall" },
}
D.arte = {
    gosto = { "oil paint", "charcoal", "varnish", "watercolour", "drawing paper" },
    cheiro = { "fresh paint", "turpentine", "charcoal", "drawing paper", "varnish" },
    comparacao = { "an unfinished painting", "a line learnt by heart", "a musical score", "a statue", "a poem in the margin" },
    exclamacao = { "What a work!", "Bravo!", "Keep that line!", "How beautiful!" },
    lugar = { "in a studio", "in a museum", "in a theatre", "in a concert hall", "behind a canvas" },
    coisa = { "a paintbrush", "a score", "a poem", "a blank canvas", "a sketchbook" },
}
D.animais = {
    gosto = { "milk", "fish", "grass", "kibble", "cheese" },
    cheiro = { "wet fur", "a stable", "a burrow", "hay", "fish" },
    comparacao = { "a wolf in the snow", "a galloping horse", "a crow at the window", "a cat on a roof", "an owl on watch" },
    exclamacao = { "Miaow!", "Look, an animal!", "Psst, little one!", "Clever beast!" },
    lugar = { "in a burrow", "in a stable", "in a nest", "on a roof", "in a barn" },
    coisa = { "a feather", "a collar", "a paw print", "a nest", "a cat's bell" },
}
D.noite = {
    gosto = { "dew", "midnight tea", "darkness", "warm milk", "cold coffee" },
    cheiro = { "candles", "dew", "night jasmine", "an oil lamp", "the small hours" },
    comparacao = { "a full moon", "a lit lamp", "an owl on watch", "a window lit in the dark", "a bell at midnight" },
    exclamacao = { "Psst!", "Lights out!", "Midnight!", "Who's there?" },
    lugar = { "under the moon", "on a roof at night", "in a dark street", "in a cellar", "by a street lamp" },
    coisa = { "an oil lamp", "a candle", "a lantern", "a stone owl", "a clock striking midnight" },
}
D.viagem = {
    gosto = { "road dust", "travel bread", "station coffee", "roadside fruit", "water from a flask" },
    cheiro = { "road dust", "train smoke", "a leather suitcase", "a station", "an old map" },
    comparacao = { "a train pulling out", "an endless road", "a folded map", "a closed suitcase", "a distant whistle" },
    exclamacao = { "We're off!", "All aboard!", "Follow the map!", "Here's the station!" },
    lugar = { "on a train", "at a station", "at an inn", "by the roadside", "in a carriage" },
    coisa = { "a suitcase", "a map", "a train ticket", "a compass", "a flask" },
}
D.vinganca = {
    gosto = { "poison", "iron", "bile", "bitter wine", "ash" },
    cheiro = { "poison", "gunpowder", "smoke", "a blade", "a burnt letter" },
    comparacao = { "a hidden ember", "a blade kept back", "an old debt", "a burnt letter", "a bad promise" },
    exclamacao = { "This isn't over!", "I don't forget!", "Watch out!", "Now then!" },
    lugar = { "at a duel", "behind a curtain", "in a dark corridor", "at a masked ball", "in a cell" },
    coisa = { "a thrown glove", "a dagger", "a vial of poison", "a mask", "an anonymous letter" },
}
D.liberdade = {
    gosto = { "fresh air", "wind", "shared bread", "spring water", "rain" },
    cheiro = { "wind", "open fields", "the open sea", "an open door", "morning" },
    comparacao = { "an open cage", "a bird in flight", "an unlocked door", "a broken chain", "a window flung open" },
    exclamacao = { "Run!", "Open the door!", "Now!", "Free!" },
    lugar = { "in the open", "in an open field", "outside the cage", "on top of a hill", "outside" },
    coisa = { "a key", "a broken chain", "an empty cage", "an open door", "a wing" },
}
D.saber = {
    gosto = { "old paper", "ink", "spine glue", "library dust", "parchment" },
    cheiro = { "old paper", "a library", "ink", "a leather spine", "shelf dust" },
    comparacao = { "an open encyclopaedia", "a well-made index", "a long footnote", "a whole library", "a worn dictionary" },
    exclamacao = { "Check the index!", "What a footnote!", "Noted!", "I know this one!" },
    lugar = { "in a library", "in an archive", "on a high shelf", "in a second-hand bookshop", "in a reading room" },
    coisa = { "a dictionary", "an index", "an errata slip", "a first edition", "an encyclopaedia" },
}
D.medo = {
    gosto = { "smoke", "cellar dust", "rust", "a snuffed candle", "fright" },
    cheiro = { "smoke", "a shut cellar", "mould", "melted wax", "something burnt" },
    comparacao = { "a step in the dark", "a creaking door", "a shadow on the wall", "a whisper in the hallway", "a candle going out" },
    exclamacao = { "Psst! Stay close!", "Who's there?", "Check the door!", "Run!" },
    lugar = { "in a dark cellar", "behind the wall", "in an unlit hallway", "under the stairs", "in an attic" },
    coisa = { "a snuffed candle", "a rusty key", "a portrait that watches", "a locked door", "a cobweb" },
}

-- Invented cause: a bad mood gets a real reason (the standout event of a recent chapter).
D._causa = {
    eventos = {
        morte = "that death", casamento = "that wedding", viagem = "that journey", carta = "that letter",
        tempestade = "that storm", doenca = "that fever", festa = "that party", briga = "that fight",
        fuga = "that escape", crime = "that crime",
    },
    filhote = {
        "I woke up with my ears down. Must be {evento} in “{livro}”.",
        "I don't feel like anything today. I think it was {evento} in “{livro}”.",
        "I don't know why I'm like this. Or I do: {evento} in “{livro}”.",
        "I can't get it out of my head: {evento} in “{livro}”.",
    },
    adulto = {
        "Bad mood. Must be {evento} in “{livro}”. Still filing it.",
        "Woke up with my fur on end. It's {evento} in “{livro}”, I'm sure.",
        "If I'm short with you today, blame {evento} in “{livro}”.",
        "Don't ask me anything today. It's {evento} in “{livro}”, still.",
    },
    velho = {
        "A scarf-pulled-up kind of day. It's {evento} in “{livro}”.",
        "At my age, {evento} in “{livro}” weighs more.",
        "I can't forget {evento} in “{livro}”. Grandmother would know what to say.",
        "The cellar's cold today. It's {evento} in “{livro}”, still.",
    },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.navios = {
    gosto = { "tar", "hold biscuit", "barrel water", "salt", "old rope" },
    cheiro = { "tar", "a ship's hold", "wet canvas", "sea air", "a cargo crate" },
    comparacao = { "a mast creaking at night", "a ship with no lights", "a hold full of crates", "a muffled ship's bell", "an anchor in the dark" },
    exclamacao = { "Put out the lantern!", "Everyone below!", "Wind behind us!", "Rope in hand!" },
    lugar = { "in the cargo hold", "behind the crates", "in the crow's nest", "under the deck", "in a locked cabin" },
    coisa = { "a ship's log", "a spyglass", "a crate with no name", "a sailor's knot", "a compass rose" },
}
D.piratas = {
    gosto = { "rum", "gunpowder", "an old coin", "salt beef", "map paper" },
    cheiro = { "gunpowder", "a buried chest", "rum", "cannon smoke", "an old map" },
    comparacao = { "a buried chest", "a map with an X", "a skull-and-crossbones flag", "a smuggler in the dark", "treasure hidden in a wall" },
    exclamacao = { "Hide the map!", "Not gold. Books!", "Yo-ho-ho!", "Nobody saw a thing!" },
    lugar = { "in a smugglers' cave", "under a palm tree", "on a ship with no flag", "at the bottom of a chest", "on a nameless island" },
    coisa = { "a treasure map", "an eyepatch", "a doubloon", "a broken compass", "a chest with a false bottom" },
}
D.fronteira = {
    gosto = { "campfire coffee", "dust", "jerky", "canteen water", "beans" },
    cheiro = { "saddle leather", "a cold campfire", "dust", "gunpowder", "a sweaty horse" },
    comparacao = { "a late stagecoach", "a stranger in the doorway", "a wanted poster", "a campfire nobody put out", "a prowling coyote" },
    exclamacao = { "Check the exits, stranger!", "Hands up!", "Yee-haw!", "Nobody shoots a book!" },
    lugar = { "in a saloon", "behind the bar", "on a stagecoach", "in the corral", "in a prairie cabin" },
    coisa = { "a sheriff's star", "a wanted poster", "a worn saddle", "a spur", "a wide-brimmed hat" },
}
D.trens = {
    gosto = { "coal", "soot", "station coffee", "rust", "travel bread" },
    cheiro = { "engine smoke", "coal", "a freight car", "grease", "a leather seat" },
    comparacao = { "a night train with no timetable", "a sealed freight car", "a whistle in the tunnel", "an empty platform", "a swapped suitcase" },
    exclamacao = { "All aboard!", "Off at the next stop!", "Check the carriage!", "Choo-choo!" },
    lugar = { "in a freight car", "on the train roof", "in a tunnel", "at an empty station", "under a seat" },
    coisa = { "a ticket with no name", "a suitcase with a false bottom", "a station clock", "a whistle", "a torn timetable" },
}
D.detetives = {
    gosto = { "stamp ink", "cold coffee", "chalk dust", "filing paper", "night-watch tea" },
    cheiro = { "fog", "filing paper", "a wet overcoat", "chalk dust", "a locked police station" },
    comparacao = { "a footprint in the mud", "a door locked from inside", "a broken alibi", "a magnifying glass on the margin", "a name crossed out of the register" },
    exclamacao = { "Nobody leaves this room!", "A clue!", "That was planted!", "Read the footnote!" },
    lugar = { "in a records room", "in a foggy alley", "behind a curtain", "at a crime scene", "in a police-station cellar" },
    coisa = { "a magnifying glass", "a notebook", "a fingerprint", "a key with no owner", "an index card" },
}
D.coroas = {
    gosto = { "banquet bread", "sealing wax", "cold stone", "goblet wine", "roast boar" },
    cheiro = { "a torch", "cold stone", "old tapestry", "a dungeon", "a tower library" },
    comparacao = { "a drawbridge going up", "a tower with one window", "a forgotten dungeon", "a tapestry hiding a door", "an empty suit of armour on watch" },
    exclamacao = { "Raise the drawbridge!", "To the battlements!", "There's a door behind the tapestry!", "Let the tournament begin!" },
    lugar = { "in a tower", "in a dungeon", "behind a tapestry", "on the battlements", "in a castle library" },
    coisa = { "a coat of arms", "a wax seal", "a castle key", "a goblet", "a suit of armour" },
}
D.caes = {
    gosto = { "dog biscuit", "a chewed bone", "bowl water", "fur", "a slobbery ball" },
    cheiro = { "wet dog", "a collar", "a buried bone", "the backyard", "fur on the rug" },
    comparacao = { "a bark over the wall", "a tail that can't keep a secret", "a nose sniffing at the cellar", "a guard dog asleep", "a pricked ear" },
    exclamacao = { "Woof. So indiscreet.", "Keep away from the books!", "Sit! Not me. The dog.", "Shoo, dog!" },
    lugar = { "in the backyard", "in a doghouse", "over the wall", "under the table", "in a kennel" },
    coisa = { "a collar", "a rubber bone", "a bowl", "a leash", "a chewed ball" },
}
D.medicos = {
    gosto = { "cough syrup", "a bitter pill", "ether", "iodine", "convalescent tea" },
    cheiro = { "ether", "iodine", "alcohol", "boiled sheets", "hospital soap" },
    comparacao = { "an illegible prescription", "a rising thermometer", "a night shift", "a filed medical record", "a cold stethoscope" },
    exclamacao = { "Breathe in!", "Bed rest!", "Read the whole leaflet!", "Call the doctor!" },
    lugar = { "in a ward", "in a consulting room", "on a stretcher", "in a waiting room", "in a hospital archive" },
    coisa = { "a stethoscope", "a doctor's bag", "a package leaflet", "a thermometer", "a medical record" },
}
D.fantasmas = {
    gosto = { "cold ash", "attic dust", "cold air", "cobweb", "a snuffed candle" },
    cheiro = { "a snuffed candle", "a shut attic", "old smoke", "mothballs", "an old house's mildew" },
    comparacao = { "a whisper in the cellar", "a page that turns on its own", "a door creaking on its own", "a portrait whose eyes follow you", "a cat nobody saw come in" },
    exclamacao = { "Who's there?", "Three knocks on the wall!", "Not a ghost. A memory.", "What a chill!" },
    lugar = { "in an abandoned mansion", "in the attic", "in a dark hallway", "behind a mirror", "on a creaking staircase" },
    coisa = { "a candlestick", "a rusty chain", "an old portrait", "a music box", "an old sheet" },
}
D.espaco = {
    gosto = { "tube food", "recycled air", "cold metal", "moon dust", "meteor dust" },
    cheiro = { "ozone", "burnt wiring", "rocket fuel", "capsule air", "stardust" },
    comparacao = { "a signal from far away", "a ship with no lights", "a station forgotten in orbit", "a nameless planet", "a star that has already gone out" },
    exclamacao = { "Countdown!", "Zero gravity!", "Earth calling!", "Keep the star chart safe!" },
    lugar = { "on a space station", "on the dark side of the moon", "in a capsule", "on Mars", "in a ship's hold" },
    coisa = { "a star chart", "an astronaut's helmet", "a shortwave radio", "a flying saucer", "a black box" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.clero = {
    gosto = { "convent bread", "missal paper", "candle wax", "monastery soup", "copyist's ink" },
    cheiro = { "sacristy wax", "parchment", "cloister stone", "a book of sermons", "a monastery library" },
    comparacao = { "a monk copying by candlelight", "a sermon nobody heard", "an empty pulpit", "a far-off bell", "a missal with a note in the margin" },
    exclamacao = { "Amen!", "Silence in the cloister!", "Keep the parchment safe!", "Ring the bell!" },
    lugar = { "in a monastery library", "in a cloister", "in a sacristy", "in a monk's cell", "behind the altar" },
    coisa = { "a missal", "a parchment", "a rosary", "a copyist's quill", "a book of sermons" },
}
D.revolucoes = {
    gosto = { "printing ink", "shared bread", "street smoke", "pamphlet paper", "small-hours coffee" },
    cheiro = { "fresh ink", "pamphlet paper", "smoke", "a crowded cellar", "a meeting candle" },
    comparacao = { "a press hidden in the cellar", "a pamphlet folded in the scarf", "a meeting by candlelight", "a whispered password", "a door with three knocks" },
    exclamacao = { "Put out the candle!", "Password?", "Pass it on!", "Nobody saw a thing!" },
    lugar = { "in a secret print shop", "in a meeting cellar", "behind a bookcase", "on a barricade", "in a back-room tavern" },
    coisa = { "a pamphlet", "a printing press", "a lead type", "a password in pencil", "a bundle of sheets" },
}
D.escolas = {
    gosto = { "chalk", "a chewed pencil", "school lunch", "foolscap paper", "fountain-pen ink" },
    cheiro = { "chalk", "an old exercise book", "a school library", "floor wax", "a used primer" },
    comparacao = { "a lesson learned by heart", "an index copied by hand", "a test hidden in a desk", "a footnote nobody read", "a badly wiped blackboard" },
    exclamacao = { "Present!", "Learn this by heart!", "Quiet in class!", "Read the index first!" },
    lugar = { "in a classroom", "in a school library", "at the back desk", "in a boarding-school dormitory", "behind the blackboard" },
    coisa = { "a primer", "an exercise book", "a ruler", "a blackboard eraser", "a school dictionary" },
}
D.jardins = {
    gosto = { "mint", "wet earth", "dew", "a petal", "fruit off the tree" },
    cheiro = { "watered soil", "roses", "jasmine", "tea leaves", "cut grass" },
    comparacao = { "a flowerbed with a tin buried in it", "a garden wall with a loose brick", "a rosebush guarding the door", "a forgotten watering can", "a hedge too tall to see over" },
    exclamacao = { "Mind the flowerbed!", "Nobody digs here!", "What a bloom!", "Watch the bee!" },
    lugar = { "behind the hedge", "in a greenhouse", "under a rosebush", "on a garden bench", "in a walled orchard" },
    coisa = { "a watering can", "a clay pot", "a gardener's trowel", "a buried tin", "a saved seed" },
}
D.cavalos = {
    gosto = { "hay", "oats", "a sugar lump", "an apple", "road dust" },
    cheiro = { "the stables", "harness leather", "hay", "straw", "a sweaty horse" },
    comparacao = { "a gallop at night with no lantern", "a cart with a false bottom", "a neigh in the dark", "a horseshoe on stone", "a saddlebag full of paper" },
    exclamacao = { "Giddy-up!", "Whoa!", "At a gallop!", "Nobody follows us!" },
    lugar = { "in the stables", "on horseback", "in a barn", "in a stall", "on a dirt road" },
    coisa = { "a horseshoe", "a saddlebag", "a rein", "a saddle", "a cart lantern" },
}
D.gatos = {
    gosto = { "stolen fish", "warm milk", "fur", "cold ash", "chewed paper" },
    cheiro = { "fur", "soot", "a cellar cushion", "an old ball of yarn", "fish" },
    comparacao = { "a cat leaving the cellar with a page in its mouth", "a purr in the dark", "a row of cats reciting", "a whisker that knows the way", "a single eye shining" },
    exclamacao = { "Meow!", "Psst, cats!", "Each one its own page!", "Nobody searches a cat!" },
    lugar = { "in a warm cellar", "on top of the bookcase", "behind the bricks", "in a sunny window", "on someone's lap" },
    coisa = { "a ball of yarn", "a bell with no clapper", "a folded page", "a saucer of milk", "an old scarf" },
}
D.ilhas = {
    gosto = { "coconut water", "fish on the embers", "rainwater", "crab", "salt" },
    cheiro = { "hot sand", "a beach fire", "seaweed", "raft timber", "palm trees" },
    comparacao = { "a message in a bottle", "a hiding place only the tide knows", "a turtle climbing the beach", "a fire lit for nobody", "a ship that doesn't stop" },
    exclamacao = { "A sail on the horizon!", "Put out the fire!", "Land ho!", "Hide the raft!" },
    lugar = { "on a desert island", "in a beach cave", "on a reef", "in a castaway's hut", "up a palm tree" },
    coisa = { "a message in a bottle", "a raft", "a castaway's diary", "a broken spyglass", "a buried biscuit tin" },
}
D.expedicoes = {
    gosto = { "melted snow", "hardtack", "canteen tea", "tinned meat", "sand" },
    cheiro = { "tent canvas", "ice", "kerosene", "camel", "dry wind" },
    comparacao = { "a map with blank spaces", "a caravan on the horizon", "an expedition diary missing its last pages", "a sledge on the snow", "a flag on the summit" },
    exclamacao = { "Onward!", "Write it in the diary!", "Water ahead!", "Nobody has come this far!" },
    lugar = { "in a tent on the ice", "at an oasis", "in a caravan", "at base camp", "on top of a glacier" },
    coisa = { "an expedition diary", "a compass", "an unfinished map", "a sledge", "a kerosene lantern" },
}
D.robos = {
    gosto = { "machine oil", "rust", "cold metal", "a battery", "a spark" },
    cheiro = { "oil", "a burnt circuit", "ozone", "a hot gear", "workshop dust" },
    comparacao = { "an automaton that learned a whole book by heart", "a creaking gear", "a light blinking in its chest", "a tin voice", "a memory that won't erase" },
    exclamacao = { "Beep-boop!", "Error! Error!", "Switch it off!", "Remember this!" },
    lugar = { "in a workshop", "in a laboratory", "on an assembly line", "inside a box of parts", "in a factory cellar" },
    coisa = { "a gear", "a winding key", "a punched card", "a circuit board", "a loose screw" },
}
D.prisoes = {
    gosto = { "stale bread", "thin soup", "mug water", "rust off the bars", "mould" },
    cheiro = { "damp stone", "old straw", "rust", "a cell candle", "paper hidden in a mattress" },
    comparacao = { "a book hidden in a mattress", "marks on the wall counting the days", "a key turning in the lock", "a note passed through the bars", "a tunnel dug with a spoon" },
    exclamacao = { "Silence in the cell!", "Hide the book!", "Rounds!", "Pass it through the bars!" },
    lugar = { "in a cell", "in a dungeon", "behind bars", "in a prison yard", "in an escape tunnel" },
    coisa = { "a bunch of keys", "a tin mug", "a folded note", "a chain", "a bent spoon" },
}
D.monstros = {
    gosto = { "sulphur", "smoke", "a gnawed bone", "slime", "a scale" },
    cheiro = { "sulphur", "a lair", "swamp slime", "smoke", "a beast's breath" },
    comparacao = { "a shadow far too big in the cellar", "a roar behind the wall", "a claw scratching at the door", "a huge eye in the dark", "a monster that guards something too" },
    exclamacao = { "Run!", "Don't wake it!", "What is that thing?!", "Stay behind me!" },
    lugar = { "in a lair", "in a cave", "at the back of the cellar", "behind a false wall", "under the bridge" },
    coisa = { "a scale", "a huge tooth", "a dragon's egg", "a claw", "a giant footprint" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.livros = {
    gosto = { "printing ink", "spine glue", "errata paper", "index dust", "title-page paper" },
    cheiro = { "fresh ink", "stored paper", "a second-hand bookshop", "binding glue", "a drawer of manuscripts" },
    comparacao = { "a footnote that saves the book", "an index learned by heart", "the printer's page", "an erratum pasted at the end", "a manuscript with scribbled margins" },
    exclamacao = { "Read the errata!", "Keep the index!", "First edition!", "This one I save!" },
    lugar = { "in a print shop", "in a second-hand bookshop", "behind a bookcase", "in a drawer of drafts", "in a publisher's cellar" },
    coisa = { "an index", "an erratum slip", "a first edition", "a lead type", "a manuscript" },
}
D.musica = {
    gosto = { "violin rosin", "a honey sweet", "sheet-music paper", "lukewarm tea", "piano wood" },
    cheiro = { "rosin", "old sheet music", "piano felt", "theatre velvet", "a concert candle" },
    comparacao = { "a song that keeps a whole book", "a piano playing upstairs", "a score hidden inside another", "a whistled password", "a note that keeps repeating" },
    exclamacao = { "Encore!", "Softly!", "Learn the tune!", "Hush, it's starting!" },
    lugar = { "in a theatre box", "behind the piano", "in an orchestra pit", "in a cellar with a violin", "in a bandstand" },
    coisa = { "a score", "a tuning fork", "a music box", "a violin missing a string", "a metronome" },
}
D.sonhos = {
    gosto = { "warm milk", "cloud", "cold ash", "pillow", "mist" },
    cheiro = { "clean sheets", "dream smoke", "small-hours rain", "warm wool", "cool night air" },
    comparacao = { "a dream of the old cellar", "a page that changes when you look again", "a staircase that never ends", "an old cat that only shows up in sleep", "a door that turns into another" },
    exclamacao = { "Wake up!", "It was only a dream!", "What a nightmare!", "Five more minutes!" },
    lugar = { "under the covers", "in a cellar that no longer exists", "in an endless hallway", "between sleep and waking", "deep in the cushion" },
    coisa = { "a cushion", "a snuffed candle", "a dream diary", "a stray feather", "a ball of yarn" },
}
D.velhice = {
    gosto = { "fennel tea", "biscuits from a tin", "warm milk", "chicken broth", "a peppermint" },
    cheiro = { "mothballs", "a stored shawl", "old smoke", "a chest of drawers", "ointment" },
    comparacao = { "a story told for the tenth time", "a creaking rocking chair", "a white whisker", "a rule only the old ones remember", "a grandfather clock" },
    exclamacao = { "In my day…", "Oh, my back!", "Speak up!", "Have I told this one?" },
    lugar = { "in a rocking chair", "by the fire", "in a care home", "on a porch", "in the warmest corner of the cellar" },
    coisa = { "a walking stick", "a pair of glasses", "a knitted shawl", "a photo album", "a worn cushion" },
}
D.duplos = {
    gosto = { "face powder", "false-moustache glue", "mask wax", "forged letter paper", "fake stamp ink" },
    cheiro = { "a stored wig", "a dressing room", "disguise paint", "borrowed perfume", "a fogged mirror" },
    comparacao = { "one cat going in and another coming out", "two identical portraits", "a forged signature", "a mirror that blinks first", "a disguise as an ordinary cat" },
    exclamacao = { "It wasn't me!", "Which one is real?", "Take off the mask!", "Who saw me go in?" },
    lugar = { "behind a mirror", "in a dressing room", "at a masked ball", "on the other side of the glass", "in a room with two portraits" },
    coisa = { "a mask", "a false moustache", "a cracked mirror", "a forged paper", "a swapped scarf" },
}
D.viagem_tempo = {
    gosto = { "rusty gears", "century dust", "watch metal", "ash from another time", "electricity" },
    cheiro = { "clock oil", "ozone", "calendar paper", "century dust", "hot metal" },
    comparacao = { "a clock running backwards", "a book not yet written", "a calendar with no year", "a page from a century that hasn't come", "a trembling clock hand" },
    exclamacao = { "What year is it?", "Go back before the fire!", "I'm too late!", "The future isn't like that!" },
    lugar = { "in a clock tower", "inside a time machine", "in the wrong century", "between yesterday and tomorrow", "in a cellar from before the fire" },
    coisa = { "a pocket watch", "a torn-off calendar", "a lever", "a chronometer", "tomorrow's newspaper" },
}
D.sobrenatural = {
    gosto = { "black-candle wax", "tea leaves", "incense", "still air", "coarse salt" },
    cheiro = { "incense", "a burnt candle", "an old deck of cards", "velvet", "coarse salt at the door" },
    comparacao = { "a table that moves because someone pushed it", "a cloudy crystal ball", "a swinging pendulum", "a card drawn upside down", "a shiver that warns you first" },
    exclamacao = { "It's only a draught!", "Who knocked on the table?", "I felt it!", "Don't look back!" },
    lugar = { "at a séance in half-light", "in a fortune-teller's tent", "around a round table", "in an occultist's study", "inside a circle of salt" },
    coisa = { "a crystal ball", "a deck of cards", "a pendulum", "a black candle", "an amulet" },
}
D.classes = {
    gosto = { "stale bread", "charity soup", "champagne", "potato peel", "watered milk" },
    cheiro = { "tenement soup", "expensive perfume", "chimney smoke", "second-hand clothes", "a mansion library" },
    comparacao = { "a mansion library nobody reads", "a book shared by three neighbours", "a pocket with a hole", "alms of a single page", "a mansion seen from the gutter" },
    exclamacao = { "Spare a coin!", "What useless luxury!", "Books have no owners!", "Nothing left!" },
    lugar = { "in a tenement", "in a mansion", "on the servants' stairs", "in a pawnshop", "in a boarding-house attic" },
    coisa = { "an outstretched hat", "a coin with a hole", "a chandelier", "a pawn ticket", "a mended shoe" },
}
D.heranca = {
    gosto = { "orphanage porridge", "testament sealing wax", "shared bread", "notary paper", "a saved sweet" },
    cheiro = { "notary paper", "an old suitcase", "a kept portrait", "an orphanage dormitory", "signature ink" },
    comparacao = { "a page inherited from an old cat", "a will read aloud", "a basket left on the doorstep", "a name pencilled on a suitcase", "a letter sealed until you grow up" },
    exclamacao = { "Who inherits?", "Open the will!", "Now it's yours!", "I have nobody!" },
    lugar = { "in an orphanage", "at a notary's", "in a relative's attic", "on a church doorstep", "in a cellar where the cats meet" },
    coisa = { "a will", "a locket", "an inherited key", "a sealed letter", "an inherited scarf" },
}
D.matrimonio = {
    gosto = { "day-old wedding cake", "cold tea", "wedding wine", "burnt toast", "a forgotten chocolate" },
    cheiro = { "wilted orange blossom", "a stored veil", "a perfume that isn't from this house", "dinner going cold", "a hidden letter" },
    comparacao = { "a letter hidden in a coat pocket", "a silence at dinner", "a ring taken off", "a crooked wedding portrait", "a locked drawer in the bedroom" },
    exclamacao = { "I do!", "Whose letter is this?", "Silver anniversary!", "I saw everything. I won't tell." },
    lugar = { "at an altar", "in a silent dining room", "in a guest room", "at a registry office", "under the couple's bed" },
    coisa = { "a wedding ring", "a veil", "a hidden letter", "a wedding album", "a locked drawer" },
}
D.ruinas = {
    gosto = { "tomb dust", "sand", "ancient stone", "papyrus", "resin" },
    cheiro = { "a sealed tomb", "papyrus", "hot stone", "a windowless museum", "a buried library" },
    comparacao = { "an inscription nobody can read any more", "a library under the sand", "a fallen column", "a door sealed for three thousand years", "a stone cat guarding the entrance" },
    exclamacao = { "An inscription!", "Don't touch the sarcophagus!", "Someone remembered this!", "What a curse!" },
    lugar = { "in a pyramid", "in a tomb", "in a ruined temple", "at a dig", "in a buried library" },
    coisa = { "a papyrus", "a scarab", "a stone cat", "a sarcophagus", "a broken tablet" },
}
D.exilio = {
    gosto = { "bread from another country", "ship's coffee", "harbour water", "remembered home cooking", "salt" },
    cheiro = { "a cardboard suitcase", "a ship's hold", "a passport stamp", "earth from far away", "sea air" },
    comparacao = { "a suitcase with a book at the bottom", "a letter that takes two months", "a name misspelled at customs", "a song from home nobody here knows", "a ship's hold full of people and books" },
    exclamacao = { "Never again!", "Hide the book in the suitcase!", "Papers, please!", "One day I'll go back!" },
    lugar = { "at a harbour", "in steerage", "at customs", "in an immigrants' boarding house", "across the ocean" },
    coisa = { "a passport", "a cardboard suitcase", "a letter from home", "a creased photograph", "a handful of earth in a handkerchief" },
}

return D
