--[[--
Vocabulário de cada tema (inglês, Silverfish): mesmos seis tipos de dominios_pt.lua.
  gosto       after "tastes of" / "taste of":  "salt"
  cheiro      after "smells of":               "sea air"
  comparacao  after "like":                    "a breaking wave"
  exclamacao  on its own:                      "Land ho!"
  lugar       with its preposition:            "on the deck"
  coisa       with its article:                "an anchor"
_causa: o mau humor com motivo real do livro ({evento} já vem com "that").
Never describe the reader with a gendered word.
]]

local D = {}

D.morte = {
    gosto = { "a snuffed candle", "wet earth", "a wilted flower", "ash", "cold funeral tea" },
    cheiro = { "chrysanthemums", "burnt candles", "freshly dug earth", "mothballs", "funeral lilies" },
    comparacao = { "a funeral bell", "a candle burning down", "a portrait with a black ribbon", "a letter nobody will read", "a stopped clock" },
    exclamacao = { "Rest in peace!", "God rest them!", "Oh, the mourning!", "Heavens!" },
    lugar = { "in a graveyard", "behind a coffin", "in an empty chapel", "at a wake", "under a headstone" },
    coisa = { "a funeral wreath", "a black veil", "a paper coffin", "a nameless headstone", "a stopped clock" },
}
D.amor = {
    gosto = { "chocolates", "a perfumed letter", "strawberries", "a stolen kiss", "honey" },
    cheiro = { "roses", "a perfumed letter", "lavender", "orange blossom", "face powder" },
    comparacao = { "a folded note", "a sigh on a balcony", "a heart drawn in the margin", "a waltz", "a pair of forgotten gloves" },
    exclamacao = { "Oh, love!", "How romantic!", "Sigh!", "Be still, my heart!" },
    lugar = { "on a moonlit balcony", "at a ball", "under a window", "in a rose garden", "on a park bench" },
    coisa = { "a love letter", "a ring", "a dried rose", "an embroidered handkerchief", "a portrait in a locket" },
}
D.guerra = {
    gosto = { "gunpowder", "rust", "army rations", "smoke", "trench mud" },
    cheiro = { "gunpowder", "smoke", "boot leather", "mud", "hot metal" },
    comparacao = { "a marching drum", "a stray bullet", "a torn map", "a cannon", "a wet trench" },
    exclamacao = { "To arms!", "Fire!", "Retreat!", "Attention!" },
    lugar = { "in a trench", "on the battlefield", "behind a barricade", "in the barracks", "on the front line" },
    coisa = { "a medal", "a dented helmet", "a bayonet", "a torn flag", "a battle map" },
}
D.mar = {
    gosto = { "salt", "sea spray", "coconut water", "dried fish", "seaweed" },
    cheiro = { "sea air", "salt", "wet rope", "seaweed", "ship's timber" },
    comparacao = { "a breaking wave", "a ship in a storm", "an anchor", "low tide", "a lit lighthouse" },
    exclamacao = { "Land ho!", "Man overboard!", "High tide!", "By Neptune's beard!" },
    lugar = { "on the deck", "on a desert island", "in a ship's hold", "in a lighthouse", "at the bottom of the sea" },
    coisa = { "an anchor", "a message in a bottle", "a compass", "a seashell", "a treasure map" },
}
D.fe = {
    gosto = { "communion wafers", "holy water", "monastery bread", "incense", "altar wine" },
    cheiro = { "incense", "church candles", "confessional wood", "beeswax", "myrrh" },
    comparacao = { "a church bell", "a whispered prayer", "a stained-glass window", "a procession", "a worn rosary" },
    exclamacao = { "Lord have mercy!", "Hallelujah!", "Amen!", "Good heavens!" },
    lugar = { "in an empty church", "in a monastery", "in a confessional", "at an altar", "in a roadside chapel" },
    coisa = { "a rosary", "a votive candle", "a holy card", "a worn Bible", "a crucifix" },
}
D.dinheiro = {
    gosto = { "coins", "old banknotes", "gold", "a locked safe", "interest" },
    cheiro = { "new banknotes", "a locked safe", "wallet leather", "bank ink", "metal" },
    comparacao = { "a locked safe", "a debt", "a counterfeit coin", "a bank statement", "a disputed inheritance" },
    exclamacao = { "What a fortune!", "Gold!", "Bankrupt!", "Not a penny!" },
    lugar = { "in a bank", "behind a counter", "in a vault", "in a pawnshop", "in a solicitor's office" },
    coisa = { "a gold coin", "a will", "a promissory note", "a safe", "a ledger" },
}
D.loucura = {
    gosto = { "bitter medicine", "chamomile tea", "chalk", "mirrors", "wallpaper" },
    cheiro = { "ether", "a locked attic", "old wallpaper", "medicine", "a midnight candle" },
    comparacao = { "laughter in the hallway", "a cracked mirror", "a clock running backwards", "an endless staircase", "a voice in the attic" },
    exclamacao = { "I've gone mad!", "What delirium!", "Ha!", "Help, the walls are talking!" },
    lugar = { "in a locked attic", "in an endless hallway", "in an asylum", "behind the wallpaper", "inside a mirror" },
    coisa = { "a cracked mirror", "a straitjacket", "a scribbled diary", "a key with no door", "some yellow wallpaper" },
}
D.tempo = {
    gosto = { "dust", "rust", "stale bread", "cold tea", "yesterday's cake" },
    cheiro = { "dust", "an old clock", "a photo album", "the attic", "yellowed paper" },
    comparacao = { "an hourglass", "sand running out", "a torn-off calendar", "a slow clock hand", "a faded portrait" },
    exclamacao = { "Tick-tock!", "It's late!", "Ah, the years!", "What time is it?" },
    lugar = { "in a clock tower", "in a dusty attic", "in a photo album", "at an old station", "in the last century" },
    coisa = { "a pocket watch", "an hourglass", "an old calendar", "a faded portrait", "a burnt-down candle" },
}
D.cidade = {
    gosto = { "soot", "corner-shop coffee", "asphalt", "street-market pastries", "tram smoke" },
    cheiro = { "soot", "rain on asphalt", "bakery coffee", "wet newspaper", "factory smoke" },
    comparacao = { "a crowded tram", "a busy street corner", "a lit lamppost", "a packed square", "a noisy tenement" },
    exclamacao = { "What a racket!", "Mind the tram!", "Extra! Extra!", "What a crowd!" },
    lugar = { "on a street corner", "in a tenement", "in a packed square", "on a tram", "on a cobbled street" },
    coisa = { "a crumpled newspaper", "a tram ticket", "an umbrella", "a lamppost", "a forgotten hat" },
}
D.natureza = {
    gosto = { "leaves", "dew", "grass", "fruit off the tree", "earth" },
    cheiro = { "the woods", "rain on soil", "wildflowers", "eucalyptus", "hay" },
    comparacao = { "a branch in the wind", "a running river", "an old tree", "a field in bloom", "a wooden fence" },
    exclamacao = { "So green!", "Look at the river!", "Ah, the countryside!", "Smell the rain!" },
    lugar = { "deep in the woods", "on a riverbank", "under a tree", "in a wheat field", "in a clearing" },
    coisa = { "a dry leaf", "a twig", "a river stone", "a nest", "a pressed flower" },
}
D.comida = {
    gosto = { "cornbread", "warm bread", "jam", "butter", "milky coffee" },
    cheiro = { "bread fresh from the oven", "coffee", "cinnamon", "soup", "cake" },
    comparacao = { "a banquet", "a wobbling pudding", "a pot on the stove", "a rising cake", "a Sunday table" },
    exclamacao = { "I'm starving!", "Delicious!", "Dinner's served!", "What a feast!" },
    lugar = { "in a kitchen", "at a dinner table", "in a bakery", "in a pantry", "at a picnic" },
    coisa = { "a wooden spoon", "a pudding", "a bread basket", "a chipped teacup", "a recipe book" },
}
D.familia = {
    gosto = { "Sunday lunch", "grandma's cake", "afternoon tea", "home-made bread", "fruit preserves" },
    cheiro = { "grandma's house", "laundry on the line", "Sunday lunch", "an old wardrobe", "old-fashioned soap" },
    comparacao = { "a full dinner table", "a family portrait", "a quarrel at supper", "a house with many rooms", "a divided inheritance" },
    exclamacao = { "Oh, family!", "What relatives!", "Mother!", "Everyone to the table!" },
    lugar = { "in the dining room", "at grandmother's house", "in a nursery", "at Christmas dinner", "in a big old house" },
    coisa = { "a family album", "a will", "an embroidered tablecloth", "an oval portrait", "a patchwork quilt" },
}
D.infancia = {
    gosto = { "jelly beans", "candyfloss", "chocolate milk", "lollipops", "porridge" },
    cheiro = { "crayons", "play dough", "baby powder", "coloured pencils", "sweets" },
    comparacao = { "a spinning top", "a kite in the sky", "a swing", "a nursery rhyme", "a baby tooth" },
    exclamacao = { "Yay!", "Tag, you're it!", "Once upon a time!", "Hide and seek!" },
    lugar = { "on a swing", "in a tree house", "in the back garden", "in a classroom", "under the bed" },
    coisa = { "a spinning top", "a doll", "a handwriting exercise book", "a marble", "a teddy bear" },
}
D.politica = {
    gosto = { "an old speech", "newspaper ink", "empty promises", "office coffee", "stamped paper" },
    cheiro = { "cigars", "newspaper ink", "a stuffy office", "stamped paper", "palace floor wax" },
    comparacao = { "an endless speech", "a close election", "a decree", "a plot in the corridor", "a rubber stamp" },
    exclamacao = { "Order!", "Long live the republic!", "Down with the king!", "A coup!" },
    lugar = { "in parliament", "in a palace", "at a rally", "in a closed office", "at an assembly" },
    coisa = { "a decree", "a ballot", "a rubber stamp", "a crumpled speech", "a sash of office" },
}
D.ciencia = {
    gosto = { "blackboard chalk", "ether", "lab metal", "formula ink", "lens dust" },
    cheiro = { "a laboratory", "ether", "alcohol", "ozone", "burnt wire" },
    comparacao = { "an experiment gone wrong", "a test tube", "a microscope", "a long formula", "an electric spark" },
    exclamacao = { "Eureka!", "Hypothesis!", "What a discovery!", "For science!" },
    lugar = { "in a laboratory", "in an observatory", "behind a microscope", "in a physics class", "inside a strange machine" },
    coisa = { "a test tube", "a lens", "a notebook of formulas", "a cogwheel", "a telescope" },
}
D.solidao = {
    gosto = { "cold tea", "bread for one", "silence", "coffee for one", "thin soup" },
    cheiro = { "a closed room", "rain on the window", "an empty house", "stored sheets", "dust" },
    comparacao = { "an empty chair", "a lighthouse with no ships", "an unanswered letter", "an island", "an echo" },
    exclamacao = { "Anyone there?", "Nobody!", "Ah, silence.", "Hello?" },
    lugar = { "in an empty room", "on an island", "in a lighthouse", "in a house with nobody in it", "at a deserted station" },
    coisa = { "an empty chair", "a single cup", "an unanswered letter", "a lonely umbrella", "a lit candle" },
}
D.arte = {
    gosto = { "oil paint", "varnish", "charcoal", "watercolour", "plaster" },
    cheiro = { "oil paint", "turpentine", "varnish", "a studio", "old sheet music" },
    comparacao = { "a crooked painting", "a symphony", "an unfinished sculpture", "a sonnet", "an empty stage" },
    exclamacao = { "Bravo!", "Encore!", "What a masterpiece!", "Muse, help me!" },
    lugar = { "in a studio", "in a theatre", "in a museum", "on a stage", "in a gallery" },
    coisa = { "a paintbrush", "a music score", "a plaster bust", "an empty frame", "a violin" },
}
D.animais = {
    gosto = { "hay", "bones", "kibble", "feathers", "fur" },
    cheiro = { "a stable", "wet dog", "hay", "a nest", "a burrow" },
    comparacao = { "a galloping horse", "an owl", "a cat on the roof", "a whale", "a loyal dog" },
    exclamacao = { "Woof!", "Meow!", "What a creature!", "Giddy up!" },
    lugar = { "in a stable", "in a burrow", "in a nest", "on horseback", "in a barn" },
    coisa = { "a horseshoe", "a feather", "a dog collar", "a nest", "a bone" },
}
D.noite = {
    gosto = { "dew", "warm milk", "moonlight", "candle wax", "midnight tea" },
    cheiro = { "night air", "a lit candle", "night jasmine", "bed sheets", "dew" },
    comparacao = { "a full moon", "an owl awake", "a candle burning down", "a starless sky", "a dark corridor" },
    exclamacao = { "Good night!", "Shh, it's past midnight!", "What a moon!", "Hush!" },
    lugar = { "under the moon", "on a dark street", "on a rooftop at midnight", "in a room with no light", "in a tower" },
    coisa = { "an oil lamp", "a candle", "a candlestick", "a nightcap", "a lantern" },
}
D.viagem = {
    gosto = { "road dust", "station coffee", "travel bread", "harbour salt", "train smoke" },
    cheiro = { "an old suitcase", "train smoke", "a dirt road", "saddle leather", "locomotive coal" },
    comparacao = { "a jolting carriage", "a whistling train", "a folded map", "a full suitcase", "an endless road" },
    exclamacao = { "Off we go!", "All aboard!", "Next stop!", "Hit the road!" },
    lugar = { "in a carriage", "on a night train", "at a coaching inn", "at a station", "on a dirt road" },
    coisa = { "a suitcase", "a train ticket", "a map", "a compass", "a passport" },
}
D.vinganca = {
    gosto = { "poison", "iron", "a dish served cold", "blood", "ash" },
    cheiro = { "gunpowder", "iron", "poison", "blood", "smoke" },
    comparacao = { "a blood oath", "a hidden blade", "a dish served cold", "an old debt", "a duel at dawn" },
    exclamacao = { "Revenge!", "He'll pay!", "An eye for an eye!", "I'll never forget!" },
    lugar = { "at a duel at dawn", "in a dungeon", "behind a curtain", "at a crossroads", "in a ruined castle" },
    coisa = { "a dagger", "a vial of poison", "a thrown-down glove", "an anonymous letter", "a list of names" },
}
D.liberdade = {
    gosto = { "wind", "fresh air", "shared bread", "stolen fruit", "rain" },
    cheiro = { "wind", "open fields", "the open sea", "rain", "the open road" },
    comparacao = { "a bird out of its cage", "an open door", "a shout", "a broken chain", "a horse set loose" },
    exclamacao = { "Freedom!", "Open the gates!", "Off with the chains!", "Fly!" },
    lugar = { "in open country", "out of the cage", "on top of a hill", "on an unmarked road", "on the open sea" },
    coisa = { "a key", "a broken chain", "an open cage", "a flag", "a kite" },
}
D.saber = {
    gosto = { "parchment", "quill ink", "library dust", "chalk", "study tea" },
    cheiro = { "a library", "parchment", "leather bindings", "quill ink", "a study candle" },
    comparacao = { "an encyclopedia", "a long lecture", "a footnote", "an open dictionary", "a whole library" },
    exclamacao = { "Sapere aude!", "Elementary!", "Such erudition!", "Quod erat demonstrandum!" },
    lugar = { "in a library", "at a university", "in a study", "in a monastery scriptorium", "at an academy" },
    coisa = { "a scroll", "a magnifying glass", "an inkwell", "a dictionary", "a globe" },
}
D.medo = {
    gosto = { "cold sweat", "a snuffed candle", "rust", "crypt dust", "cobwebs" },
    cheiro = { "the cellar", "mildew", "a snuffed candle", "a crypt", "damp earth" },
    comparacao = { "a creaking door", "a shadow in the hallway", "a howl", "a footstep in the dark", "a whisper behind the curtain" },
    exclamacao = { "Help!", "Who's there?", "Good grief!", "Eek, a ghost!" },
    lugar = { "in a dark cellar", "in a crypt", "in a haunted castle", "in an unlit hallway", "under the stairs" },
    coisa = { "a cobweb", "a rusty key", "a snuffed candlestick", "a portrait whose eyes follow you", "a coffin left ajar" },
}

-- Invented cause: a bad mood gets a real reason (the standout event of a recent chapter).
D._causa = {
    eventos = {
        morte = "that death", casamento = "that wedding", viagem = "that journey", carta = "that letter",
        tempestade = "that storm", doenca = "that fever", festa = "that party", briga = "that fight",
        fuga = "that escape", crime = "that crime",
    },
    jovem = {
        "I woke up glum. Must be {evento} in “{livro}”.",
        "I'm droopy today. I think it was {evento} in “{livro}”.",
        "I don't know why I'm like this. Or I do: {evento} in “{livro}”.",
        "I can't get it out of my head: {evento} in “{livro}”.",
    },
    velha = {
        "Bad mood. Must be {evento} in “{livro}”. I never recovered.",
        "I woke up sour. It's still {evento} in “{livro}”, I'm sure.",
        "If I'm unbearable, blame {evento} in “{livro}”.",
        "Don't ask me anything today. It's {evento} in “{livro}”, still.",
    },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.navios = {
    gosto = { "tar", "ship's biscuit", "barrel water", "coarse salt", "wet rope" },
    cheiro = { "tar", "wet canvas", "deck timber", "a damp hold", "sea air" },
    comparacao = { "a creaking mast", "a full sail", "a listing ship", "a ship's bell", "a dropping anchor" },
    exclamacao = { "Hoist the sails!", "All hands on deck!", "Hard to windward!", "Let go the anchor!" },
    lugar = { "on the quarterdeck", "in the crow's nest", "in the cargo hold", "in the forecastle", "in the captain's cabin" },
    coisa = { "a sailor's knot", "a ship's log", "a spyglass", "a ship's bell", "a compass rose" },
}
D.piratas = {
    gosto = { "rum", "gunpowder", "salt beef", "ship's lime", "a bitten coin" },
    cheiro = { "gunpowder", "spilled rum", "an old chest", "a mouldy map", "cannon smoke" },
    comparacao = { "a buried chest", "a swearing parrot", "a peg leg on deck", "a skull-and-crossbones flag", "an X on a map" },
    exclamacao = { "Prepare to board!", "Yo-ho-ho!", "Gold ahoy!", "Skull and crossbones!" },
    lugar = { "on a treasure island", "under a palm tree", "aboard a pirate ship", "in a smugglers' cave", "at the bottom of a chest" },
    coisa = { "a treasure map", "an eyepatch", "a doubloon", "a broken compass", "a bottle of rum" },
}
D.fronteira = {
    gosto = { "pot beans", "campfire coffee", "trail dust", "jerky", "canteen water" },
    cheiro = { "saddle leather", "campfire", "dust", "a sweaty horse", "gunpowder" },
    comparacao = { "a herd of cattle", "a late stagecoach", "a swinging saloon door", "a lasso in the air", "a howling coyote" },
    exclamacao = { "Yee-haw!", "Hands up!", "Head 'em up!", "Move along, stranger!" },
    lugar = { "in a saloon", "on the prairie", "in the corral", "on a stagecoach", "by a campfire" },
    coisa = { "a sheriff's star", "a worn saddle", "a wide-brimmed hat", "a spur", "a wanted poster" },
}
D.trens = {
    gosto = { "coal", "dining-car coffee", "soot", "a station sandwich", "rust" },
    cheiro = { "engine smoke", "coal", "rail grease", "a leather seat", "soot" },
    comparacao = { "a whistle on the bend", "a late train", "a rattling carriage", "an empty platform", "a puffing locomotive" },
    exclamacao = { "All aboard!", "Next stop!", "Choo-choo!", "Tickets, please!" },
    lugar = { "in a sleeping car", "on a platform", "in a tunnel", "in the engine cab", "at a country station" },
    coisa = { "a punched ticket", "a station clock", "a leather suitcase", "a whistle", "a crumpled timetable" },
}
D.detetives = {
    gosto = { "stamp ink", "cold night-shift tea", "fingerprint powder", "station-house coffee", "case-file paper" },
    cheiro = { "street fog", "chalk dust", "a wet overcoat", "filing-room paper", "police-station floor wax" },
    comparacao = { "a footprint in the mud", "a magnifying glass on the desk", "a broken alibi", "a door locked from inside", "a sweating suspect" },
    exclamacao = { "Case closed!", "A clue!", "Nobody leaves this room!", "The culprit is among us!" },
    lugar = { "at a police station", "at the crime scene", "behind a curtain", "in a foggy alley", "in an interrogation room" },
    coisa = { "a magnifying glass", "a notebook", "a fingerprint", "a key with no owner", "a police sketch" },
}
D.coroas = {
    gosto = { "wine from a silver goblet", "banquet bread", "sealing wax", "roast boar", "armour iron" },
    cheiro = { "cold stone", "a burning torch", "old tapestry", "the royal stables", "chapel incense" },
    comparacao = { "a drawbridge coming down", "a trumpet on the turret", "a banner in the wind", "a noonday tournament", "an empty suit of armour in the hall" },
    exclamacao = { "Open the gates!", "Long live the crown!", "To arms!", "Let the tournament begin!" },
    lugar = { "in a tower", "in the throne room", "in a dungeon", "on the battlements", "behind a tapestry" },
    coisa = { "a coat of arms", "a wax seal", "a crown", "a goblet", "a castle key" },
}
D.caes = {
    gosto = { "dog biscuit", "a bone", "a lick", "fur", "a slobbery ball" },
    cheiro = { "wet dog", "a leather collar", "a buried bone", "fur on the sofa", "garden dirt" },
    comparacao = { "a wagging tail", "a bark at the gate", "a nose at the window", "a dog waiting at the door", "a pricked ear" },
    exclamacao = { "Sit!", "Fetch!", "Who's a good dog?", "Woof!" },
    lugar = { "in a doghouse", "in the backyard", "under the table", "on the doormat", "in a kennel" },
    coisa = { "a collar", "a rubber bone", "a water bowl", "a leash", "a chewed ball" },
}
D.medicos = {
    gosto = { "cough syrup", "a bitter pill", "ether", "surgical spirit", "convalescent tea" },
    cheiro = { "ether", "iodine", "boiled sheets", "hospital soap", "rubbing alcohol" },
    comparacao = { "a cold stethoscope", "an illegible prescription", "a hospital ward", "a rising thermometer", "a night shift" },
    exclamacao = { "Breathe in!", "Say ah!", "Bed rest!", "Call the doctor!" },
    lugar = { "in a ward", "in a consulting room", "in an operating theatre", "on a stretcher", "in a waiting room" },
    coisa = { "a stethoscope", "a doctor's bag", "a syringe", "a thermometer", "a prescription" },
}
D.fantasmas = {
    gosto = { "candle wax", "attic dust", "cold air", "cobweb", "forgotten tea" },
    cheiro = { "a snuffed candle", "a shut attic", "graveyard flowers", "mothballs", "an old house's mildew" },
    comparacao = { "a dragging chain", "a floating sheet", "a door creaking on its own", "a whisper in the hallway", "a portrait whose eyes follow you" },
    exclamacao = { "Boo!", "Who's there?", "Three knocks!", "What a chill!" },
    lugar = { "in an abandoned mansion", "in the attic", "in a dark hallway", "behind a mirror", "on a creaking staircase" },
    coisa = { "a candlestick", "an old sheet", "a rusty chain", "an old portrait", "a music box" },
}
D.espaco = {
    gosto = { "tube food", "meteor dust", "recycled air", "moon dust", "cold metal" },
    cheiro = { "ozone", "burnt wiring", "capsule air", "rocket fuel", "stardust" },
    comparacao = { "a shooting star", "a rocket lifting off", "a ship in orbit", "a nameless planet", "a signal from far away" },
    exclamacao = { "Ignition!", "Zero gravity!", "Beep-beep!", "Earth calling!" },
    lugar = { "on a space station", "on Mars", "in the asteroid belt", "in a capsule", "on the dark side of the moon" },
    coisa = { "an astronaut's helmet", "a flying saucer", "a flag on the moon", "a shortwave radio", "a star chart" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.clero = {
    gosto = { "convent bread", "nun's tea", "missal paper", "convent sweets", "monastery soup" },
    cheiro = { "sacristy wax", "a stored cassock", "a church pew", "a book of sermons", "cloister stone" },
    comparacao = { "a Sunday sermon", "a bell calling to mass", "an empty pulpit", "a queue for confession", "a choir of nuns" },
    exclamacao = { "Amen!", "What a sermon!", "Silence in church!", "Ring the bell!" },
    lugar = { "in a pulpit", "in a cloister", "in a sacristy", "in the church choir", "in a convent cell" },
    coisa = { "a missal", "a rosary", "a cassock", "a chapel bell", "a book of sermons" },
}
D.revolucoes = {
    gosto = { "barricade gunpowder", "rationed bread", "pamphlet ink", "street smoke", "tavern wine" },
    cheiro = { "gunpowder", "pamphlet paper", "barricade stone", "smoke", "a crowded tavern" },
    comparacao = { "a barricade on the corner", "a pamphlet passed hand to hand", "a singing crowd", "a bell ringing the alarm", "a torn flag" },
    exclamacao = { "To the barricades!", "Down with the tyrant!", "Freedom!", "The people are in the street!" },
    lugar = { "on a barricade", "in a conspirators' tavern", "in a crowded square", "in a secret print shop", "in a meeting cellar" },
    coisa = { "a pamphlet", "a torn flag", "a barricade of chairs", "a pasted poster", "a manifesto" },
}
D.escolas = {
    gosto = { "chalk", "school lunch", "a chewed pencil", "an eraser", "fountain-pen ink" },
    cheiro = { "chalk", "a new exercise book", "a lunchbox", "classroom floor wax", "foolscap paper" },
    comparacao = { "the break bell", "a surprise test", "a dictation on the blackboard", "a roll call", "a note passed under the desk" },
    exclamacao = { "Present!", "Quiet in class!", "Pop quiz!", "Break time!" },
    lugar = { "in a classroom", "in the playground", "at the back desk", "in a school library", "in a boarding-school dormitory" },
    coisa = { "an exercise book", "a primer", "a pencil case", "a ruler", "a report card" },
}
D.jardins = {
    gosto = { "a petal", "honey", "dew", "mint", "fruit off the tree" },
    cheiro = { "watered soil", "roses", "jasmine", "cut grass", "compost" },
    comparacao = { "a pruned rosebush", "a snail on the flowerbed", "a forgotten watering can", "a buzzing bee", "a neatly clipped hedge" },
    exclamacao = { "What a bloom!", "Mind the flowerbed!", "Rain on the roses!", "Look, a snail!" },
    lugar = { "in a flowerbed", "in a greenhouse", "under a rosebush", "on a garden bench", "in an orchard" },
    coisa = { "a watering can", "pruning shears", "a clay pot", "a seed", "a gardener's hat" },
}
D.cavalos = {
    gosto = { "oats", "a sugar lump", "hay", "an apple", "grass" },
    cheiro = { "the stables", "hay", "harness leather", "a sweaty horse", "straw" },
    comparacao = { "a gallop down the road", "a neigh in the dark", "a horseshoe on stone", "a mane in the wind", "a gangly foal" },
    exclamacao = { "Giddy-up!", "Whoa!", "Steady!", "At a gallop!" },
    lugar = { "in the stables", "on horseback", "at a stud farm", "in a stall", "on a racetrack" },
    coisa = { "a horseshoe", "a rein", "a stirrup", "a mane brush", "a sugar lump" },
}
D.gatos = {
    gosto = { "spilled milk", "stolen fish", "fur", "cat food", "cream" },
    cheiro = { "cat fur", "a litter box", "a ball of yarn", "a warm cushion", "fish" },
    comparacao = { "a slowly swishing tail", "a twitching whisker", "a purr too close", "a paw behind the book", "an eye shining in the dark" },
    exclamacao = { "Shh, the cat!", "Meow!", "Stay still, whiskers!", "Help, claws!" },
    lugar = { "on someone's lap", "on top of the bookcase", "on a cushion", "in a sunny window", "behind the sofa" },
    coisa = { "a ball of yarn", "a saucer of milk", "a collar bell", "a scratching post", "a toy mouse" },
}
D.ilhas = {
    gosto = { "coconut water", "fish roasted on embers", "crab", "breadfruit", "rainwater" },
    cheiro = { "hot sand", "a beach fire", "palm trees", "seaweed", "raft timber" },
    comparacao = { "a bottle washing ashore", "a castaway's fire", "a turtle climbing the beach", "a crooked palm", "a ship on the horizon" },
    exclamacao = { "Land ho!", "Help!", "A sail on the horizon!", "We're alone!" },
    lugar = { "on a desert island", "in a castaway's hut", "on a reef", "in a blue lagoon", "up a palm tree" },
    coisa = { "a raft", "a message in a bottle", "a castaway's diary", "a fishing net", "a broken spyglass" },
}
D.expedicoes = {
    gosto = { "melted snow", "hardtack", "canteen tea", "tinned meat", "sand" },
    cheiro = { "tent canvas", "ice", "lamp kerosene", "camel", "dry wind" },
    comparacao = { "a sledge on the snow", "a caravan on the horizon", "a flag planted on the summit", "a sandstorm", "a map with blank spaces" },
    exclamacao = { "Onward!", "We made the summit!", "Water ahead!", "Nobody has come this far!" },
    lugar = { "in a tent on the ice", "at an oasis", "on top of a glacier", "in a caravan", "at base camp" },
    coisa = { "a compass", "a sledge", "an expedition diary", "a flag", "an unfinished map" },
}
D.robos = {
    gosto = { "machine oil", "rust", "a battery", "metal", "a spark" },
    cheiro = { "oil", "a burnt circuit", "ozone", "a hot gear", "wire" },
    comparacao = { "a robot tightening a screw", "a creaking gear", "a light blinking in its chest", "a tin voice", "a wind-up automaton" },
    exclamacao = { "Beep-boop!", "Error! Error!", "Power on!", "I obey!" },
    lugar = { "in a robot factory", "in a workshop", "in a laboratory", "on an assembly line", "inside a box of parts" },
    coisa = { "a gear", "a loose screw", "a winding key", "a panel of buttons", "a circuit board" },
}
D.prisoes = {
    gosto = { "stale bread", "thin soup", "water from a tin mug", "rust off the bars", "mould" },
    cheiro = { "damp stone", "old straw", "rust", "a cell candle", "mould" },
    comparacao = { "a key turning in the lock", "marks on the wall counting the days", "a jailer making the rounds", "a creaking grille", "a tunnel dug with a spoon" },
    exclamacao = { "Silence in the cell!", "Escape!", "Set the prisoner free!", "Rounds!" },
    lugar = { "in a cell", "in a dungeon", "behind bars", "in a prison yard", "in an escape tunnel" },
    coisa = { "a bunch of keys", "handcuffs", "a chain", "a tin mug", "a bent spoon" },
}
D.monstros = {
    gosto = { "dragon smoke", "sulphur", "a gnawed bone", "slime", "a scale" },
    cheiro = { "sulphur", "a lair", "swamp slime", "smoke", "a beast's breath" },
    comparacao = { "a shadow far too big", "a roar in the cave", "a claw scratching at the door", "a huge eye in the dark", "a step that shakes the floor" },
    exclamacao = { "Run!", "What is that thing?!", "It's awake!", "Grrr!" },
    lugar = { "in a lair", "under the bed", "in a cave", "at the bottom of the lake", "behind the wardrobe" },
    coisa = { "a scale", "a huge tooth", "a dragon's egg", "a claw", "a giant footprint" },
}

-- niche obsessions, batch 1 (BRAIN-EXPANSION.md §28-§30; approved 27/11/2026)
D.livros = {
    gosto = { "draft paper", "inkwell ink", "binding glue", "proof paper", "a new spine" },
    cheiro = { "fresh ink", "stored paper", "a print shop", "an old bookshop", "binding glue" },
    comparacao = { "a manuscript in the author's hand", "a proof full of corrections", "a whole chapter crossed out", "a rubbed-out dedication", "a preface longer than the book" },
    exclamacao = { "What a manuscript!", "One more chapter!", "The end!", "Errata!" },
    lugar = { "in a print shop", "in a second-hand bookshop", "on a writer's desk", "in a drawer of drafts", "at a publisher's" },
    coisa = { "a manuscript", "a quill", "an inkwell", "a bundle of proofs", "a first edition" },
}
D.musica = {
    gosto = { "violin rosin", "a throat lozenge", "sheet-music paper", "tea with honey", "piano wood" },
    cheiro = { "rosin", "piano keys", "theatre velvet", "old sheet music", "ballroom floor wax" },
    comparacao = { "a wrong note", "a piano out of tune", "a waltz in the ballroom", "a snapping string", "applause at the end" },
    exclamacao = { "Bravo!", "Encore!", "A major!", "Hush, it's starting!" },
    lugar = { "in a theatre box", "behind the curtain", "in an orchestra pit", "on the piano stool", "in a bandstand" },
    coisa = { "a score", "a tuning fork", "a baton", "a music box", "a violin missing a string" },
}
D.sonhos = {
    gosto = { "cloud", "candyfloss", "warm milk", "pillow", "mist" },
    cheiro = { "clean sheets", "drawer lavender", "small-hours rain", "a feather pillow", "cool night air" },
    comparacao = { "a staircase that never ends", "a door that turns into another door", "a dream that comes back every night", "a fall with no floor", "a melting clock" },
    exclamacao = { "Wake up!", "It was only a dream!", "What a nightmare!", "Five more minutes!" },
    lugar = { "under the covers", "on a cloud", "in an endless hallway", "between sleep and waking", "deep in the pillow" },
    coisa = { "a pillow", "a night lamp", "a dream diary", "a dreamcatcher", "a stray feather" },
}
D.velhice = {
    gosto = { "fennel tea", "biscuits from a tin", "chicken broth", "shortbread", "a peppermint" },
    cheiro = { "mothballs", "lavender water", "a stored shawl", "a chest of drawers", "rheumatism ointment" },
    comparacao = { "a creaking rocking chair", "a photo album", "a story told for the fifth time", "glasses on the tip of the nose", "a grandfather clock" },
    exclamacao = { "In my day…", "Oh, my back!", "Speak up!", "Those were the days!" },
    lugar = { "in a rocking chair", "on the porch", "in a care home", "by the fire", "in a shut-up parlour" },
    coisa = { "a walking stick", "a pair of glasses", "a photo album", "a knitted shawl", "false teeth in a glass" },
}
D.duplos = {
    gosto = { "face powder", "false-moustache glue", "mirror water", "mask wax", "forged letter paper" },
    cheiro = { "face powder", "a stored wig", "disguise paint", "a dressing room", "borrowed perfume" },
    comparacao = { "a mirror that blinks first", "two identical portraits", "a forged signature", "a twin nobody knew about", "a disguise too perfect" },
    exclamacao = { "Which one is real?", "It's me! Or not.", "Take off the mask!", "What a likeness!" },
    lugar = { "behind a mirror", "in a dressing room", "at a masked ball", "in a room with two portraits", "on the other side of the glass" },
    coisa = { "a mask", "a false moustache", "a wig", "a cracked mirror", "a double portrait" },
}
D.viagem_tempo = {
    gosto = { "tomorrow's dust", "rusty gears", "next year's air", "watch metal", "electricity" },
    cheiro = { "clock oil", "ozone", "calendar paper", "century dust", "hot metal" },
    comparacao = { "a clock running backwards", "a calendar with no year", "a letter that arrived before it was written", "a trembling clock hand", "an anachronism on the page" },
    exclamacao = { "What year is it?", "I'm too early!", "Go back!", "The future isn't like that!" },
    lugar = { "inside a time machine", "in the wrong century", "in the year three thousand", "in a clock tower", "between yesterday and tomorrow" },
    coisa = { "a pocket watch", "a torn-off calendar", "a lever", "a chronometer", "tomorrow's newspaper" },
}
D.sobrenatural = {
    gosto = { "séance incense", "a black candle", "tea leaves", "melted wax", "still air" },
    cheiro = { "incense", "a burnt candle", "an old deck of cards", "curtain velvet", "coarse salt at the door" },
    comparacao = { "a table that moves by itself", "a cloudy crystal ball", "a swinging pendulum", "a card drawn upside down", "a shiver that warns you first" },
    exclamacao = { "Someone is here!", "The spirits answered!", "Don't look back!", "I felt it!" },
    lugar = { "at a séance in half-light", "in a fortune-teller's tent", "around a round table", "in an occultist's study", "inside a circle of salt" },
    coisa = { "a crystal ball", "a deck of cards", "a pendulum", "a black candle", "an amulet" },
}
D.classes = {
    gosto = { "stale bread", "caviar", "charity soup", "champagne", "potato peel" },
    cheiro = { "tenement soup", "expensive perfume", "chimney smoke", "carriage leather", "second-hand clothes" },
    comparacao = { "a beggar at the banquet door", "a crystal chandelier", "a pocket with a hole", "a coin split three ways", "a mansion seen from the gutter" },
    exclamacao = { "Spare a coin!", "What luxury!", "Nothing left!", "Butler!" },
    lugar = { "in a tenement", "in a mansion", "in the soup line", "in a carriage", "on the servants' stairs" },
    coisa = { "an outstretched hat", "a chandelier", "a coin with a hole", "a gilt calling card", "a mended shoe" },
}
D.heranca = {
    gosto = { "orphanage porridge", "testament sealing wax", "shared bread", "notary paper", "a saved sweet" },
    cheiro = { "notary paper", "an orphanage dormitory", "an old suitcase", "signature ink", "a kept portrait" },
    comparacao = { "a will read aloud", "a basket left on the doorstep", "a portrait of parents nobody knew", "a letter sealed until coming of age", "a name pencilled on a suitcase" },
    exclamacao = { "Who inherits?", "Open the will!", "I have nobody!", "A rich relative!" },
    lugar = { "in an orphanage", "at a notary's", "on a church doorstep", "in a relative's attic", "in the room where the will is read" },
    coisa = { "a will", "a locket with a portrait", "a suitcase with a name", "a sealed letter", "an inherited key" },
}
D.matrimonio = {
    gosto = { "day-old wedding cake", "cold breakfast tea", "a forgotten anniversary chocolate", "wedding wine", "burnt toast" },
    cheiro = { "wilted orange blossom", "a perfume that isn't from this house", "changed sheets", "a stored veil", "dinner going cold" },
    comparacao = { "a ring taken off", "a bed in two halves", "a silence at dinner", "a letter hidden in a coat pocket", "a crooked wedding portrait" },
    exclamacao = { "I do!", "Whose letter is this?", "Till death…", "Silver anniversary!" },
    lugar = { "at an altar", "in a silent dining room", "in a guest room", "at a registry office", "on a honeymoon" },
    coisa = { "a wedding ring", "a veil", "a wedding album", "a hidden letter", "a three-tier cake" },
}
D.ruinas = {
    gosto = { "tomb dust", "desert sand", "ancient stone", "papyrus", "mummy resin" },
    cheiro = { "a sealed tomb", "papyrus", "hot stone", "pyramid air", "a windowless museum" },
    comparacao = { "an inscription nobody can read", "a mummy standing in the museum", "a fallen column", "a city under the sand", "a door sealed for three thousand years" },
    exclamacao = { "An inscription!", "Don't touch the sarcophagus!", "We found it!", "What a curse!" },
    lugar = { "in a pyramid", "in a tomb", "in a ruined temple", "at a dig", "in a museum shut for the night" },
    coisa = { "a papyrus", "a scarab", "a sarcophagus", "an archaeologist's trowel", "a broken statuette" },
}
D.exilio = {
    gosto = { "bread from another country", "ship's coffee", "remembered home cooking", "harbour water", "the salt of tears" },
    cheiro = { "a cardboard suitcase", "an emigrant ship's hold", "a passport stamp", "clothes for another climate", "earth from far away" },
    comparacao = { "a suitcase tied with rope", "a letter that takes two months", "a name misspelled at customs", "a window onto the wrong sea", "a song from home nobody here knows" },
    exclamacao = { "Never again!", "How I miss it!", "Papers, please!", "One day I'll go back!" },
    lugar = { "at a harbour", "in steerage", "in an immigrants' boarding house", "at customs", "across the ocean" },
    coisa = { "a passport", "a cardboard suitcase", "a letter from home", "a creased photograph", "a handful of earth in a handkerchief" },
}

return D
