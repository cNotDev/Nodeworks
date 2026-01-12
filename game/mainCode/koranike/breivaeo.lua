--THIS WAS TRANSFERED FROM A PAGE IN MY NOTEBOOK 30/07/2024

Breivaeo = {
    letters = {
        all = {'ae', 'p', 'e', 'o', 't', 'u', 'n', 'v', 'a', 'l', 'i', 'b', 'r', 's', 'z', 'ie', 'k', 'oa'},
        vowels = {'ae', 'e', 'o', 'u', 'a', 'i', 'ie', 'oa'},
        consonants = {'p', 't', 'n', 'v', 'a', 'l', 'b', 'r', 's', 'z', 'k'},
    },
    commonSyllables = {
        'bea', 'vea', 'lo', 'li', 'leo', 'nei', 'via', 'rae', 'reo', 'pe', 'veo', 'vae', 'kae', 'meo', 'me', 'mae', 'mi', 'zuo', 'zae', 'zeo', 'ri', 'nie', 'neo', 'te', 'pri', 'kra', 'ka', 'ta', 'sa', 'se', 'to', 'kri', 'tu', 'lae'
    },
    words = {
        ['brei'] = {
            description = 'from Breiva',
        },
        ['bre'] = {
            description = 'Breivan prefix',
        },
        ['lauvaeo'] = {
            description = 'language',
        },
        ['raneivaeo'] = {
            description = "ko'rani'ke",
        },
        ['paei'] = {
            description = 'from',
        },
        ['povei'] = {
            description = 'to',
        },
        ['ra'] = {
            description = 'question prefix',
        },
        ['nei'] = {
            description = '~"ful", as in "mindful"',
        },
        ['tuvia'] = {
            description = 'life',
        },
        ['sea'] = {
            description = 'plural suffix',
        },
        ['pev'] = {
            description = 'location',
        },
        ['roz'] = {
            description = 'protection',
        },
        ['nia'] = {
            description = 'abundance',
        },
        ['bav'] = {
            description = 'fish',
        },
        ['naevo'] = {
            description = 'book',
        },
        ['tou'] = {
            description = 'strength',
        },
        ['paeros'] = {
            description = 'people', --or rani i guess
        },

        ['ni'] = {
            description = '...er suffix, like in "workER"'
        },
        ['vareo'] = {
            description = 'trade',
        },
        ['vareoni'] = {
            description = 'trader',
        },
        ['pareo'] = {
            description = 'work',
        },
        ['pareoni'] = {
            description = 'worker',
        },
        ['kie'] = {
            description = 'grab',
        },
        ['kiebav'] = {
            description = 'fish (verb)',
        },
        ['kiebavni'] = {
            description = 'fisher',
        },
        ['kieni'] = {
            description = 'gatherer',
        },
        ['paeva'] = {
            description = 'travel',
        },
        ['paevani'] = {
            description = 'traveler',
        },
        ['soali'] = {
            description = 'water',
        },
        ['tezvie'] = {
            description = 'fire',
        },
        ['soalinei'] = {
            description = 'ocean/sea',
        },
        ['nio'] = {
            description = 'i/me',
        },
        ['nie'] = {
            description = 'you',
        },
        ['diesa'] = {
            description = 'love',
        },
        ['vie'] = {
            description = 'am',
        },
        ['via'] = {
            description = 'is/are',
        },
        ['ne'] = {
            description = 'they, singular, friendly',
        },
        ['nesa'] = {
            description = 'they, singular',
        },
        ['nesae'] = {
            description = 'they, singular, formal',
        },
        ['nesea'] = {
            description = 'they, plural',
        },
        ['proa'] = {
            description = 'connection',
        },
    },
    hashedRandomNames = {},
    randomNames = {},
}

math.randomseed(1)

local txt = 'Breivan names'

for r = 1, 200 do

    local name = ''

    local length = math.random(2, 3)

    if math.random(1, 40) == 1 then

        length = math.random(3, 4)

    end

    local lastSyl

    for _=1, length do

        local syl = Breivaeo.commonSyllables[math.random(1, #Breivaeo.commonSyllables)]

        for s=1, 10 do

            if syl == lastSyl then
                    
                syl = Breivaeo.commonSyllables[math.random(1, #Breivaeo.commonSyllables)]

            else

                break

            end

        end

        name = name .. syl

    end

    if not Breivaeo.hashedRandomNames[name] then
        Breivaeo.hashedRandomNames[name] = name
        Terminal.print('random Brei name: '..name)
        table.insert(Breivaeo.randomNames, name)
        
        txt = txt .. '\n' .. name

    end

end

love.filesystem.write('Breivan names.txt', txt)

math.randomseed(tonumber(startSeed..'09876'))