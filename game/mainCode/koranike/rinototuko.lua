Rinototuko = { --the proper name of the "tukorani project"
    --r& + &tu + tuko with some sillyness added
    --here will be most things related to the worldbuilding project that isnt a language

    languages = {
        'koranike',
        'breivaeo',
    },
    languagesIds = {
    },

    landmasses = {},
    landmassesIds = {
        {
            name = 'North Ranise',
            regions = {},
        },
        {
            name = 'South Ranise',
            regions = {},
        },
        {
            name = 'Oturani',
            regions = {},
        },
        {
            name = 'Outer Regions',
            regions = {},
        },
        {
            name = 'unknown',
            regions = {},
        },
    },
    regions = {
        major = {},
        majorIds = {
            {
                name = 'Tukorani',
                size = 6.738, --1 : 1000km^
                within = 'North Ranise',
                subregions = {},
                skinColors = {
                    (Colors.skins.karini + Colors.skins.sarano)/2,
                    Colors.skins.sarano,
                    Colors.skins.kivera,
                },
            },
            {
                name = 'Ranitu',
                size = 5.413, --1 : 1000km^2
                within = 'South Ranise',
                subregions = {},
                skinColors = {
                    (Colors.skins.sanari + Colors.skins.vorosi)/2,
                    Colors.skins.vorosi,
                    Colors.skins.karini,
                },
            },
            {
                name = 'Kivarobe',
                size = 2.784, --1 : 1000km^2
                within = 'Oturani',
                subregions = {},
                skinColors = {
                    --Colors.skins.sanari,
                    Colors.skins.vorosi,
                    Colors.skins.karini,
                    Colors.skins.sarano,
                    Colors.skins.kivera,
                },
            },
            {
                name = 'Breiva',
                size = 8.260, --1 : 1000km^2
                within = 'Outer Regions',
                subregions = {},
                skinColors = {
                    (Colors.skins.sanari + Colors.skins.sanari + Colors.skins.sanari + Colors.skins.sanari + Colors.skins.insane)/5,
                    (Colors.skins.sanari + Colors.skins.sanari + Colors.skins.vorosi + Colors.skins.vorosi + Colors.skins.insane)/5,
                    (Colors.skins.sanari + Colors.skins.vorosi + Colors.skins.karini + Colors.skins.karini + Colors.skins.insane)/5,
                },
                useBreivaeo = true,
            },
            {
                name = 'unknown',
                size = 99.99999999, --1 : 1000km^2
                within = 'unknown',
                subregions = {},
                skinColors = {
                    (Colors.skins.karini + Colors.skins.sarano)/2,
                    Colors.skins.sarano,
                    Colors.skins.kivera,
                    (Colors.skins.sanari + Colors.skins.vorosi)/2,
                    Colors.skins.vorosi,
                    Colors.skins.karini,
                    --Colors.skins.sanari,
                    Colors.skins.vorosi,
                    Colors.skins.karini,
                    Colors.skins.sarano,
                    Colors.skins.kivera,
                    (Colors.skins.sanari + Colors.skins.sanari + Colors.skins.sanari + Colors.skins.sanari + Colors.skins.insane)/5,
                    (Colors.skins.sanari + Colors.skins.sanari + Colors.skins.vorosi + Colors.skins.vorosi + Colors.skins.insane)/5,
                    (Colors.skins.sanari + Colors.skins.vorosi + Colors.skins.karini + Colors.skins.karini + Colors.skins.insane)/5,
                },
                useBreivaeo = false, --its "false" cuz most regions dont speak breivaeo
            },
        },
        minor = {},
        minorIds = {
            {
                name = 'Posoro',--2/18
                sizeCoef = 2/18,
                within = 'Ranitu',
            },
            {
                name = 'Kovebe',--3/18
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            {
                name = 'Votikona',--6/18
                sizeCoef = 3/18,
                within = 'Ranitu',
            },
            {
                name = 'Bonora',--11/18
                sizeCoef = 5/18,
                within = 'Ranitu',
            },
            {
                name = 'Risepano',--13/18
                sizeCoef = 2/18,
                within = 'Ranitu',
            },
            {
                name = 'Visorevani',--14/18
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            {
                name = 'Ritevorati',--15/18 Ritevo Aporati
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            {
                name = 'Kiveporite',--16/18 Kiva epa Aporite
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            {
                name = 'Toraniva',--17/18 tori raniva
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            {
                name = 'Kaporano',--18/18 tori raniva
                sizeCoef = 1/18,
                within = 'Ranitu',
            },

            {
                name = 'Virotu',
                sizeCoef = 2/3,
                within = 'Kivarobe',
            },
            {
                name = 'Kevibero',
                sizeCoef = 1/3,
                within = 'Kivarobe',
            },

            {
                name = 'Rikoveti',--1/26
                sizeCoef = 1/26,
                within = 'Tukorani',
            },
            {
                name = 'Tekonu',--3/26
                sizeCoef = 2/26,
                within = 'Tukorani',
            },
            {
                name = 'Betiva',--4/26
                sizeCoef = 1/26,
                within = 'Tukorani',
            },
            {
                name = 'Vasuko',--6/26
                sizeCoef = 2/26,
                within = 'Tukorani',
            },
            {
                name = 'Rivibero',--10/26
                sizeCoef = 4/26,
                within = 'Tukorani',
            },
            {
                name = 'Barano',--13/26
                sizeCoef = 3/26,
                within = 'Tukorani',
            },
            {
                name = 'Kare',--20/26
                sizeCoef = 7/26,
                within = 'Tukorani',
            },
            {
                name = 'Novuri',--21/26
                sizeCoef = 1/26,
                within = 'Tukorani',
            },
            {
                name = 'Povari',--26/26
                sizeCoef = 5/26,
                within = 'Tukorani',
            },

            {
                name = 'Bavnia', --bav = fish, nia = abundance; "plenty of fish here"
                sizeCoef = 1/30,
                within = 'Breiva',
            },
            {
                name = 'Rozpev', --roz = protection, pev = location; basically this means "fortress"
                sizeCoef = 4/30,
                within = 'Breiva',
            },
            {
                name = 'Neituvia', --tuvia = life, nei = string.."ful"; full of life
                sizeCoef = 3/30,
                within = 'Breiva',
            },
            {
                name = 'Neitoupev', --tou = strong, nei = string.."ful", pev = location; location full of strength
                sizeCoef = 5/30,
                within = 'Breiva',
            },
            {
                name = 'Touvareo', --tou = strong, vareo = trade
                sizeCoef = 6/30,
                within = 'Breiva',
            },

            {
                name = 'unknown',
                sizeCoef = 1,
                within = 'unknown',
            },
        },
    },
}

for i, landmass in pairs(Rinototuko.landmassesIds) do

    Rinototuko.landmasses[landmass.name] = landmass

end
for i, region in pairs(Rinototuko.regions.majorIds) do

    local parent = Rinototuko.landmasses[region.within]

    table.insert(parent.regions, region)

    Rinototuko.regions.major[region.name] = region

end
for i, subregion in pairs(Rinototuko.regions.minorIds) do

    local parent = Rinototuko.regions.major[subregion.within]

    subregion.size = parent.size * subregion.sizeCoef

    table.insert(parent.subregions, subregion)

    Rinototuko.regions.minor[subregion.name] = subregion

end

require(root..'mainCode/koranike/breivaeo')