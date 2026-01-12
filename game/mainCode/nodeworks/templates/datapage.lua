local name = 'dataPage'

local function template(obj, position, isPlayer)

    Terminal.print('running template function ['..name..']')

    obj.sanity = math.random(0, 100)

    obj.dataPage = {
        colors = {
            truth = Colors.green,
            falsehood = Colors.red,
            background = (Colors.blue + Colors.char + Colors.light)/3
        }
    }

    local truth = 'true'
    local c = obj.dataPage.colors.truth
    if isPlayer then
        truth = 'false'
        c = obj.dataPage.colors.falsehood
    end

    local objHasAI = {
        nameId = 'objHasAI',
        displayName = 'is npc: ',
        data = truth,
        nameColor = Colors.char,
        dataColor = c,
    }

    local truth = 'false'
    local ci = obj.dataPage.colors.falsehood
    if isPlayer then
        truth = 'true'
        ci = obj.dataPage.colors.truth
    end

    local objIsPlayer = {
        nameId = 'objIsPlayer',
        displayName = 'is player: ',
        data = truth,
        nameColor = Colors.char,
        dataColor = ci,
    }

    if not obj.lore then

        obj.lore = {
            npcName = {
                first = 'unkown',
            },
            landmass = Rinototuko.landmasses['unknown'],
            region = Rinototuko.regions.major['unknown'],
            subregion = Rinototuko.regions.minor['unknown'],
        }

    end

    local nname = obj.lore.npcName.first

    if obj.lore.npcName.middle then
        nname = nname .. ' ' .. obj.lore.npcName.middle
    end
    if obj.lore.npcName.last then
        nname = nname .. ' ' .. obj.lore.npcName.last
    end

    local objNPCName = {
        nameId = 'objNPCName',
        displayName = 'name: ',
        data = nname,
        nameColor = Colors.char,
        dataColor = Colors.light,
    }

    local objBirthLandmass = {
        nameId = 'objBirthLandmass',
        displayName = 'birth landmass: ',
        data = obj.lore.landmass.name,
        nameColor = Colors.char,
        dataColor = Colors.cyan,
    }
    local objBirthRegion = {
        nameId = 'objBirthRegion',
        displayName = 'birth region: ',
        data = obj.lore.region.name,
        nameColor = Colors.char,
        dataColor = Colors.cyan,
    }
    local objBirthSubregion = {
        nameId = 'objBirthSubregion',
        displayName = 'subregion: ',
        data = obj.lore.subregion.name,
        nameColor = Colors.char,
        dataColor = Colors.cyan,
    }
    
    local objHeadAngle = {
        nameId = 'objHeadAngle',
        displayName = 'head angle: ',
        data = 0,
        nameColor = Colors.char,
        dataColor = Colors.light,
    }

    local head = obj.head or {
        hoverHeight = 'null',
    }

    local objHoverHeight = {
        nameId = 'objHoverHeight',
        displayName = 'height: ',
        data = head.hoverHeight,
        nameColor = Colors.char,
        dataColor = Colors.light,
    }

    local objSeed = {
        nameId = 'objSeed',
        displayName = 'seed: ',
        data = '['..obj.seed..']',
        nameColor = Colors.char,
        dataColor = (Colors.green + Colors.yellow)/2,
    }

    local objSociability = {
        nameId = 'objSociability',
        displayName = 'sociability: ',
        data = obj.sociability or 'null',
        nameColor = Colors.char,
        dataColor = Colors.light,
    }

    obj.dataPage.list = {
        {
            nameId = 'objTemplate',
            displayName = 'template: ',
            data = obj.template or 'null',
            nameColor = Colors.char,
            dataColor = Colors.yellow,
        },
        objNPCName,
        objBirthLandmass,
        objBirthRegion,
        objBirthSubregion,
        objHasAI,
        objIsPlayer,
        {
            nameId = 'objSanity',
            displayName = 'sanity: ',
            data = obj.sanity or 'null',
            nameColor = Colors.char,
            dataColor = (Colors.magenta + Colors.blue)/2,
        },
        objHeadAngle,
        objHoverHeight,
        objSociability,
        objSeed,
    }

    for i, tag in pairs(obj.data.tags) do
        
        local data = {
            nameId = 'tag'..i,
            displayName = 'tag: ',
            data = i,
            nameColor = Colors.char,
            dataColor = Colors.yellow,
        }

        table.insert(obj.dataPage.list, data)

    end

    obj.dataPage.scale = 1/16

    local h = #obj.dataPage.list * font:getHeight('A') * obj.dataPage.scale

    local w = 1

    for d, data in ipairs(obj.dataPage.list) do

        local nw = font:getWidth(data.displayName..' '..data.data..'.') * obj.dataPage.scale

        if nw > w then w = nw end

        obj.dataPage.list[data.nameId] = data
        
    end

    obj.dataPage.dimensions = Vector.new(w, h)

end

Nodeworks.templates[name] = template