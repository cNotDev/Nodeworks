Rinototuko = { --the proper name of the "tukorani project"
    --r& + &tu + tuko with some sillyness added
    --here will be most things related to the worldbuilding project that isnt a language

    landmasses = {
        ['North Ranise'] = {
            regions = {},
        },
        ['South Ranise'] = {
            regions = {},
        },
        ['Oturani'] = {
            regions = {},
        },
        ['Outer Regions'] = {
            regions = {},
        },
    },
    landmassesIds = {},
    regions = {
        major = {
            ['Tukorani'] = {
                size = 6.738, --1 : 1000km^
                within = 'North Ranise',
                subregions = {},
                skinColors = {
                    (Colors.skins.karini + Colors.skins.sarano)/2,
                    Colors.skins.sarano,
                    Colors.skins.kivera,
                },
            },
            ['Ranitu'] = {
                size = 5.413, --1 : 1000km^2
                within = 'South Ranise',
                subregions = {},
                skinColors = {
                    (Colors.skins.sanari + Colors.skins.vorosi)/2,
                    Colors.skins.vorosi,
                    Colors.skins.karini,
                },
            },
            ['Kivarobe'] = {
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
            ['Vreiba'] = {
                size = 3.260, --1 : 1000km^2
                within = 'Outer Regions',
                subregions = {},
                skinColors = {
                    (Colors.skins.sanari + Colors.skins.sanari + Colors.skins.sanari + Colors.skins.sanari + Colors.skins.insane)/5,
                    (Colors.skins.sanari + Colors.skins.sanari + Colors.skins.sanari + Colors.skins.vorosi + Colors.skins.insane)/5,
                    (Colors.skins.sanari + Colors.skins.sanari + Colors.skins.vorosi + Colors.skins.vorosi + Colors.skins.insane)/5,
                },
            },
        },
        majorIds = {},
        minor = {
            ['Posoro'] = {--2/18
                sizeCoef = 2/18,
                within = 'Ranitu',
            },
            ['Kovebe'] = {--3/18
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            ['Votikona'] = {--6/18
                sizeCoef = 3/18,
                within = 'Ranitu',
            },
            ['Bonora'] = {--11/18
                sizeCoef = 5/18,
                within = 'Ranitu',
            },
            ['Risepano'] = {--13/18
                sizeCoef = 2/18,
                within = 'Ranitu',
            },
            ['Visorevani'] = {--14/18
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            ['Ritevorati'] = {--15/18 Ritevo Aporati
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            ['Kiveporite'] = {--16/18 Kiva epa Aporite
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            ['Toraniva'] = {--17/18 tori raniva
                sizeCoef = 1/18,
                within = 'Ranitu',
            },
            ['Kaporano'] = {--18/18 tori raniva
                sizeCoef = 1/18,
                within = 'Ranitu',
            },

            ['Virotu'] = {
                sizeCoef = 2/3,
                within = 'Kivarobe',
            },
            ['Kevibero'] = {
                sizeCoef = 1/3,
                within = 'Kivarobe',
            },

            ['Rikoveti'] = {--1/26
                sizeCoef = 1/26,
                within = 'Tukorani',
            },
            ['Tekonu'] = {--3/26
                sizeCoef = 2/26,
                within = 'Tukorani',
            },
            ['Betiva'] = {--4/26
                sizeCoef = 1/26,
                within = 'Tukorani',
            },
            ['Vasuko'] = {--6/26
                sizeCoef = 2/26,
                within = 'Tukorani',
            },
            ['Rivibero'] = {--10/26
                sizeCoef = 4/26,
                within = 'Tukorani',
            },
            ['Barano'] = {--13/26
                sizeCoef = 3/26,
                within = 'Tukorani',
            },
            ['Kare'] = {--20/26
                sizeCoef = 7/26,
                within = 'Tukorani',
            },
            ['Novuri'] = {--21/26
                sizeCoef = 1/26,
                within = 'Tukorani',
            },
            ['Povari'] = {--26/26
                sizeCoef = 5/26,
                within = 'Tukorani',
            },

            ['Bavnia'] = {
                sizeCoef = 1/30,
                within = 'Vreiba',
            },
            ['Rozpev'] = {
                sizeCoef = 4/30,
                within = 'Vreiba',
            },
        },
        minorIds = {},
    },
}

for i, landmass in pairs(Rinototuko.landmasses) do

    landmass.name = i

    table.insert(Rinototuko.landmassesIds, i)

end
for i, region in pairs(Rinototuko.regions.major) do

    region.name = i

    local parent = Rinototuko.landmasses[region.within]

    table.insert(parent.regions, region)

    table.insert(Rinototuko.regions.majorIds, i)

end
for i, subregion in pairs(Rinototuko.regions.minor) do

    subregion.name = i

    local parent = Rinototuko.regions.major[subregion.within]

    subregion.size = parent.size * subregion.sizeCoef

    table.insert(parent.subregions, subregion)

    table.insert(Rinototuko.regions.minorIds, i)

end