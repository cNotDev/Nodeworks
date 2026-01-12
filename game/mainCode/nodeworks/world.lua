Nodeworks.world = {
    size = Vector.new(64, 80) * 4,--*2
    groundLevelDiv = 3,
}
function createWorld()
    Nodeworks.world.grid = Grid_newGrid(Nodeworks.world.size.x, Nodeworks.world.size.y)
    local matLayer = Grid_newGrid(Nodeworks.world.size.x, Nodeworks.world.size.y)

    local groundLevel = math.floor(Nodeworks.world.size.y/Nodeworks.world.groundLevelDiv)

    local heightMap = {}
    local heightMapB = {}

    local min = -40
    local max = 40

    local h = math.random(min, max)

    for i = 1, Nodeworks.world.size.x do
        
        heightMap[i] = h

        h = h + math.random(-3, 3)

        if h < min then h = min end
        if h > max then h = max end

    end

    for _=1, 4 do
        for i = 1, Nodeworks.world.size.x do

            local nv = 0

            local n = -1
            if heightMap[i+n] then
                nv = nv + heightMap[i+n]
            end
            
            local n = 0
            if heightMap[i+n] then
                nv = nv + heightMap[i+n]
            end

            local n = 1
            if heightMap[i+n] then
                nv = nv + heightMap[i+n]
            end

            heightMapB[i] = nv / 3

        end
        for i = 1, Nodeworks.world.size.x do
            heightMap[i] = heightMapB[i]
        end
    end

    local middle = 32

    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            if (groundLevel + heightMap[i]) <= l then

                if math.random(1, 1) == 1 then
        
                    local tile = Grid_getTile(matLayer, i, l)
                    tile.d = 1

                    if l > (worldCenter.y - middle) and l < (worldCenter.y + middle) then
                        if i > (worldCenter.x - middle) and i < (worldCenter.x + middle) then

                            local dist = Vector.distance(Vector.new(i, l), worldCenter)

                            if dist <= middle then

                                tile.d = 0

                            end
    
                        end
                    end

                end

            end

        end
    end

    for l = round(Nodeworks.world.size.y/1.5), Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            if math.random(1, 240*2) == 1 then

                local ox = i
                local oy = l

                local nx, ny = i, l

                local v = Vector.random(0, 3)

                for r = 1, math.random(40, 60) do

                    nx = nx + round(v.x)
                    ny = ny + round(v.y)

                    local nn = math.random(2, 4)

                    for nl = ny - nn, ny + nn do
                        for ni = nx - nn, nx + nn do

                            local ntile = Grid_getTile(matLayer, ni, nl)

                            if ntile then

                                ntile.d = 0

                            end

                        end
                    end

                    v = v + Vector.random(0, 10)/100

                    if math.random(1, 20) == 1 then

                        v = Vector.new()

                    end

                    if v.x > 3 then
                        v.x = 3
                    end
                    if v.x < -3 then
                        v.x = -3
                    end
                    
                    if v.y > 3 then
                        v.y = 3
                    end
                    if v.y < -3 then
                        v.y = -3
                    end

                end

            end

        end
    end

    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            local tile = Grid_getTile(matLayer, i, l)
            if math.random(1, 10) == 1 then

                --tile.d = 0

            end

        end
    end

    for _=1, 20 do
        Grid_basicSmooth(matLayer, 3, 4)
    end

    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            local tile = Grid_getTile(Nodeworks.world.grid, i, l)
            local mTile = Grid_getTile(matLayer, i, l)

            if tile then

                if mTile.d == 1 then

                    --if tile1.d == 1 then
                        tile.d = 1
                    --end

                end

            end

        end
    end

    local mats = {
        [0] = 'air',
        [1] = 'gneiss',
        [2] = 'dirt',
        [3] = 'granite',
    }
    for m = 0, 3 do
        mats[mats[m]] = m
    end

    for m, mat in ipairs(Nodeworks.materials) do

        if not mat.spawnChance then mat.spawnChance = 0 end

        if mat.spawnChance then

            if type(mat.spawnChance) == 'number' then

                local layer = Grid_newGrid(Nodeworks.world.size.x, Nodeworks.world.size.y)

                local divs = 10000

                for l = 1, Nodeworks.world.size.y do
                    for i = 1, Nodeworks.world.size.x do
            
                        --if (groundLevel + heightMap[i]) <= l then
            
                            if math.random(0.0001*divs, 100*divs) <= mat.spawnChance*divs then
                    
                                local tile = Grid_getTile(layer, i, l)
                                tile.d = 1

                            end

                            if mat.region then
            
                                if math.random(0.0001*divs, 100*divs) <= mat.region.spawnChance*divs then

                                    local ss = math.random(mat.region.sizeRange.x, mat.region.sizeRange.y)

                                    for nl = l - ss, l + ss do
                                        for ni = i - ss, i + ss do
                            
                                            local d = distance(i, l, ni, nl)

                                            if d < ss then

                                                local tile = Grid_getTile(layer, ni, nl)

                                                if tile then

                                                    tile.d = 1

                                                end

                                            end

                                        end
                                    end

                                end

                            end

                        --end

                    end
                end

                for _=1, 15 do
                    Grid_basicSmooth(layer, 3, 4)
                end

                for l = 1, Nodeworks.world.size.y do
                    for i = 1, Nodeworks.world.size.x do
            
                        local tile = Grid_getTile(Nodeworks.world.grid, i, l)
                        local mTile = Grid_getTile(matLayer, i, l)
                        local tile1 = Grid_getTile(layer, i, l)
            
                        if tile then
            
                            if mTile.d == 1 and tile1.d == 1 then
            
                                if true then
                                    tile.d = mat.name--mats[mat.name]
                                end
            
                            end
            
                        end
            
                    end
                end

                layer = nil

            end

        end

    end

    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            local tile = Grid_getTile(Nodeworks.world.grid, i, l)

            if tile then

                if mats[tile.d] and type(tile.d) == 'number' then

                    tile.d = mats[tile.d]

                end

            end

        end
    end
    
    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            local tile = Grid_getTile(Nodeworks.world.grid, i, l)

            if tile then

                if l <= 0 or i <= 2 or l >= Nodeworks.world.size.y-2 or i >= Nodeworks.world.size.x-2 then

                    tile.d = 'wall'

                end

            end

        end
    end

    for i = 1, Nodeworks.world.size.x do
        local hasSunlight = true
        for l = 1, Nodeworks.world.size.y do

            local tile = Grid_getTile(Nodeworks.world.grid, i, l)

            if tile then

                --Terminal.print('tile at ('..i..'/'..l..') is exposed to sunlight')

                tile.sun = hasSunlight

                local mat = Nodeworks.materials[tile.d]

                if not mat.tags['[transparent]'] then

                    --local tile2 = Grid_getTile(Nodeworks.world.grid, i, l+1)

                    --if tile2 then
        
                    --    tile2.sun = hasSunlight

                    --end

                    hasSunlight = false

                    break

                end

            end

        end
    end
    
    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            local tile = Grid_getTile(Nodeworks.world.grid, i, l)

            if tile then
            
                for m, mat in ipairs(Nodeworks.materials) do

                    local spawn = false

                    if mat.tags['[spawnsOn]'] then

                        local tMat = Nodeworks.materials[tile.d]

                        if tMat.name == mat.tags['[spawnsOn]'] then

                            spawn = true

                        end

                    end

                    if mat.tags['[spawnsOnSurface]'] then

                        local tMat = Nodeworks.materials[tile.d]

                        if tMat.name == mat.tags['[spawnsOnSurface]'] then

                            for _, v in ipairs(Nodeworks.snips.quad) do

                                local x, y = i + v.x, l + v.y

                                local ntile = Grid_getTile(Nodeworks.world.grid, x, y)

                                if ntile then

                                    local mat2 = Nodeworks.materials[ntile.d]

                                    if mat2.tags['[transparent]'] then

                                        spawn = true
                                        break

                                    end

                                end

                            end

                        end

                    end

                    if mat.tags['[needsSunlight]'] then

                        if tile.sun then

                        else

                            spawn = false

                        end

                    end
                    
                    if spawn then
    
                        tile.d = mat.name

                    end

                end
            end

        end

    end

end
local function old()
    Nodeworks.world.grid = Grid_newGrid(Nodeworks.world.size.x, Nodeworks.world.size.y)
    local matLayer = Grid_newGrid(Nodeworks.world.size.x, Nodeworks.world.size.y)
    local m1 = Grid_newGrid(Nodeworks.world.size.x, Nodeworks.world.size.y)
    local m2 = Grid_newGrid(Nodeworks.world.size.x, Nodeworks.world.size.y)

    local groundLevel = math.floor(Nodeworks.world.size.y/2)

    local heightMap = {}
    local heightMapB = {}

    local min = -40
    local max = 40

    local h = math.random(min, max)

    for i = 1, Nodeworks.world.size.x do
        
        heightMap[i] = h

        h = h + math.random(-3, 3)

        if h < min then h = min end
        if h > max then h = max end

    end

    for _=1, 4 do
        for i = 1, Nodeworks.world.size.x do

            local nv = 0

            local n = -1
            if heightMap[i+n] then
                nv = nv + heightMap[i+n]
            end
            
            local n = 0
            if heightMap[i+n] then
                nv = nv + heightMap[i+n]
            end

            local n = 1
            if heightMap[i+n] then
                nv = nv + heightMap[i+n]
            end

            heightMapB[i] = nv / 3

        end
        for i = 1, Nodeworks.world.size.x do
            heightMap[i] = heightMapB[i]
        end
    end

    local middle = 64

    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            if (groundLevel + heightMap[i]) <= l then

                if math.random(1, 1) == 1 then
        
                    local tile = Grid_getTile(matLayer, i, l)
                    tile.d = 1

                    if l > (worldCenter.y - middle) and l < (worldCenter.y + middle) then
                        if i > (worldCenter.x - middle) and i < (worldCenter.x + middle) then

                            local dist = Vector.distance(Vector.new(i, l), worldCenter)

                            if dist <= middle then

                                tile.d = 0

                            end

                        end
                    end

                end
                
                if math.random(1, math.ceil((l-(groundLevel + heightMap[i]))/20)) == 1 then 
                    local tile1 = Grid_getTile(m1, i, l)
                    tile1.d = 1
                end
                
                if math.random(1, 4) == 1 then 
                    local tile = Grid_getTile(m2, i, l)
                    tile.d = 1
                end

            end

        end
    end

    for l = round(Nodeworks.world.size.y/1.5), Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            if math.random(1, 240*2) == 1 then

                local ox = i
                local oy = l

                local nx, ny = i, l

                local v = Vector.random(0, 3)

                for r = 1, math.random(40, 60) do

                    nx = nx + round(v.x)
                    ny = ny + round(v.y)

                    local nn = math.random(2, 4)

                    for nl = ny - nn, ny + nn do
                        for ni = nx - nn, nx + nn do

                            local ntile = Grid_getTile(matLayer, ni, nl)

                            if ntile then

                                ntile.d = 0

                            end

                        end
                    end

                    v = v + Vector.random(0, 10)/100

                    if math.random(1, 20) == 1 then

                        v = Vector.new()

                    end

                    if v.x > 3 then
                        v.x = 3
                    end
                    if v.x < -3 then
                        v.x = -3
                    end
                    
                    if v.y > 3 then
                        v.y = 3
                    end
                    if v.y < -3 then
                        v.y = -3
                    end

                end

            end

        end
    end

    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            local tile = Grid_getTile(matLayer, i, l)
            if math.random(1, 10) == 1 then

                --tile.d = 0

            end
            
            local tile1 = Grid_getTile(m1, i, l)
            if math.random(1, 4) == 1 then
                --tile1.d = 0
            end

        end
    end

    for _=1, 20 do
        Grid_basicSmooth(matLayer, 3, 4)
        Grid_basicSmooth(m1, 3, 4)
        Grid_basicSmooth(m2, 3, 4)
    end

    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            local tile = Grid_getTile(Nodeworks.world.grid, i, l)
            
            local mTile = Grid_getTile(matLayer, i, l)
            local tile1 = Grid_getTile(m1, i, l)
            local tile2 = Grid_getTile(m2, i, l)

            if tile then

                if mTile.d == 1 then

                    if tile1.d == 1 then
                        tile.d = 2
                    elseif tile2.d == 1 then
                        tile.d = 3
                    else
                        tile.d = 1
                    end

                end

            end

        end
    end

    local mats = {
        [0] = 'air',
        [1] = 'gneiss',
        [2] = 'dirt',
        [3] = 'granite',
    }

    for l = 1, Nodeworks.world.size.y do
        for i = 1, Nodeworks.world.size.x do

            local tile = Grid_getTile(Nodeworks.world.grid, i, l)

            if tile then

                if mats[tile.d] then

                    tile.d = mats[tile.d]

                end

            end

        end
    end
end