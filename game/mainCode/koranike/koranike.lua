function loadKoranike()
    Koranike = {} --kô rãni ké (what the eye says)
    Koranike.letters = {
        consonants = {'r', 'n', 'b', 'k', 't', 'v', 'p', 's', "'"},
        vowels = {'i', 'a', 'e', 'o', 'u', '&'} --last vocal would be a deeper sound than u, the symbol is a mix of o and !, wich cannot be writte in UTF-8, so i will refer to it using "!o" or &
    }
    Koranike.words = {
        {
            word = 'tuko',
            meaning = 'big',
            adjective = 'tuko',
        },
        {
            word = 'rani',
            meaning = 'eye',--used to be a placeholder name for sikorani
            noun = true,
        },
        {
            word = 'pani',
            meaning = 'face',
            noun = true,
        },
        {
            word = 'pano',
            meaning = 'mouth',
            noun = true,
        },
        {
            word = 'r&rani',--!o
            meaning = 'proto-eye',--a unique feature of rãnis, they have one major eye and two minor eyes, AKA, proto-eyes
            noun = true,
        },
        --{
        --    word = 'ko [NAME] ke',--not actually meant to be used in this project
        --    meaning = 'said by [NAME]',--it also means what (the) [NAME] says, like kô rãni ké, what  the eye says
        --},
        {
            word = 'kareti',
            meaning = 'act',--or action
            verb = true,
        },
        {
            word = 'atorati',
            meaning = 'protect',
            verb = true,
        },
        {
            word = 'boreti',
            meaning = 'attack',
            verb = true,
        },
        {
            word = 'raneti',
            meaning = 'look',--or looking
            verb = true,
        },
        {
            word = 'apo',
            meaning = 'equal',
        },
        {
            word = 'ite',
            meaning = 'me',--or i
            noun = true,
            subject = true,
            pronoun = true,
        },
        {
            word = 'rote',
            meaning = 'you',
            noun = true,
            subject = true,
            pronoun = true,
        },
        {
            word = 'na',
            meaning = 'in',--or inside
        },
        {
            word = 'nove',
            meaning = 'moon',
            noun = true,
        },
        {
            word = 'kiva',
            meaning = 'time',
            noun = true,
            subject = true,
        },
        {
            word = 'nebi',
            meaning = 'sea',
            noun = true,
            subject = true,
        },
        {
            word = 'evo',
            meaning = 'towards',--or at
        },
        {
            word = 'rano',
            meaning = 'life',
            noun = true,
            subject = true,
        },
        {
            word = 'ravi',
            meaning = 'death',
            noun = true,
            subject = true,
        },
        {
            word = 'sivo',
            meaning = 'plant',
            noun = true,
        },
        {
            word = 'nora',
            meaning = 'round',--or smooth
            adjective = 'nora',
        },
        {
            word = 'otu',
            meaning = 'void',
            noun = true,
            adjective = 'otu',
        },
        {
            word = 'ratu',
            meaning = 'mind',
            noun = true,
        },
        {
            word = 'ratutevo',
            meaning = 'thinking',
            verb = true,
        },
        {
            word = 'raka',
            meaning = 'transform',--transformation, transforming, etc
            verb = true,
        },
        {
            word = 'rare',
            meaning = 'defy',
            verb = true,
        },
        {
            word = 'rasi',
            meaning = 'restart',
            verb = true,
        },
        {
            word = 'sikareti',--si kãréti
            meaning = 'act of nature',
            noun = true,
        },
        {
            word = 'ri',
            meaning = 'correct',
            virtue = true,
        },
        {
            word = 'sisi',
            meaning = 'greetings',--hello
        },
        {
            word = 'kono',
            meaning = 'after',
        },
        {
            word = 'neri',
            meaning = 'water',
            noun = true,
        },
        {
            word = 'r&',--!o
            meaning = 'wrong',
            virtue = true,
        },
        {
            word = 'r&no',--!o
            meaning = 'no',
        },
        {
            word = 'resi',--!o
            meaning = 'yes',
        },
        {
            word = 'nerisi',
            meaning = 'rain',
            noun = true,
        },
        {
            word = 'ton&',--the second o is actually !o
            meaning = 'not',--negation, negative, anti
        },
        {
            word = 'tor&',
            meaning = 'almost',
        },
        {
            word = 'nere',
            meaning = 'wet',
            adjective = 'nere',
        },
        {
            word = 'tonere',
            meaning = 'dry',
            adjective = 'tonere',
        },
        {
            word = 'koni',
            meaning = 'up',
        },
        {
            word = 'tokoni',
            meaning = 'down',
        },
        {
            word = 'tokono',
            meaning = 'before',
        },
        {
            word = 'nopi',
            meaning = 'equip',--or equipment
            noun = true,
            verb = true,
        },
        {
            word = 'nope',
            meaning = 'item',
            noun = true,
        },
        {
            word = 'ritevo',
            meaning = 'wander',--wanderer
            verb = true,
        },
        {
            word = 'r&ko',--first o is actually !o
            meaning = 'small',
            adjective = 'r&ko',
        },
        {
            word = 'r&nite',--first o is actually !o
            meaning = 'they',--singular, i dont feel like implementing gender to this
            noun = true,
            subject = true,
            pronoun = true,
        },
        {
            word = 'sini',
            meaning = 'sorry',
        },
        {
            word = 'r&nitevo',--first o is actually !o
            meaning = 'they',--plural
            noun = true,
            subject = true,
            pronoun = true,
            plural = 'r&nitevo',
        },
        {
            word = 'atosi',
            meaning = 'nut',--or something with a hard shell
            noun = true,
        },
        {
            word = 'aporati',
            meaning = 'settlement',--country, village, outpost
            noun = true,
        },
        {
            word = 'vosi',
            meaning = 'machine',
            noun = true,
        },
        {
            word = 'nara',
            meaning = 'black',
            adjective = 'nara',
        },
        {
            word = 'vosireti',
            meaning = 'mechanist',--or mechanic, as in the profession
            noun = true,
        },
        {
            word = 'rateni',
            meaning = 'book',--or any type of equipment that can be written on
            noun = true,
        },
        {
            word = 'rateri',
            meaning = 'ink',
            noun = true,
        },
        {
            word = 'iteti',
            meaning = "i'm",
        },
        {
            word = 'pi',
            meaning = 'are',
            connective = true,
        },
        {
            word = 'bono',
            meaning = 'sharp',
            adjective = 'bono',
        },
        {
            word = 'vi',--ai generated as a test but i kinda liked it
            meaning = 'like',--as in "to enjoy"
            verb = true,
        },
        {
            word = 'pavi',--ai generated as a test but i kinda liked it
            meaning = 'talk',--or communicate in general
            verb = true,
        },
        {
            word = 'r&pavi',--ai generated as a test but i kinda liked it, the o is actually !o
            meaning = 'whisper',
            verb = true,
        },
        {
            word = 'vo',
            meaning = 'the',
        },
        {
            word = 'turare',
            meaning = 'fear',
            feeling = true,
            verb = true,
            adjective = 'viturare',
        },
        {
            word = 'viturare',
            meaning = 'fearful',
            feeling = true,
            virtue = true,
        },
        {
            word = 'turaro',
            meaning = 'scary',
            feeling = true,
            adjective = 'turaro',
        },
        {
            word = 'nuvare',
            meaning = 'love',
            feeling = true,
            verb = true,
            adjective = 'vinuvare',
        },
        {
            word = 'vinuvare',
            meaning = 'lovely',
            feeling = true,
            virtue = true,
        },
        {
            word = 'r&nure',
            meaning = 'hate',
            feeling = true,
            verb = true,
            adjective = 'vir&nure',
        },
        {
            word = 'vir&nure',
            meaning = 'hateful',
            feeling = true,
            virtue = true,
        },
        {
            word = 'kapo', --kareti + po (action + ????)
            meaning = 'power',
        },
        {
            word = 'vir&kapo',
            meaning = 'powerful',
            adjective = 'vir&tokapo',
            virtue = true,
        },
        {
            word = 'tokapo', --ro + kareti + po (not + action + ????)
            meaning = 'weakness',
        },
        {
            word = 'vir&tokapo',
            meaning = 'weak',
            virtue = true,
        },
        {
            word = 'rino',
            meaning = 'good',
            adjective = 'rino',
            virtue = true,
            alignment = 'good/bad',
        },
        {
            word = 'tori',
            meaning = 'bad',
            adjective = 'tori',
            virtue = true,
            alignment = 'good/bad',
        },
        {
            word = 'sikorani',
            meaning = 'rani',--the species
            subject = true,
            plural = 'sikorani',
        },
        {
            word = 'sekoveti',
            meaning = 'moon-guard',--the bugs
            subject = true,
            plural = 'sekoveti',
        },
        {
            word = 'bonopano',
            meaning = 'sharp-face',--bugs that arent in the game
            subject = true,
        },
        {
            word = 'nebitora',
            meaning = 'sea-animal',--fishes
            subject = true,
            plural = 'nebitora',
        },
        {
            word = 'botonerisivo',
            meaning = 'spear-reed',--the plants currently called "cattails" in-game
            subject = true,
            plural = 'botonerisivo',
        },
        {
            word = 'sika',
            meaning = 'nature',
            subject = true,
        },
        {
            word = 'tokoniti',
            meaning = 'cave',
            subject = true,
        },
        {
            word = '&tu',
            meaning = 'dead',
            adjective = '&tu',
        },
        {
            word = 't&tu',
            meaning = 'hurt',
            adjective = 't&tu',
        },
        {
            word = 'ranareti',
            meaning = 'help',
            verb = true,
            noun = true,
        },
        {
            word = 'birote',
            meaning = 'who',
            question = true,
        },
        {
            word = 'rokoni',
            meaning = 'why',
            question = true,
        },
        {
            word = 'ipeni',
            meaning = 'name',
            noun = true,
        },
        {
            word = 'vu',
            meaning = 'neutral',
            noun = true,
            adjective = 'vu',
        },
        {
            word = 'vutu',
            meaning = 'fine', --as in, "good enough, i guess"
            adjective = 'vutu',
        },
        {
            word = 'rinototuko',
            meaning = 'gaia',
            noun = true,
        },
        {
            word = 'aporite',
            meaning = 'dwelling',
            --noun = true,
        },
        {
            word = 'epa',
            meaning = "'s",
        }


    }

    Koranike.hashed = {}
    Koranike.hashed.byWord = {}
    Koranike.hashed.byMeaning = {}

    Koranike.hashed.data = {}

    Koranike.hashed.data.byWord = {}
    Koranike.hashed.data.byMeaning = {}

    Koranike.category = {}
    Koranike.category.verb = {}
    Koranike.category.noun = {}
    Koranike.category.adjective = {}
    Koranike.category.connective = {}
    Koranike.category.subject = {}

    Koranike.hashed.category = {}

    Koranike.hashed.category = {}
    Koranike.hashed.category.verb = {}
    Koranike.hashed.category.noun = {}
    Koranike.hashed.category.adjective = {}
    Koranike.hashed.category.connective = {}
    Koranike.hashed.category.subject = {}

    Koranike.hashed.category.verb.byWord = {}
    Koranike.hashed.category.noun.byWord = {}
    Koranike.hashed.category.adjective.byWord = {}
    Koranike.hashed.category.connective.byWord = {}
    Koranike.hashed.category.subject.byWord = {}
    
    Koranike.hashed.category.verb.byMeaning = {}
    Koranike.hashed.category.noun.byMeaning = {}
    Koranike.hashed.category.adjective.byMeaning = {}
    Koranike.hashed.category.connective.byMeaning = {}
    Koranike.hashed.category.subject.byMeaning = {}

    for i, say in ipairs(Koranike.words) do

        Koranike.hashed.byWord[say.word] = say.meaning
        Koranike.hashed.byMeaning[say.meaning] = say.word

        Koranike.hashed.data.byWord[say.word] = say
        Koranike.hashed.data.byMeaning[say.meaning] = say

        if say.verb then

            table.insert(Koranike.category.verb, say)
            Koranike.hashed.category.verb.byWord[say.word] = say.meaning
            Koranike.hashed.category.verb.byMeaning[say.meaning] = say.word

        end
        if say.noun then

            table.insert(Koranike.category.noun, say)
            Koranike.hashed.category.noun.byWord[say.word] = say.meaning
            Koranike.hashed.category.noun.byMeaning[say.meaning] = say.word

        end
        if say.subject then

            table.insert(Koranike.category.subject, say)
            Koranike.hashed.category.subject.byWord[say.word] = say.meaning
            Koranike.hashed.category.subject.byMeaning[say.meaning] = say.word

        end
        if say.adjective then

            table.insert(Koranike.category.adjective, say)
            Koranike.hashed.category.adjective.byWord[say.word] = say.meaning
            Koranike.hashed.category.adjective.byMeaning[say.meaning] = say.word

        end

    end

    Koranike.names = {
        first = { --identifiers
            'Karini',
            'Vorosi',
            'Rosone',
            'Sevaro',
            'Tinore',
            'Nari',
            'Sarano',
            'Reno',
            'Kani',
            'Kari',
            'Sara',
            'Suri',
            'Narida',
            'Robeti',
            'Runi',
            'Pivoka',
            'Sarubi',
            'Narive',
            'Betonu',
            'Kanavi',
            'Votena',
            'Raviku',
            'Soneva',
            'Tivano',
            'Kivera',
            'Kivano',
            'Rovita',
            'Nariso',
            'Pekari',
            'Suvona',
            'Tinaro',
            'Bivare',
            'Korusi',
            'Vateno',
            'Ranevi',
            'Kopisa',
            'Nivosu',
            'Sirena',
            'Vokari',
            'Ratine',
            'Sotari',
            'Berina',
            'Puviko',
            'Navise',
            'Kavito',
            'Rinova',
            'Sotiva',
            'Novari',
            'Besira',
            'Kavire',
            'Sonevi',
            'Rivaku',
            'Tinave',
            'Sariko',
            'Narovi',
            'Pakire',
            'Kivuna',
            'Vosari',
            'Nabiko',
            'Kerani',
            'Saviku',
            'Tivero',
            'Kunova',
            'Rasino',
            'Vanevo',
            'Koruta',
            'Nivore',
            'Kevira',
            'Ranobe',
            'Puvani',
            'Berosi',
            'Kavoni',
            'Sarive',
            'Rivako',
            'Nevitu',
            'Kanovi',
            'Taviri',
            'Noveki',
            'Korani',
            'Rivuna',
            'Saviko',
            'Pivone',
            'Karevi',
            'Soriva',
            'Narube',
            'Kivosa',
            'Sariku',
            'Rovine',
            'Tivaro',
            'Birena',
            'Sivora',
            'Rinuko',
            'Savire',
            'Kuvano',
            'Serina',
            --o!turani history below
            'Nakite',
            'Sibeno',
            'Borisi',
            'Taboru',
            'Viro',
            'Rusa',
            'Panavi',
            'Kivise',
            'Sonare',
            'Keraso',
            'Niture',
            'Renobi',
            'Vatana',
            'Sarova',
            'Navaro',
            'Kovota',
            'Neri',
            'Nosora',
        },
        middle = { --nurseries
            'Vosi',
            'Posoro',
            'Rati',
            'Kare',
            'Raniri',
            'Roneti',
            'Ipo',
            'Povari',
            --o!turani history below
            'Kovebe',
            'Votikona',
            'Rikoveti',
            'Tekonu',
            'Vasuko',
            'Rivibero',
            'Barano',

        },
        last = { --mentors
            'Rino',
            'Tuvu',
            'Tono',
            'Kono',
            'Roro',
            'Riro',
            'Rato',
            'Piva',
            'Kuna',
            'Vone',
            'Sira',
            'Rana',
            'Kibe',
        },
    }

    for i, fn in ipairs(Koranike.names.first) do

        local ln = fn--:sub(1, 4)

        table.insert(Koranike.names.last, ln)

    end

    SayCommands = {}
    SayCommands['follow'] = function(ent, speaker)

        if speaker == selected.entity then

            followText = true
            ent.majorGoal = speaker
            --saySomething(ent, '!.')
            --if config['debug'] then Terminal.print('following selected entity') end

            local proceed = true

            local npcName = speaker.data.npcName.first

            if ent.say then
                if ent.say.string == 'resi '..npcName then proceed = false end
            end

            if proceed then
                saySomething(ent, 'resi '..npcName)
            end

        end

    end
    SayCommands['follow me'] = SayCommands['follow']
    SayCommands['over here'] = SayCommands['follow']
    SayCommands['ritevo evo ite'] = SayCommands['follow']
    
    SayCommands['stop'] = function(ent, speaker)

        if ent.majorGoal then
            if speaker == ent.majorGoal then
                ent.majorGoal = nil
                --if config['debug'] then Terminal.print('no longer following selected entity') end
                ent.guarding = false

                local proceed = true

                local npcName = speaker.data.npcName.first
    
                if ent.say then
                    if ent.say.string == 'resi '..npcName then proceed = false end
                end
    
                if proceed then
                    saySomething(ent, 'resi '..npcName)
                end

            end
        end

    end
    SayCommands['roritevo'] = SayCommands['stop']
    SayCommands['r&ritevo'] = SayCommands['stop']

    SayCommands['who are you'] = function(ent, speaker)

        local dif = speaker.say.startTime - speaker.say.time

        if dif >= 0.99 and dif <= 1 then 

            saySomething(ent, 'iteti '..ent.data.npcName.first)

        end

    end

    SayCommands['birote pi rote'] = SayCommands['who are you']
    
    SayCommands['kys'] = function(ent, speaker)

        saySomething(ent, 'bruh :skull:')
        ent.killTimer = 2

    end

    SayCommands['mine grass'] = function(ent, speaker)

        ent.needs = ent.needs or {}
        ent.needs['grass'] = true

    end
    SayCommands['mine dirt'] = function(ent, speaker)

        ent.needs = ent.needs or {}
        ent.needs['dirt'] = true

    end
    SayCommands['mine stone'] = function(ent, speaker)

        ent.needs = ent.needs or {}
        ent.needs['stone'] = true

    end
    --SayCommands['fear'] = function(ent, speaker)

    --    ent.feelings[1].lvl = ent.feelings[1].lvl + 0.1
    --    saySomething(ent, 'huh')

    --end
    --SayCommands['turare'] = SayCommands['fear']

    SayCommands['guard'] = function(ent, speaker)
        

        if speaker == selected.entity then

            followText = true
            ent.majorGoal = speaker

            local proceed = true

            if ent.say then

                if ent.say.string == 'resi' then proceed = false end

            end

            if proceed then
                saySomething(ent, 'resi')
            end

            --if config['debug'] then Terminal.print('following selected entity') end
            ent.guarding = true

        end

    end
    SayCommands['protect'] = SayCommands['guard']
    SayCommands['atorati'] = SayCommands['guard']

    --& is used in place of ɔ cuz i cant type it with my keyboard, ~ is used in place of - cuz it would get mixed up with the math sign, # is used instead of v to not get mixed up with the letter
    --Koranike.font = love.graphics.newImageFont( root..'textures/koranike_font.png', 'iaeou&rnbktvps~_#<>!@ fcdghjlmqwxyzIAEOU&RNBKTVPS?¤', 1 )

    Koranike.randomNames = {
        first = {},
        middle = {},
        last = {},
    }

    for r = 1, 20 do

        local name = ''

        if math.random(1, 10) == 1 then

            --name = name .. Koranike.letters.vowels[math.random(1, #Koranike.letters.vowels)]

        end

        local length = math.random(2, 3)

        if math.random(1, 10) == 1 then

            length = math.random(1, 4)

        end

        for _=1, length do

            name = name .. Koranike.letters.consonants[math.random(1, #Koranike.letters.consonants)]
            name = name .. Koranike.letters.vowels[math.random(1, #Koranike.letters.vowels)]

        end

        name = (name:sub(1,1)):upper()..name:sub(2)

        --Terminal.print('random first name: '..name)

        table.insert(Koranike.names.first, name)

    end

    for r = 1, 20 do

        local name = ''

        if math.random(1, 10) == 1 then

            --name = name .. Koranike.letters.vowels[math.random(1, #Koranike.letters.vowels)]

        end

        local length = math.random(1, 4)

        if math.random(1, 10) == 1 then

            length = math.random(1, 6)

        end

        for _=1, length do

            name = name .. Koranike.letters.consonants[math.random(1, #Koranike.letters.consonants)]
            name = name .. Koranike.letters.vowels[math.random(1, #Koranike.letters.vowels)]

        end

        name = (name:sub(1,1)):upper()..name:sub(2)

        --Terminal.print('random middle name: '..name)

        table.insert(Koranike.names.middle, name)

    end

    for r = 1, 20 do

        local name = ''

        if math.random(1, 10) == 1 then

            --name = name .. Koranike.letters.vowels[math.random(1, #Koranike.letters.vowels)]

        end

        local length = math.random(2, 2)

        if math.random(1, 10) == 1 then

            length = math.random(1, 4)

        end

        for _=1, length do

            name = name .. Koranike.letters.consonants[math.random(1, #Koranike.letters.consonants)]
            name = name .. Koranike.letters.vowels[math.random(1, #Koranike.letters.vowels)]

        end

        name = (name:sub(1,1)):upper()..name:sub(2)

        --Terminal.print('random last name: '..name)

        table.insert(Koranike.names.last, name)

    end

    function newName()
        return {
            first = Koranike.names.first[math.random(1, #Koranike.names.first)],
            middle = Rinototuko.regions.minorIds[math.random(1, #Rinototuko.regions.minorIds)], --Koranike.names.middle[math.random(1, #Koranike.names.middle)],
            last = Koranike.names.last[math.random(1, #Koranike.names.last)],
        }
    end
    
end

requireTree[#requireTree+1] = loadKoranike