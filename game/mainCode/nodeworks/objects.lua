Nodeworks.objects = {
    colors = {
        ranis = {--unused
            Color.new(215, 181, 148, 255)/255,
            Color.new(192, 148, 115, 255)/255,
            Color.new(173, 119, 87, 255)/255,
            Color.new(122, 72, 65, 255)/255,
            Color.new(77, 43, 50, 255)/255,
        },
        hairs = {
            --(Colors.red + Colors.char)/2,
            (Colors.blue + Colors.char + Colors.char + Colors.light)/4,
            --Colors.green,
            Colors.char,
            (Colors.red + Colors.red + Colors.green + Colors.char)/4,
            (Colors.red + Colors.yellow + Colors.char)/3,
            Colors.light,
        },
        clothes = {
            (Colors.char + Colors.red)/2,
            (Colors.char + Colors.green)/2,
            (Colors.char + Colors.blue)/2,

            (Colors.char + Colors.cyan)/2,
            (Colors.char + Colors.yellow)/2,
            (Colors.char + Colors.magenta)/2,

            
            (Colors.light + Colors.red)/2,
            (Colors.light + Colors.green)/2,
            (Colors.light + Colors.blue)/2,

            (Colors.light + Colors.cyan)/2,
            (Colors.light + Colors.yellow)/2,
            (Colors.light + Colors.magenta)/2,


            (Colors.char + Colors.light)/2,
        },
    },
    all = {},
    loaded = {},
    parts = {
        all = {},
        loaded = {},
    },
    springs = {
        all = {},
        loaded = {},
        new = function(part1,part2, idealDistance, strength)

            local spring = {
                part1 = part1,
                part2 = part2,
                idealDistance = idealDistance,
                strength = strength,
            }

            table.insert(Nodeworks.objects.springs.all, spring)
            part1.spring = spring
            part2.spring = spring

            return spring

        end,
        update = {
            one = function(spring, dt)

                local part1 = spring.part1
                local part2 = spring.part2

                local angle = Vector.getAngle(part1.position, part2.position)
                local distance = Vector.distance(part1.position, part2.position)

                local distDiff = spring.idealDistance - distance
                
                local force1 = -Vector.sincos(angle) * spring.strength * distDiff
                local force2 = -force1

                local d = 1/10000

                local counterForce1 = Vector.sincos(Vector.getAngle(Vector.new(), part1.velocity)) * d * spring.strength * distDiff
                local counterForce2 = Vector.sincos(Vector.getAngle(Vector.new(), part2.velocity)) * d * spring.strength * distDiff

                part1.velocity = part1.velocity + (force1 * dt) - (counterForce1 * dt)
                part2.velocity = part2.velocity + (force2 * dt) - (counterForce2 * dt)

                local dampening = 0 * dt

                local w1 = Nodeworks.objects.get.mass(part1)
                local w2 = Nodeworks.objects.get.mass(part2)

                local avVel = ((part1.velocity/w1) + (part2.velocity/w2))/2

                part1.velocity = part1.velocity
                part2.velocity = part2.velocity


            end,
            all = function(dt)

                for i, spring in ipairs(Nodeworks.objects.springs.all) do

                    Nodeworks.objects.springs.update.one(spring, dt)

                end

            end,
        },
    },
    get = {

        touchedTiles = function(part, addVelocity, dt, add, includeAll, overSize)

            local add = add or Vector.new()

            local range = 2

            if math.random(1, 2) == 1 then

                --range = range * -1

            end

            local tiles = {}

            --for p, part in ipairs(obj.parts)

                local pos = part.position + add
                local plus = part.velocity * dt

                if addVelocity then

                    pos = pos + plus

                end

                local ss = Nodeworks.config.physicsNodeRadius + (overSize or part.size) --only compatible with circle parts as of now

                local x, y = (pos:round()):separate()

                for l = y - range, y + range do
                    for i = x - range, x + range do

                        --Nodeworks.config.physicsNodeRadius

                        local tile = Grid_getTile(Nodeworks.world.grid, i, l)

                        if tile then

                            local v1 = Vector.new(i, l)

                            local d = Vector.distance(pos, v1)
                            local dd = Vector.distance(pos-(add), v1)

                            if d <= ss or includeAll then

                                if #tile.cs == 0 then
                                    table.insert(tiles, {tile = tile, position = v1, distanceFromPart = dd})
                                end

                                local density = 9

                                for c, cTile in ipairs(tile.cs) do

                                    if true then

                                        local cPos = closestPointOnLineSegment(v1,v1+cTile/2, pos)

                                        local cd = Vector.distance(pos, cPos)
                                        local cdd = Vector.distance(pos-(add), cPos)
                                        table.insert(tiles, {tile = tile, position = cPos, distanceFromPart = cdd, connection = true})

                                    else

                                        for r = 0, density do

                                            local t = r / density

                                            local cPos = lerp(v1, cTile/2, t)

                                            local cd = Vector.distance(pos, cPos)
                                            local cdd = Vector.distance(pos-(add), cPos)
                                            table.insert(tiles, {tile = tile, position = cPos, distanceFromPart = cd, connection = true})

                                        end
                                        
                                    end

                                end

                            end

                        end

                    end
                end
            --end

            return tiles

        end,
        mass = function(part)

            local density = part.density

            if not density then

                if part.material then

                    density = part.material.density or Nodeworks.physics.defaultDensity

                else

                    density = Nodeworks.physics.defaultDensity

                end

            end

            return (4/3) * math.pi * math.pow(part.size, 3) * density

        end

    },
    behaviors = {
        {
            name = '[dynamic]',
            funct = function(obj, dt)

                local center = Vector.new()

                for i, part in ipairs(obj.parts) do

                    local mass = Nodeworks.objects.get.mass(part)

                    local div = 2

                    if part.velocity.x > Nodeworks.physics.maxVelocity.x * mass then
                        part.velocity.x = Nodeworks.physics.maxVelocity.x * mass / div
                    elseif part.velocity.x < -Nodeworks.physics.maxVelocity.x * mass then
                        part.velocity.x = -Nodeworks.physics.maxVelocity.x * mass / div
                    end
                    if part.velocity.y > Nodeworks.physics.maxVelocity.y * mass then
                        part.velocity.y = Nodeworks.physics.maxVelocity.y * mass / div
                    elseif part.velocity.y < -Nodeworks.physics.maxVelocity.y * mass then
                        part.velocity.y = -Nodeworks.physics.maxVelocity.y * mass / div
                    end
                    local vel = part.velocity / Nodeworks.objects.get.mass(part)

                    part.position = part.position + vel

                    --x = x - dx * x * dt
                    local decel = Nodeworks.physics.airDrag + (part.decel or Vector.new())--vector*vector AND vector*scalar, waow!

                    local touchedTiles = Nodeworks.objects.get.touchedTiles(part, true, dt)

                    --for t, tile in ipairs(touchedTiles) do

                    --    local mat = Nodeworks.materials[tile.tile.d]

                    --    if mat then

                    --        if mat.tags['[solid]'] then

                    --            decel = decel + Nodeworks.physics.defaultGroundFriction * Nodeworks.physics.groundFrictionCoef

                    --        end

                    --    end

                    --end

                    part.velocity.x = part.velocity.x - decel.x * part.velocity.x * dt
                    part.velocity.y = part.velocity.y - decel.y * part.velocity.y * dt
                    --part.velocity = part.velocity - (part.velocity * decel * dt)

                    center = center + part.position

                    part.decel = Vector.new(0, 0) --* part.hoverDeceleration * s
                    
                end

                obj.position = center / #obj.parts

            end
        },
        {
            name = '[preBasics]',--put this BEFORE '[dynamic]'
            funct = function(obj, dt)

                for i, part in ipairs(obj.parts) do
                    
                    if part.frozen then

                        part.position = part.frozen

                        part.velocity = Vector.new()

                    end

                end

            end
        },
        {
            name = '[gravity]',
            funct = function(obj, dt)

                for i, part in ipairs(obj.parts) do

                    if not part.ignoreGravity then

                        local w = Nodeworks.objects.get.mass(part)

                        part.velocity = part.velocity + (Nodeworks.physics.gravity * dt * w)

                    end

                end

            end
        },
        {
            name = '[colidesWithTerrain]',
            funct = function(obj, dt)

                for i, part in ipairs(obj.parts) do

                    if not part.ignoreColisions then --circle

                        local ites = 16

                        local lastPos = part.position *1
                        local newPos = part.position * 1

                        for r = 1, ites do

                            if true then --THIS CODE WAS TAKEN FROM THE PREVIOUS NODEWORKS REMAKE ATTEMPT

                                local mass = Nodeworks.objects.get.mass(part)
                                
                                local vel = lerp(Vector.new(), part.velocity / mass, (ites-r)/ites)

                                local pos = newPos + vel

                                local x, y = round(pos.x), round(pos.y)
                    
                                local w, h = 4, 4

                                --if math.random(1, 2) == 1 then
                                --    w = 8
                                --end
                                --if math.random(1, 2) == 1 then
                                --    h = h * -1
                                --end
                    
                                for l = y - h/2, y + h/2 do
                                    for i = x - w/2, x + w/2 do

                                        local tile = Grid_getTile(Nodeworks.world.grid, i, l)

                                        if tile then
                    
                                            --local id = Grid_getTileData(grid, i, l)
                        
                                            local mat = Nodeworks.materials[tile.d]
                            
                                            if mat then
                        
                                                if mat.tags['[solid]'] then
                        
                                                -- local ext = Grid_getTileExtra(grid, i, l)
                        
                                                    local og = Vector.new(i, l)
                        
                                                    local ss = part.size + Nodeworks.config.physicsNodeRadius
                        
                                                    if tile.cs then

                                                        --Terminal.print('tile.cs exists')
                                                    
                                                        for i, eln in ipairs(tile.cs) do

                                                            --Terminal.print('['..i..']')
                        
                                                            local slices = 1
                        
                                                            for dd=1, slices do
                        
                                                                --local ln = og + (eln / 2) * (dd / slices)

                                                                local ln = closestPointOnLineSegment(og, og+eln, pos)
                        
                                                                if Vector.distance(ln, pos) < ss then

                                                                    --Terminal.print('distance is less than ss')
                        
                                                                    --part.velocity = Vector.new()
                        
                                                                    local part2 = {position = Vector.new(ln.x-0.1, ln.y)}
                        
                                                                    local dist = Vector.distance(newPos, part2.position)
                        
                                                                    --if dist > part.length then
                        
                                                                        local rot = Vector.getAngle(newPos, part2.position)
                        
                                                                        local c = (dist - ss) * 8
                        
                                                                        local decel = 4/ites
                        
                                                                        --part.velocity:restart()
                        
                                                                        part.velocity.x = part.velocity.x - decel * part.velocity.x * dt
                                                                        part.velocity.y = part.velocity.y - decel * part.velocity.y * dt
                        
                                                                        --part.decel = true

                                                                        local nn = newPos + Vector.sincos(rot) * (dist - (ss*1.1))
                        
                                                                        if Vector.distance(lastPos, nn) < 0.5 then

                                                                            newPos = nn

                                                                        end
                        
                                                                    --end
                        
                                                                end
                        
                                                            end
                        
                                                        end
                        
                                                    end
                        
                                                end
                        
                                            end
                    
                                        end

                                    end
                                end

                            end

                        end

                        part.position = newPos

                    end

                end

            end
        },
        {
            name = '[hover]',
            funct = function(obj, dt)

                local part = obj.head

                local height = part.hoverHeight
                local density = 4

                if obj.crouching then

                    height = part.crouchedHoverHeight

                end

                if (obj.crouching and obj.intensifier) or obj.ragdoll then

                    height = 0

                end

                part.reachesFloor = false

                for l = density, height * density do

                    local ny = l / density

                    local add = Vector.new(0, ny)

                    local touchedTiles = Nodeworks.objects.get.touchedTiles(part, false, dt, add)

                    local hit = false

                    if false then --THIS CODE WAS TAKEN FROM THE PREVIOUS NODEWORKS REMAKE ATTEMPT

                        local pos = part.position + add

                        local x, y = round(pos.x), round(pos.y)
            
                        local w, h = 8, 20
            
                        for l = y - h/2, y + h/2 do
                            for i = x - w/2, x + w/2 do

                                local tile = Grid_getTile(Nodeworks.world.grid, i, l)

                                if tile then
            
                                    --local id = Grid_getTileData(grid, i, l)
                
                                    local mat = Nodeworks.materials[tile.d]
                    
                                    if mat then
                
                                        if mat.tags['[solid]'] then
                
                                        -- local ext = Grid_getTileExtra(grid, i, l)
                
                                            local og = Vector.new(i, l)
                
                                            local ss = part.size + Nodeworks.config.physicsNodeRadius
                
                                            if tile.cs then

                                                --Terminal.print('tile.cs exists')
                                            
                                                for i, eln in ipairs(tile.cs) do

                                                    --Terminal.print('['..i..']')
                
                                                    local slices = 1
                
                                                    for dd=1, slices do
                
                                                        --local ln = og + (eln / 2) * (dd / slices)

                                                        local ln = closestPointOnLineSegment(og, og+eln, pos)

                                                        local dd = Vector.distance(ln, pos)
                
                                                        if dd < ss then
                                                            
                                                            hit = true

                                                            --local dd = Vector.distance(pos, ln) --tile.distanceFromPart

                                                            --if dd < part.hoverHeight then

                                                                --if dd > height then dd = height end

                                                                local s = (height-dd)--lerp(0, 1, )

                                                                local w = Nodeworks.objects.get.mass(part)
                                
                                                                --part.velocity = part.velocity + Vector.new(0, 1) * dt * part.hoverStrength * s * w

                                                                local idealPosition = pos + Vector.new(0, s)
                                                                local angle = Vector.getAngle(pos, idealPosition)

                                                                --local distanceToIdealPos = 1--part.hoverHeight-dd

                                                                --if not love.keyboard.isDown(keys['down']) then

                                                                    local addVel = Vector.sincos(angle) * part.hoverStrength * s * w * 1 * dt / 1

                                                                    part.velocity = part.velocity + addVel

                                                                    if addVel.y > 0 then

                                                                        local w = Nodeworks.objects.get.mass(part)

                                                                        part.velocity = part.velocity - (Nodeworks.physics.gravity * dt * w)

                                                                    end

                                                                --end

                                                            --end

                                                            part.decel = part.decel + Vector.new(1, 1) * part.hoverDeceleration-- * s
                                                            --part.decel.x = Nodeworks.physics.groundFrictionCoef
                                                            
                                                            part.reachesFloor = true
                                                            part.idealFootPosition = part.position + add

                                                            break
                
                                                        end
                
                                                    end

                                                    if hit then break end
                
                                                end
                
                                            end
                
                                        end
                
                                    end
            
                                end

                                if hit then break end

                            end

                            if hit then break end

                        end

                    else

                        for t, tile in ipairs(touchedTiles) do

                            local mat = Nodeworks.materials[tile.tile.d]

                            if mat then

                                if mat.tags['[solid]'] then

                                    hit = true

                                    local dd = tile.distanceFromPart

                                    --if dd < part.hoverHeight then

                                        if dd > height then dd = height end

                                        local s = (height-dd)--lerp(0, 1, )

                                        local w = Nodeworks.objects.get.mass(part)
        
                                        --part.velocity = part.velocity + Vector.new(0, 1) * dt * part.hoverStrength * s * w

                                        local idealPosition = part.position + Vector.new(0, s)
                                        local angle = Vector.getAngle(part.position, idealPosition)

                                        --local distanceToIdealPos = 1--part.hoverHeight-dd

                                        --if not love.keyboard.isDown(keys['down']) then

                                            local addVel = Vector.sincos(angle) * part.hoverStrength * s * w * 1 * dt

                                            part.velocity = part.velocity + addVel

                                            if addVel.y > 0 then

                                                local w = Nodeworks.objects.get.mass(part)

                                                part.velocity = part.velocity - (Nodeworks.physics.gravity * dt * w)

                                            end

                                        --end

                                    --end

                                    part.decel = part.decel + Vector.new(1, 1) * part.hoverDeceleration-- * s
                                    --part.decel.x = Nodeworks.physics.groundFrictionCoef
                                    
                                    part.reachesFloor = true

                                    local ny2 = (l+2) / density
                
                                    local add2 = Vector.new(0, ny2)

                                    part.idealFootPosition = part.position + add2

                                    break

                                end

                            end

                        end

                    end

                    if hit then
                        break
                    end

                end

                height = part.size*3

                if part.reachesFloor then

                    for l = density, height * density do

                        local ny = l / density

                        local add = Vector.new(0, -ny)

                        local touchedTiles = Nodeworks.objects.get.touchedTiles(part, false, dt, add)

                        local hit = false

                        for t, tile in ipairs(touchedTiles) do

                            local mat = Nodeworks.materials[tile.tile.d]

                            if mat then

                                if mat.tags['[solid]'] then

                                    hit = true

                                    local dd = tile.distanceFromPart

                                    --if dd < part.hoverHeight then

                                        if dd > height then dd = height end

                                        local s = (height-dd)--lerp(0, 1, )

                                        local w = Nodeworks.objects.get.mass(part)
        
                                        --part.velocity = part.velocity + Vector.new(0, 1) * dt * part.hoverStrength * s * w

                                        local idealPosition = part.position + Vector.new(0, -s)
                                        local angle = Vector.getAngle(part.position, idealPosition)

                                        --local distanceToIdealPos = 1--part.hoverHeight-dd

                                        --if not love.keyboard.isDown(keys['down']) then

                                            local addVel = Vector.sincos(angle) * part.secondaryHoverStrength * s * w * 1 * dt

                                            part.velocity = part.velocity + addVel

                                        --end

                                    --end

                                    --part.decel = part.decel + Vector.new(1, 1) * part.hoverDeceleration-- * s
                                    --part.decel.x = Nodeworks.physics.groundFrictionCoef
                                    
                                    part.reachesFloor = true
                                    --part.idealFootPosition = part.position + add

                                    break

                                end

                            end

                        end

                        if hit then
                            break
                        end

                    end

                end

            end
        },
        {
            name = '[player]',
            funct = function(obj, dt)

                if not obj.ragdoll then

                    local part = obj.head

                    part.mining = false
                    obj.crouching = false
                    obj.intensifier = false
                    local target = Vector.new()
                    local moving = false

                    if obj ~= player then

                        if not obj.randomTarget or math.random(1, 120) == 1 then
                            obj.randomTarget = part.position + Vector.random(0, 200)/10
                        end

                        if obj.following then

                            local angle = Vector.getAngle(obj.following.position, obj.position)

                            local idealPosition = obj.following.position + Vector.sincos(angle) * 12 / (1+(obj.sociability or 0))

                            obj.randomTarget = idealPosition

                            local dd = Vector.distance(obj.position, obj.following.position)

                            if math.random(1, round(30000/dd)) == 1 then

                                obj.following = nil

                            end

                        elseif math.random(1, 300) == 1 then

                            local potentialGuide = Nodeworks.objects.all[math.random(1, #Nodeworks.objects.all)]

                            if Vector.distance(obj.position, potentialGuide.position) < 20 then

                                if obj ~= potentialGuide and not potentialGuide.following then

                                    obj.following = potentialGuide

                                end

                            end

                        end

                    end

                    if obj.talk then

                        obj.tt = obj.tt or 1

                        obj.previousSound = obj.previousSound or 0

                        local nm = obj.talk.string

                        if #nm % 2 ~= 0 then
                            nm = "'"..nm
                        end

                        local id = math.floor(obj.tt)*2

                        if id > obj.previousSound then

                            if id <= #nm then

                                local sil = nm:sub(id-1,id-1)..nm:sub(id,id)

                                print(sil)

                                for l=1, 2 do

                                    local sound = obj.data.sounds[sil:sub(l,l)]

                                    if sound then
                                        sound:play()
                                        sound:setDirection( obj.position.x - camPos.x, obj.position.y - camPos.y, 0 )

                                        local d = 1+((Vector.distance(camPos, obj.position) / config['zoom'])/1)

                                        sound:setPitch(math.random(09, 11)/10)
                                        sound:setVolume(config['volume:global'] * config['volume:voice']/d)

                                    end

                                end

                            end

                            obj.previousSound = id

                        end

                        obj.tt = obj.tt + 8 * dt

                    end

                    if obj == player then

                        if love.keyboard.isDown(keys['up']) then
                            target.y = target.y - 1
                            moving = true
                        end

                        if love.keyboard.isDown(keys['down']) then
                            obj.crouching = true
                        end
                        
                        if love.keyboard.isDown(keys['left']) then
                            target.x = target.x - 1
                            moving = true
                        end
                        if love.keyboard.isDown(keys['right']) then
                            target.x = target.x + 1
                            moving = true
                        end

                        if love.keyboard.isDown(keys['intense']) then
                            obj.intensifier = true
                        end

                        if love.mouse.isDown(1) then

                            part.mining = true

                        end

                    else

                        --local dist = Vector.distance(part.position, obj.randomTarget)

                        local dx = math.abs(part.position.x - obj.randomTarget.x)
                        local dy = math.abs(part.position.y - obj.randomTarget.y)

                        if obj.randomTarget.y > part.position.y+2 then

                            obj.crouching = true

                        end

                        if dx > 2 then

                            local angle = Vector.getAngle(part.position, obj.randomTarget)

                            target = Vector.sincos(angle)
                            target.x = target.x / math.abs(target.x)

                            target.y = 0 --if target.y > 0 then target.y = 0 end
                            
                            moving = true

                        end

                    end

                    if moving then

                        local angle = Vector.getAngle(Vector.new(), target)

                        local speed = part.speed/2

                        if part.reachesFloor then
                            
                            speed = part.speed

                            if obj.intensifier then
                                speed = part.runSpeed
                            end

                        end

                        local force = Vector.sincos(angle) * speed * dt

                        if force.y < 0 then
                            if part.reachesFloor then
                                force.y = force.y * 2
                            else
                                force.y = force.y / 8
                            end
                        end

                        part.velocity = part.velocity + force

                    end

                    local tg = mouse.position

                    if obj == player then

                        tg = mouse.position

                    else

                        obj.eyeTarget = obj.eyeTarget or obj.position + Vector.random(2, 100)

                        obj.currentEyeTarget = obj.currentEyeTarget or obj.eyeTarget * 1

                        if obj.following then

                            if obj.lookAtGuide then

                                --obj.currentEyeTarget = obj.following.position * 1
                                obj.eyeTarget = obj.following.position * 1

                                if math.random(1, 800) == 1 then

                                    obj.lookAtGuide = false

                                end

                            elseif math.random(1, 120) == 1 then

                                obj.lookAtGuide = true

                            end

                        end

                        if math.random(1, 300) == 1 then
                            if math.random(1, 4) ~= 1 then

                                local tpart = Nodeworks.objects.parts.all[math.random(1, #Nodeworks.objects.parts.all)]

                                obj.eyeTarget = tpart.position + Vector.random(0, 4)
                                
                            else
                                obj.eyeTarget = obj.position + Vector.random(2, 100)
                            end
                        end

                        obj.currentEyeTarget = lerp(obj.currentEyeTarget, obj.eyeTarget, 10*dt)

                        tg = obj.currentEyeTarget

                    end

                    local part = obj.head

                    local angle = Vector.getAngle(part.position, tg)

                    part.rotation = angle

                    local distance = Vector.distance(part.position, tg)

                    local maxDist = 15

                    local limit = distance

                    if maxDist < limit then
                        limit = maxDist
                    end

                    local limitPos = Vector.sincos(angle) * limit

                    local density = 2

                    for i = density, limit * density do

                        --local ny = l / density

                        local t = i / (limit * density)

                        local add = lerp(Vector.new(), limitPos, t)--Vector.new(0, ny)

                        part.target = part.position + add

                        local touchedTiles = Nodeworks.objects.get.touchedTiles(part, false, dt, add)

                        local hit = false

                        for t, tile in ipairs(touchedTiles) do

                            local mat = Nodeworks.materials[tile.tile.d]

                            if mat then
                                if mat.tags['[solid]'] then

                                    if (tile.tile.lastFrame or 0) < frame then
                                        
                                        if part.mining then

                                            updateTerrain = true

                                            if not tile.tile.damage then tile.tile.damage = 0 end
                                            tile.tile.damage = tile.tile.damage + 4 * dt
                                            
                                            if not tile.tile.roughness then tile.tile.roughness = 0 end
                                            tile.tile.roughness = tile.tile.roughness + 8 * dt

                                            if tile.tile.damage >= mat.health then

                                                Nodeworks.objects.spawn(tile.position, 'matNode', mat)

                                                tile.tile.d = 'air'

                                            end

                                            tile.tile.lastFrame = frame

                                        end

                                        hit = true
                                        --break

                                    end

                                end
                            end

                        end

                        if hit then
                            break
                        end

                    end

                end

            end
        },
        {
            name = '[item]',
            funct = function(obj, dt)

                if love.keyboard.isDown(keys['grab']) then

                    for i, part in ipairs(obj.parts) do

                        local dist = Vector.distance(player.head.target, part.position)

                        if dist < 2 then

                            part.kill = player.inventory:tryAdd(part.mat.name, 1) --returns true if the item was added

                        end

                    end

                end

            end
        },
        {
            name = '[updateDataPage]', --PLACE THIS AT THEN END OF THE OBJ'S BEHAVIOR LIST
            funct = function(obj, dt)

                if obj.dataPage.list['objIsPlayer'] then

                    if obj == player then

                        obj.dataPage.list['objIsPlayer'].dataColor = obj.dataPage.colors.truth
                        obj.dataPage.list['objIsPlayer'].data = 'true'

                    else

                        obj.dataPage.list['objIsPlayer'].dataColor = obj.dataPage.colors.falsehood
                        obj.dataPage.list['objIsPlayer'].data = 'false'

                    end

                end

                if obj.dataPage.list['objSanity'] then

                    local t = obj.sanity / 100

                    local bs = Colors.red --(Colors.magenta + Colors.blue)/2 --bad sanity
                    local gs = Colors.green --good sanity

                    local color = Color.new(lerp(bs.r, gs.r, t), lerp(bs.g, gs.g, t), lerp(bs.b, gs.b, t))

                    obj.dataPage.list['objSanity'].dataColor = color

                end

                if obj.dataPage.list['objHeadAngle'] then

                    obj.dataPage.list['objHeadAngle'].data = obj.head.rotation

                end

            end
        },
        {
            name = '[partHandler]',
            funct = function(obj, dt)

                for i, part in ipairs(obj.parts) do

                    if part.aimTowards then

                        part.rotation = Vector.getAngle(part.position, part.aimTowards.position)

                    end

                end
                
                if obj.drags then

                    for n, node in ipairs(obj.drags) do
                        
                        local parent = node.parent
                        --local node = obj.body

                        local dragOffset = (node.dragOffset or Vector.new())

                        if node.rotateDragOffset then

                            local pp = node.root or node.parent

                            local pr = pp.rotation

                            if node.angleLimit then
                                if pr > node.angleLimit then
                                    pr = node.angleLimit
                                elseif pr < -node.angleLimit then
                                    pr = -node.angleLimit
                                end
                            end

                            if node.minimumAngle then
                                if math.abs(pr) < node.minimumAngle then
                                    pr = 0
                                end
                            end

                            local angle = pr + node.dragOffset.x

                            local coef = 1

                            if node.flipByAngle then
                                if pr < 0 then

                                    --dragOffset.x = -dragOffset.x 

                                    angle = -pr + node.dragOffset.x

                                    angle = angle + math.pi*1

                                    --coef = -coef

                                end
                            end

                            dragOffset = Vector.sincos(angle) * node.dragOffset.y * coef

                            if node.flipByAngle then
                                if pr < 0 then

                                    dragOffset.y = -dragOffset.y
                                    --dragOffset.x = -dragOffset.x

                                    --dragOffset.x = dragOffset.x - node.dragOffset.y

                                end
                            end

                        end

                        local parentPos = parent.position + dragOffset

                        local angle = Vector.getAngle(node.position, parentPos)
                        local distance = Vector.distance(node.position, parentPos)

                        local ideal1 = parentPos - Vector.sincos(angle) * node.idealDistanceFromParent

                        local idealPos = ideal1

                        if node.gravitate then

                            local ideal2 = parentPos + Vector.new(0, node.idealDistanceFromParent)
                            idealPos = (ideal1 + ideal2)/2

                        end

                        local angleToIdealPos = Vector.getAngle(node.position, idealPos)
                        local distanceToIdealPos = Vector.distance(node.position, idealPos)

                        local force = Vector.sincos(angleToIdealPos) * node.correctionForce * distanceToIdealPos * dt

                        local force2 = Vector.new()

                        if node.forceFromRoot then --used by hair

                            local root = node.root

                            local angle = root.rotation + node.forceFromRoot.x --Vector.getAngle(parentPos, node.position)

                            if root.rotation < 0 then

                                angle = root.rotation - node.forceFromRoot.x

                            end

                            local vecCoef = Vector.new(1, 1)

                            local f = node.forceFromRoot.y

                            local mass = Nodeworks.objects.get.mass(node)

                            force2 = (force2 + Vector.sincos(angle) * f * dt * mass) * vecCoef --vec*vec

                        end

                        if node.locked then

                            node.position = parentPos
                            node.velocity = Vector.new()

                        else

                            if node.inheritParentVelocity then --idfk

                                force = force + (parent.velocity / Nodeworks.objects.get.mass(parent))*Nodeworks.objects.get.mass(node)

                            end

                            node.velocity = node.velocity + force + force2

                            if node.affectParent then

                                parent.velocity = parent.velocity - (force + force2)/1

                                --parent.decel = parent.decel + (Vector.new(1, 1) * node.correctionDampening)

                            end

                            if node.shareVelocity then

                                if node.shareVelocityAverage then

                                    local nodeMass = Nodeworks.objects.get.mass(node)
                                    local parentMass = Nodeworks.objects.get.mass(parent)

                                    local avr = ((node.velocity/nodeMass) + (parent.velocity/parentMass))/2

                                    local t = node.shareVelocityCoeficient

                                    node.velocity = lerp(node.velocity, avr*nodeMass, t)
                                    parent.velocity = lerp(parent.velocity, avr*parentMass, t)

                                else

                                    local avr = ((node.velocity) + (parent.velocity))/2

                                    local t = node.shareVelocityCoeficient

                                    node.velocity = lerp(node.velocity, avr, t)
                                    parent.velocity = lerp(parent.velocity, avr, t)

                                end
                                
                            end

                            node.decel = node.decel + (Vector.new(1, 1) * node.correctionDampening)

                            if distanceToIdealPos > node.idealDistanceFromParent * 4 and not node.noHardCorrection then

                                node.position = idealPos
                                node.velocity = Vector.new()

                            end

                        end

                    end

                end
                if obj.limbs then

                    for n, node in ipairs(obj.limbs) do

                        local parent = node.parent--obj.foot.parent
                        local secondaryParent = node.secondaryParent-- or node.parent

                        if not secondaryParent then

                            Terminal.print('node ['..node.partIdInObj..'] from obj ['..node.obj.template..'] does not have a secondary parent set')

                        end

                        --local node = obj.foot

                        local off = node.stepOffset --or Vector.new()

                        if parent.idealFootPosition then

                            if not parent.footPosition then
                                parent.footPosition = {}
                            end
                            if not parent.footPosition[n] then
                                parent.footPosition[n] = parent.idealFootPosition + Vector.new()
                            end

                            local dist = Vector.distance(parent.footPosition[n], parent.idealFootPosition + off)

                            if dist > node.stepDistance then

                                local d = -2

                                --if parent.footPosition[n].x > parent.idealFootPosition.x then

                                --    d = -1

                                --end

                                local val = Vector.new(off.x * (d*1), 0)

                                parent.footPosition[n] = parent.idealFootPosition + val

                                node.verticalOffset = -2

                                if Vector.distance(node.position, secondaryParent.position + off) > node.stepDistance + 2 then

                                    parent.footPosition[n] = secondaryParent.position + val

                                    --if math.random(1, 2) == 1 then
                                    --    node.stepOffset = node.stepOffset * -1
                                    --end

                                end

                            end

                            --local angle = Vector.getAngle(node.position, parent.position)
                            --local distance = Vector.distance(node.position, parent.position)

                            node.verticalOffset = node.verticalOffset or 0
    
                            local idealPos = parent.footPosition[n] + Vector.new(0, node.verticalOffset) --parent.position - Vector.sincos(angle) * node.idealDistanceFromParent

                            if node.verticalOffset < 0 then

                                node.verticalOffset = node.verticalOffset + 30*dt
                                
                                if node.verticalOffset >= 0 then
    
                                    --obj.data.sounds.step

                                    if node.stepSound then

                                        local d = 1+((Vector.distance(camPos, node.position) / config['zoom'])*2)

                                        node.stepSound:setPitch(math.random(08, 12)/10)
                                        node.stepSound:setVolume(config['volume:global'] * config['volume:step'] / d)
                                        
                                        node.stepSound:setDirection( node.position.x - camPos.x, node.position.y - camPos.y, 0 )
        
                                        node.stepSound:play()

                                    end

                                end

                            end
                            if node.verticalOffset > 0 then

                                node.verticalOffset = 0

                            end

                            node.ignoreColisions = true
                            if node.anchor and not parent.reachesFloor then

                                local anchor = node.anchor

                                local dist = Vector.distance(anchor.position + off, node.position)

                                if dist >= node.maxDistFromAnchor or not parent.reachesFloor then

                                    node.notStepping = true
                                    node.ignoreColisions = false

                                    local angle = Vector.getAngle(anchor.position + off, node.position)

                                    local dd = node.maxDistFromAnchor

                                    idealPos = (anchor.position + off) + Vector.sincos(angle) * dd
                                    parent.footPosition[n] = idealPos

                                    --node.position = (anchor.position + off) + Vector.sincos(angle) * dd
                                    node.velocity = Vector.new()

                                end

                            end
    
                            local angleToIdealPos = Vector.getAngle(node.position, idealPos)
                            local distanceToIdealPos = Vector.distance(node.position, idealPos)

                            local mass = Nodeworks.objects.get.mass(node)
    
                            local force = Vector.sincos(angleToIdealPos) * (node.correctionForce * mass) * distanceToIdealPos * dt
    
                            node.velocity = node.velocity + force
    
                            node.decel = node.decel + (Vector.new(1, 1) * node.correctionDampening)

                        end

                    end

                end
                if obj.attachements then
                    for n, node in ipairs(obj.attachements) do

                        --local node = obj.eye
                        local parent = node.parent
                        local targetterParent = node.targetterParent

                        local angle = (node.angle or 0)--Vector.getAngle(parent.position, obj.head.target)

                        if targetterParent and not obj.ragdoll then

                            if targetterParent.rotation then
                                angle = targetterParent.rotation
                            else
                                angle = 0 + Vector.getAngle(parent.position, (targetterParent.target or Vector.new()))
                            end

                            node.angle = angle

                        end

                        node.position = parent.position + Vector.sincos((node.rotation or 0) + angle) * node.idealDistanceFromParent
                        node.velocity = Vector.new()

                    end
                end

            end
        },
        {
            name = '[constantForce]',
            funct = function(obj, dt)

                for i, part in ipairs(obj.parts) do

                    if part.constantForce then

                        part.velocity = part.velocity + part.constantForce * dt

                    end

                end

            end
        },
        {
            name = '[tool]',
            funct = function(obj, dt)

                for i, part in ipairs(obj.parts) do

                    if part.miningTool then

                        --Terminal.print('part is considered a mining tool')

                        local mod = Vector.distance(Vector.new(), part.velocity) * dt

                        if mod >= part.miningTool.activationModule then

                            local dmg = mod * part.miningTool.coeficient

                            local touchedTiles = Nodeworks.objects.get.touchedTiles(part, true, dt, nil, nil, part.miningTool.miningArea)

                            local hit = false

                            for t, tile in ipairs(touchedTiles) do

                                local mat = Nodeworks.materials[tile.tile.d]

                                if mat then
                                    if mat.tags['[solid]'] then

                                        if (tile.tile.lastFrame or 0) < frame then
                                            
                                            if true then

                                                updateTerrain = true

                                                if not tile.tile.damage then tile.tile.damage = 0 end
                                                tile.tile.damage = tile.tile.damage + dmg * dt
                                                
                                                if not tile.tile.roughness then tile.tile.roughness = 0 end
                                                tile.tile.roughness = tile.tile.roughness + (dmg*2) * dt

                                                if tile.tile.damage >= mat.health then

                                                    Nodeworks.objects.spawn(tile.position, 'matNode', mat)

                                                    tile.tile.d = 'air'

                                                end

                                                tile.tile.lastFrame = frame

                                            end

                                            hit = true
                                            --break

                                        end

                                    end
                                end

                            end

                        end

                    end

                end

            end
        }
    },
    templates = {
        {
            name = 'testObj',
            new = function(obj, position)

                obj.data = {
                    behaviors = {
                        '[gravity]',
                        '[colidesWithTerrain]',
                        '[preBasics]',
                        '[dynamic]',
                    },
                }

                local p1 = Kasi.new.part(obj, partTemplates.circle(obj))
                local p2 = Kasi.new.part(obj, partTemplates.circle(obj))

                for i, part in ipairs(obj.parts) do

                    part.size = part.size * math.random(15, 15)/10
                    
                end

                local w = (Nodeworks.objects.get.mass(p1) + Nodeworks.objects.get.mass(p2))/2

                Nodeworks.objects.springs.new(p1, p2, 16, w*0.5)

            end,
        },
        {
            name = 'box',
            new = function(obj, position)

                obj.data = {
                    behaviors = {
                        '[gravity]',
                        '[colidesWithTerrain]',
                        '[preBasics]',
                        '[dynamic]',
                    },
                }

                local p1 = Kasi.new.part(obj, partTemplates.circle(obj))
                local p2 = Kasi.new.part(obj, partTemplates.circle(obj))
                local p3 = Kasi.new.part(obj, partTemplates.circle(obj))
                local p4 = Kasi.new.part(obj, partTemplates.circle(obj))

                for i, part in ipairs(obj.parts) do

                    part.size = part.size * 1
                    
                end

                local w = (Nodeworks.objects.get.mass(p1) + Nodeworks.objects.get.mass(p2))/2

                local a = 6
                local b = w * 30

                Nodeworks.objects.springs.new(p1, p2, a, b)
                Nodeworks.objects.springs.new(p2, p3, a, b)
                Nodeworks.objects.springs.new(p3, p4, a, b)
                Nodeworks.objects.springs.new(p4, p1, a, b)

                Nodeworks.objects.springs.new(p1, p3, a, b)
                Nodeworks.objects.springs.new(p2, p4, a, b)

            end,
        },
        {
            name = 'matNode',
            new = function(obj, position, extra)

                obj.data = {
                    behaviors = {
                        '[gravity]',
                        '[colidesWithTerrain]',
                        '[preBasics]',
                        '[dynamic]',
                        '[item]',
                    },
                }

                local p1 = Kasi.new.part(obj, partTemplates.circle(obj))

                for i, part in ipairs(obj.parts) do

                    part.size = part.size * math.random(30, 50)/100

                    part.color = extra.color

                    part.mat = extra
                    
                end

            end,
        },
        {
            name = 'sikorani',
            new = function(obj, position, isPlayer, extraData)

                obj.data = {
                    behaviors = {
                        '[gravity]',
                        '[hover]',
                        '[player]',
                        '[constantForce]',
                        '[colidesWithTerrain]',
                        '[preBasics]',
                        '[dynamic]',
                        '[partHandler]',

                        '[updateDataPage]',
                    },
                    tags = {
                        ['[alive]'] = true,
                        ['[intelligent]'] = true,
                        ['[1eyes]'] = true,
                        ['[2protoEyes]'] = true,
                        ['[hasSanity]'] = true,
                        ['[organic]'] = true,
                    },
                }

                local r = 100
                local div = 10000

                Nodeworks.objects.reseed(obj)

                obj.lore = {}

                obj.lore.landmass = Rinototuko.landmassesIds[math.random(1, #Rinototuko.landmassesIds)]
                obj.lore.region = obj.lore.landmass.regions[math.random(1, #obj.lore.landmass.regions)]
                --obj.lore.region = Rinototuko.regions.major[Rinototuko.regions.majorIds[math.random(1, #Rinototuko.regions.majorIds)]]
                obj.lore.subregion = obj.lore.region.subregions[math.random(1, #obj.lore.region.subregions)]
                
                obj.lore.npcName = newName()
                obj.lore.npcName.middle = obj.lore.subregion.name

                if obj.lore.region.useBreivaeo then

                    obj.lore.npcName.first = Breivaeo.randomNames[math.random(1, #Breivaeo.randomNames)]
                    obj.lore.npcName.last = Breivaeo.randomNames[math.random(1, #Breivaeo.randomNames)]

                end

                Nodeworks.objects.reseed(obj)

                obj.sociability = math.random(0000, 1500)/1000
                
                Nodeworks.objects.reseed(obj)

                local c1 = obj.lore.region.skinColors[math.random(1, #obj.lore.region.skinColors)]
                local c2 = obj.lore.region.skinColors[math.random(1, #obj.lore.region.skinColors)]

                local t = math.random(1, 100)/100

                local color = Color.new(lerp(c1.r, c2.r, t), lerp(c1.g, c2.g, t), lerp(c1.b, c2.b, t))

                Nodeworks.objects.reseed(obj)

                obj.hair = {
                    data = {},
                    nodes = {},
                }

                local links = {}
                local length = math.random(0, 5)

                if extraData then
                    if extraData.hair then
                        if extraData.hair.mainStrandlength then

                            length = extraData.hair.mainStrandlength

                        end
                    end
                end

                for r = 1, length do

                    local link = Kasi.new.part(obj, partTemplates.circle(obj))
                    link.ignoreColisions = false

                    link.hair = {}
                    link.hair.partOfMainStrand = true
                    link.hair.angle = 0
                    link.hair.lengthAt = r
                    link.hair.strandLength = length

                    table.insert(obj.hair, link)

                    table.insert(links, link)

                end

                Nodeworks.objects.reseed(obj)

                obj.body = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.body.material = Nodeworks.materials['flesh']
                obj.foot = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.foot.material = Nodeworks.materials['flesh']
                obj.hand = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.hand.material = Nodeworks.materials['flesh']

                if math.random(1, 10) ~= 1 then
                    obj.shirt = Kasi.new.part(obj, partTemplates.circle(obj))
                    if math.random(1, 4) == 1 then
                        obj.robeExtention = Kasi.new.part(obj, partTemplates.circle(obj))
                    end
                end
                
                obj.inv = Kasi.new.part(obj, partTemplates.circle(obj))

                Nodeworks.objects.reseed(obj)
                
                if math.random(1, 5) ~= 1 then
                    
                    obj.hasPants = true

                else
                    
                    if obj.shirt then
                            
                        if not obj.robeExtention and math.random(1, 4) ~= 1 then
                            obj.robeExtention = Kasi.new.part(obj, partTemplates.circle(obj))
                        end

                    end

                end

                obj.head = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.head.material = Nodeworks.materials['flesh']
                obj.eye = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.eye.material = Nodeworks.materials['flesh']

                Nodeworks.objects.reseed(obj)
                
                local links2 = {}

                local range = math.random(4, 8)

                if math.random(2, 8) == 1 then range = 0 end

                if extraData then
                    if extraData.hair then
                        if extraData.hair.range then

                            range = extraData.hair.range

                        end
                    end
                end

                local simetric = true

                --if math.random(2, 4) == 1 then --yeah, this was disabled a while ago
                --    simetric = false
                --end

                if true then --used to be "simetric", but that was causing issues and/or looked ugly

                    local shortHair = false

                    if math.random(1, 2) == 1 then
                        shortHair = true
                    end

                    for l = 0, range do

                        local t = 1-(l / range)

                        local div = 100

                        local min = lerp(1, 5, t)*div
                        local max = lerp(2, 8, t)*div

                        local length = math.random(min, max)/div
                        
                        if shortHair then
                            min = lerp(1, 3, t)*div
                            max = lerp(2, 4, t)*div
    
                            length = math.random(min, max)/div
                        end

                        if extraData then
                            if extraData.hair then

                                if extraData.hair.averageLength and extraData.hair.lengthVariance then

                                    local m1 = extraData.hair.averageLength - extraData.hair.lengthVariance
                                    local m2 = extraData.hair.averageLength

                                    local ma1 = extraData.hair.averageLength
                                    local ma2 = extraData.hair.averageLength + extraData.hair.lengthVariance

                                    min = lerp(m1, m2, t)*div
                                    max = lerp(ma1, ma2, t)*div
            
                                    length = math.random(min, max)/div

                                end

                            end
                        end

                        local layer1 = {}
                        local layer2 = {}

                        --if l > 0 then

                            --for r = 1, 0 do

                            --    local link = Kasi.new.part(obj, partTemplates.circle(obj))
                            --    table.insert(layer1, link)

                            --end

                        --if l > 0 then
                            for r = 1, length do

                                local link = Kasi.new.part(obj, partTemplates.circle(obj))
                                table.insert(layer2, link)

                                link.ignoreColisions = true

                                link.hair = {}
                                link.hair.partOfMainStrand = false
                                link.hair.angle = 0
                                link.hair.lengthAt = r
                                link.hair.strandLength = length
            
                                table.insert(obj.hair, link)

                            end

                        --end

                        --table.insert(links2, layer)

                        links2[l] = layer1
                        
                        --if l > 0 then
                            links2[-l] = layer2
                        --end

                    end

                else

                    for l = -range, range do

                        local length = math.random(2, 4)
                        
                        if math.random(1, 2) == 1 then
                            length = math.random(1, 2)
                        end

                        local layer1 = {}

                        for r = 1, length do

                            local link = Kasi.new.part(obj, partTemplates.circle(obj))
                            table.insert(layer1, link)

                            link.hair = {}
                            link.hair.partOfMainStrand = false
                            link.hair.angle = 0
                            link.hair.lengthAt = r
                            link.hair.strandLength = length
        
                            table.insert(obj.hair, link)

                        end

                        --table.insert(links2, layer)

                        links2[l] = layer1

                    end

                end

                Nodeworks.objects.reseed(obj)

                obj.head.size = 1.2
                obj.head.hoverHeight = math.random(075, 090)/10--8
                obj.head.crouchedHoverHeight = obj.head.hoverHeight / 1.5
                obj.head.hoverStrength = -2
                obj.head.secondaryHoverStrength = obj.head.hoverStrength * 2
                obj.head.hoverDeceleration = 8
                obj.head.speed = 20
                obj.head.runSpeed = 40
                obj.head.color = Colors.light
                
                obj.eye.size = obj.head.size/2
                obj.eye.idealDistanceFromParent = obj.head.size - obj.eye.size/1.5
                --obj.eye.speed = 20
                obj.eye.parent = obj.head
                obj.eye.targetterParent = obj.head
                obj.eye.angle = 0

                obj.body.size = 1.4
                obj.body.idealDistanceFromParent = obj.head.hoverHeight/3 --- (obj.body.size*4) - 0.1
                obj.body.correctionForce = 60
                obj.body.correctionDampening = 16
                obj.body.parent = obj.head
                obj.body.color = Colors.light
                obj.body.gravitate = true
                obj.body.affectParent = false

                obj.inv.size = 0.25
                obj.inv.idealDistanceFromParent = 4 --- (obj.body.size*4) - 0.1
                obj.inv.correctionForce = 1
                obj.inv.correctionDampening = 8
                obj.inv.parent = obj.head
                obj.inv.color = Colors.light
                obj.inv.gravitate = false
                obj.inv.affectParent = false
                obj.inv.skipColor = true
                obj.inv.ignoreColisions = true
                obj.inv.ignoreGravity = true

                obj.inventory = Containers.new(position * 1, Vector.new(10, 3), obj.inv)

                Nodeworks.objects.reseed(obj)
                obj.invType = math.random(1, 2)
                Nodeworks.objects.reseed(obj)

                if obj.shirt then

                    obj.shirt.size = 1.4
                    obj.shirt.idealDistanceFromParent = obj.head.hoverHeight/3 --- (obj.body.size*4) - 0.1
                    obj.shirt.correctionForce = 60
                    obj.shirt.correctionDampening = 16
                    obj.shirt.parent = obj.head
                    obj.shirt.color = Colors.light
                    obj.shirt.gravitate = true

                    if obj.robeExtention then
                        obj.robeExtention.size = 1.8
                        obj.robeExtention.idealDistanceFromParent = 1.5 --- (obj.body.size*4) - 0.1
                        obj.robeExtention.correctionForce = 60
                        obj.robeExtention.correctionDampening = 16
                        obj.robeExtention.parent = obj.shirt
                        obj.robeExtention.color = Colors.light
                        obj.robeExtention.gravitate = true
                        --obj.robeExtention.noHardCorrection = true
                    end
        
                end

                local ss = 0.5

                obj.foot.size = 0.6
                obj.foot.stepDistance = 3
                obj.foot.stepOffset = Vector.new(-1, 0) * ss
                obj.foot.correctionForce = 40
                obj.foot.correctionDampening = 80
                obj.foot.parent = obj.head
                obj.foot.color = Colors.light
                obj.foot.anchor = obj.body
                obj.foot.maxDistFromAnchor = obj.foot.stepDistance * 1.1
                obj.foot.ignoreColisions = true
                obj.foot.stepSound = love.audio.newSource(root.."sounds/step1.wav", "static")
                obj.foot.secondaryParent = obj.body

                obj.hand.size = 0.6
                obj.hand.stepDistance = 3
                obj.hand.stepOffset = Vector.new(1, 0) * ss
                obj.hand.correctionForce = 40
                obj.hand.correctionDampening = 80
                obj.hand.parent = obj.head
                obj.hand.color = Colors.light
                obj.hand.anchor = obj.body
                obj.hand.maxDistFromAnchor = obj.hand.stepDistance * 1.1
                obj.hand.ignoreColisions = true
                obj.hand.stepSound = love.audio.newSource(root.."sounds/step1.wav", "static")
                obj.hand.secondaryParent = obj.body

                obj.limbs = {
                    obj.foot,
                    obj.hand,
                }
                obj.drags = {
                    obj.body,
                    obj.inv,
                }
                obj.attachements = {
                    obj.eye,
                }
                
                if obj.shirt then

                    table.insert(obj.drags, obj.shirt)

                end
                if obj.robeExtention then

                    table.insert(obj.drags, obj.robeExtention)

                end

                Nodeworks.objects.reseed(obj)

                local hc1 = Nodeworks.objects.colors.hairs[math.random(1, #Nodeworks.objects.colors.hairs)]
                local hc2 = Nodeworks.objects.colors.hairs[math.random(1, #Nodeworks.objects.colors.hairs)]

                local ht = math.random(1, 100)/100

                --local hairColor = Color.new(lerp(hc1.r, hc2.r, ht), lerp(hc1.g, hc2.g, ht), lerp(hc1.b, hc2.b, ht))

                local alreadyHasHairColor = false

                if extraData then

                    if extraData.hair then

                        if extraData.hair.color then

                            alreadyHasHairColor = true
                            obj.hair.color = extraData.hair.color

                        end

                    end

                end

                if not alreadyHasHairColor then

                    obj.hair.color = Color.new(lerp(hc1.r, hc2.r, ht), lerp(hc1.g, hc2.g, ht), lerp(hc1.b, hc2.b, ht))

                end

                local sizeNorm = math.random(075, 150)/100
                local sizeDDiv = math.random(3, 6)
                for r = 1, #links do

                    local link = links[r]

                    if r == 1 then link.parent = obj.head end

                    link.size =sizeNorm/(1+r/sizeDDiv)

                    local mass = Nodeworks.objects.get.mass(link)

                    link.idealDistanceFromParent = link.size*2 --- (link.size*4) - 0.1
                    link.correctionForce = 20 * mass
                    link.correctionDampening = 16
                    link.parent = link.parent or links[r-1]
                    --link.root = obj.eye
                    --link.color = Colors.light
                    link.gravitate = false
                    link.material = Nodeworks.materials['hair']
                    
                    if r > 1 then
                        link.affectParent = true
                    end

                    --link.ignoreColisions = true

                    table.insert(obj.drags, link)
                    
                    link.colorCoef = 1/(1+r/16)

                    Kanesiti.ties.new(link, link.parent, obj.hair.color)
                    link.color = obj.hair.color

                    link.skipColor = true

                end

                for i, part in ipairs(obj.parts) do

                    part.size = part.size * 1 --math.random(15, 15)/10
                    part.decel = Vector.new(0, 0)

                    if not part.skipColor then

                        part.color = color-- * (part.colorCoef or 1)
                        part.color.a = 1

                    end
                    
                end

                Nodeworks.objects.reseed(obj)
                
                obj.eye.color = (Colors.char + Colors.black)/2

                local sc1 = Nodeworks.objects.colors.clothes[math.random(1, #Nodeworks.objects.colors.clothes)]
                local sc2 = Nodeworks.objects.colors.clothes[math.random(1, #Nodeworks.objects.colors.clothes)]

                local st = math.random(1, 100)/100
                local shirtColor = Color.new(lerp(sc1.r, sc2.r, st), lerp(sc1.g, sc2.g, st), lerp(sc1.b, sc2.b, st))
                
                local pc1 = Nodeworks.objects.colors.clothes[math.random(1, #Nodeworks.objects.colors.clothes)]
                local pc2 = Nodeworks.objects.colors.clothes[math.random(1, #Nodeworks.objects.colors.clothes)]

                local pt = math.random(1, 100)/100
                local pantsColor = Color.new(lerp(pc1.r, pc2.r, st), lerp(pc1.g, pc2.g, st), lerp(pc1.b, pc2.b, pt))

                if obj.shirt then

                    obj.shirt.color = shirtColor * 1

                    if obj.robeExtention then

                        obj.robeExtention.color = shirtColor * 1
                        obj.robeExtention.dontDraw = true

                    else

                        obj.shirt.dontDraw = true

                    end

                end

                if obj.shirt then
                    obj.body.dontDraw = true
                else
                    Kanesiti.ties.new(obj.body, obj.head, color, true, true, 0.5)
                end

                Kanesiti.ties.new(obj.body, obj.foot, color)

                if obj.hasPants then
                    local tie = Kanesiti.ties.new(obj.body, obj.foot, pantsColor, true, false, obj.body.size*0.8, 0.75)
                    tie.drawOnSecondPart = true
                end
                Kanesiti.ties.new(obj.body, obj.hand, color)
                if obj.hasPants then
                    local tie = Kanesiti.ties.new(obj.body, obj.hand, pantsColor, true, false, obj.body.size*0.8, 0.75)
                    tie.drawOnSecondPart = true
                end
                
                if obj.shirt then

                    if obj.robeExtention then

                        Kanesiti.ties.new(obj.shirt, obj.head, shirtColor, true, false, 0.75, 0.75, -0)

                        Kanesiti.ties.new(obj.robeExtention, obj.shirt, shirtColor)

                    else

                        Kanesiti.ties.new(obj.shirt, obj.head, shirtColor, true, false, 0.75, 0.75, -0.5, 1.25)

                    end

                end

                local curlyness = 0--math.random(0, 10)/1

                Nodeworks.objects.reseed(obj)
                
                for l = -range, range do

                    local layer = links2[l]

                    local sizeNorm = math.random(040, 060)/100
                    local sizeDDiv = math.random(2, 4)
                    for r = 1, #layer do

                        local link = layer[r]

                        link.size =sizeNorm/(1+r/sizeDDiv)

                        if r == 1 then
                            link.parent = obj.head
                            link.idealDistanceFromParent = link.parent.size*1
                        else
                            link.idealDistanceFromParent = link.size*2
                        end

                        local mass = Nodeworks.objects.get.mass(link)

                        link.correctionForce = 50 * mass
                        link.correctionDampening = 32
                        link.parent = link.parent or layer[r-1]
                        link.material = Nodeworks.materials['hair']
                        
                        if r > 1 then
                            link.affectParent = true
                        end

                        table.insert(obj.drags, link)

                        local cc = obj.hair.color
                        
                        link.colorCoef = 1/(1+r/32)

                        local c = cc-- * link.colorCoef
                        c.a = 1

                        if r > 1 then
                            Kanesiti.ties.new(link, link.parent, obj.hair.color)
                        else

                            link.constantForce = Vector.new(0, -curlyness / r) * mass

                            local angle = ((l/range)*math.pi/1.5) + math.pi

                            link.dragOffset = Vector.new(angle, link.parent.size)

                            link.rotateDragOffset = true

                            link.angleLimit = math.pi--/2
                            link.minimumAngle = 0--math.pi/1.1
                            link.flipByAngle = true

                            link.locked = true

                        end

                        link.color = obj.hair.color

                        link.skipColor = true

                    end

                end

                Nodeworks.objects.reseed(obj)

                Nodeworks.templates['dataPage'](obj, position, isPlayer)

                obj.data.sounds = {
                    step = love.audio.newSource(root.."sounds/step1.wav", "static"),
                    ['i'] = love.audio.newSource(root.."sounds/koranike/sil/i.wav", "static"),
                    ['a'] = love.audio.newSource(root.."sounds/koranike/sil/a.wav", "static"),
                    ['e'] = love.audio.newSource(root.."sounds/koranike/sil/e.wav", "static"),
                    ['o'] = love.audio.newSource(root.."sounds/koranike/sil/o.wav", "static"),
                    ['u'] = love.audio.newSource(root.."sounds/koranike/sil/u.wav", "static"),
                    ['&'] = love.audio.newSource(root.."sounds/koranike/sil/&.wav", "static"),
                    
                    ['r'] = love.audio.newSource(root.."sounds/koranike/sil/r.wav", "static"),
                    ['n'] = love.audio.newSource(root.."sounds/koranike/sil/n.wav", "static"),
                    ['b'] = love.audio.newSource(root.."sounds/koranike/sil/b.wav", "static"),
                    ['k'] = love.audio.newSource(root.."sounds/koranike/sil/k.wav", "static"),
                    ['t'] = love.audio.newSource(root.."sounds/koranike/sil/t.wav", "static"),
                    ['v'] = love.audio.newSource(root.."sounds/koranike/sil/v.wav", "static"),
                    ['p'] = love.audio.newSource(root.."sounds/koranike/sil/p.wav", "static"),
                    ['s'] = love.audio.newSource(root.."sounds/koranike/sil/s.wav", "static"),
                }

                --obj.talk = {
                --    string = string.lower(obj.lore.npcName.first .. ' ' .. obj.lore.npcName.middle .. ' ' .. obj.lore.npcName.last),
                --}

            end,
        },
        {
            name = 'tosonirani', --tokoni + sikorani
            new = function(obj, position, isPlayer)

                obj.data = {
                    behaviors = {
                        '[gravity]',
                        '[hover]',
                        '[player]',
                        '[constantForce]',
                        '[colidesWithTerrain]',
                        '[preBasics]',
                        '[dynamic]',
                        '[partHandler]',

                        '[updateDataPage]',
                    },
                    tags = {
                        ['[alive]'] = true,
                        ['[intelligent]'] = true,
                        ['[1eyes]'] = true,
                        ['[2protoEyes]'] = true,
                        ['[hasSanity]'] = true,
                        ['[organic]'] = true,
                    },
                }

                local r = 100
                local div = 10000

                Nodeworks.objects.reseed(obj)

                Nodeworks.objects.reseed(obj)

                obj.sociability = math.random(0000, 0750)/1000

                Nodeworks.objects.reseed(obj)

                local c1 = (Colors.skins.depths + Colors.skins.depths + Colors.skins.insane)/3
                local c2 = (Colors.skins.insane + Colors.skins.insane + Colors.skins.depths)/3

                local t = math.random(1, 100)/100

                local color = Color.new(lerp(c1.r, c2.r, t), lerp(c1.g, c2.g, t), lerp(c1.b, c2.b, t))

                obj.body = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.foot = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.hand = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.head = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.eye = Kasi.new.part(obj, partTemplates.circle(obj))
                
                local links2 = {}

                local range = math.random(4, 8)

                if math.random(2, 8) == 1 then range = 0 end

                local simetric = true

                if math.random(2, 4) == 1 then
                    simetric = false
                end

                if simetric then

                    local shortHair = false

                    if math.random(1, 2) == 1 then
                        shortHair = true
                    end

                    for l = 0, range do

                        local t = 1-(l / range)

                        local div = 100

                        local min = lerp(1, 4, t)*div
                        local max = lerp(2, 5, t)*div

                        local length = math.random(min, max)/div
                        
                        if shortHair then
                            min = lerp(1, 3, t)*div
                            max = lerp(2, 4, t)*div
    
                            length = math.random(min, max)/div
                        end

                        local layer1 = {}
                        local layer2 = {}

                        --if l > 0 then

                            --for r = 1, 0 do

                            --    local link = Kasi.new.part(obj, partTemplates.circle(obj))
                            --    table.insert(layer1, link)

                            --end

                        --if l > 0 then
                            for r = 1, length do

                                local link = Kasi.new.part(obj, partTemplates.circle(obj))
                                table.insert(layer2, link)

                                --link.ignoreColisions = true

                            end

                        --end

                        --table.insert(links2, layer)

                        links2[l] = layer1
                        
                        --if l > 0 then
                            links2[-l] = layer2
                        --end

                    end

                else

                    for l = -range, range do

                        local length = math.random(2, 4)
                        
                        if math.random(1, 2) == 1 then
                            length = math.random(1, 2)
                        end

                        local layer1 = {}

                        for r = 1, length do

                            local link = Kasi.new.part(obj, partTemplates.circle(obj))
                            table.insert(layer1, link)

                        end

                        --table.insert(links2, layer)

                        links2[l] = layer1

                    end

                end

                obj.head.size = 1.2
                --obj.head.hoverHeight = 7
                obj.head.hoverHeight = math.random(065, 080)/10
                obj.head.crouchedHoverHeight = obj.head.hoverHeight / 1.5
                obj.head.hoverStrength = -2
                obj.head.secondaryHoverStrength = obj.head.hoverStrength * 2
                obj.head.hoverDeceleration = 8
                obj.head.speed = 20
                obj.head.runSpeed = 40
                obj.head.color = Colors.light
                
                obj.eye.size = obj.head.size/2.5
                obj.eye.idealDistanceFromParent = obj.head.size - obj.eye.size/1.5
                --obj.eye.speed = 20
                obj.eye.parent = obj.head
                obj.eye.targetterParent = obj.head
                obj.eye.angle = 0

                obj.body.size = 1.4
                obj.body.idealDistanceFromParent = obj.head.hoverHeight/3 --- (obj.body.size*4) - 0.1
                obj.body.correctionForce = 60
                obj.body.correctionDampening = 16
                obj.body.parent = obj.head
                obj.body.color = Colors.light
                obj.body.gravitate = true
                obj.body.affectParent = false

                if obj.shirt then
                    obj.shirt.size = 1.4
                    obj.shirt.idealDistanceFromParent = obj.head.hoverHeight/3 --- (obj.body.size*4) - 0.1
                    obj.shirt.correctionForce = 60
                    obj.shirt.correctionDampening = 16
                    obj.shirt.parent = obj.head
                    obj.shirt.color = Colors.light
                    obj.shirt.gravitate = true
                end

                local ss = 0.5

                obj.foot.size = 0.6
                obj.foot.stepDistance = 3
                obj.foot.stepOffset = Vector.new(-1, 0) * ss
                obj.foot.correctionForce = 40
                obj.foot.correctionDampening = 80
                obj.foot.parent = obj.head
                obj.foot.color = Colors.light
                obj.foot.anchor = obj.body
                obj.foot.maxDistFromAnchor = obj.foot.stepDistance * 1.1
                obj.foot.ignoreColisions = true
                obj.foot.stepSound = love.audio.newSource(root.."sounds/step1.wav", "static")
                obj.foot.secondaryParent = obj.body

                obj.hand.size = 0.6
                obj.hand.stepDistance = 3
                obj.hand.stepOffset = Vector.new(1, 0) * ss
                obj.hand.correctionForce = 40
                obj.hand.correctionDampening = 80
                obj.hand.parent = obj.head
                obj.hand.color = Colors.light
                obj.hand.anchor = obj.body
                obj.hand.maxDistFromAnchor = obj.hand.stepDistance * 1.1
                obj.hand.ignoreColisions = true
                obj.hand.stepSound = love.audio.newSource(root.."sounds/step1.wav", "static")
                obj.hand.secondaryParent = obj.body

                obj.limbs = {
                    obj.foot,
                    obj.hand,
                }
                obj.drags = {
                    obj.body,
                }
                obj.attachements = {
                    obj.eye,
                }
                
                if obj.shirt then

                    table.insert(obj.drags, obj.shirt)

                end

                local hc1 = (color + color + Nodeworks.objects.colors.hairs[math.random(1, #Nodeworks.objects.colors.hairs)])/3
                local hc2 = (color + color + Nodeworks.objects.colors.hairs[math.random(1, #Nodeworks.objects.colors.hairs)])/3

                local ht = math.random(1, 100)/100

                local hairColor = Color.new(lerp(hc1.r, hc2.r, ht), lerp(hc1.g, hc2.g, ht), lerp(hc1.b, hc2.b, ht))

                for i, part in ipairs(obj.parts) do

                    part.size = part.size * 1 --math.random(15, 15)/10
                    part.decel = Vector.new(0, 0)

                    if not part.skipColor then

                        part.color = color * (part.colorCoef or 1)
                        part.color.a = 1

                    end
                    
                end
                
                obj.eye.color = (Colors.char + Colors.black + Colors.light)/3

                local sc1 = Nodeworks.objects.colors.clothes[math.random(1, #Nodeworks.objects.colors.clothes)]
                local sc2 = Nodeworks.objects.colors.clothes[math.random(1, #Nodeworks.objects.colors.clothes)]

                local st = math.random(1, 100)/100
                local shirtColor = Color.new(lerp(sc1.r, sc2.r, st), lerp(sc1.g, sc2.g, st), lerp(sc1.b, sc2.b, st))
                
                local pc1 = Nodeworks.objects.colors.clothes[math.random(1, #Nodeworks.objects.colors.clothes)]
                local pc2 = Nodeworks.objects.colors.clothes[math.random(1, #Nodeworks.objects.colors.clothes)]

                local pt = math.random(1, 100)/100
                local pantsColor = Color.new(lerp(pc1.r, pc2.r, st), lerp(pc1.g, pc2.g, st), lerp(pc1.b, pc2.b, pt))

                --local shirtColor = Colors.red

                if obj.shirt then
                    obj.shirt.color = shirtColor * 1
                    --obj.shirt.color.a = 0 --invisible
                    obj.shirt.dontDraw = true
                end

                if obj.shirt or obj.hasPants then
                    --obj.body.color.a = 0
                    obj.body.dontDraw = true
                end

                --Kanesiti.ties.new(obj.head, obj.body, Colors.light, true, true, 0.5)
                Kanesiti.ties.new(obj.body, obj.head, color, true, true, 0.5)
                Kanesiti.ties.new(obj.body, obj.foot, color)
                if obj.hasPants then
                    Kanesiti.ties.new(obj.body, obj.foot, pantsColor, true, false, obj.body.size*0.8, 0.75)
                end
                Kanesiti.ties.new(obj.body, obj.hand, color)
                if obj.hasPants then
                    Kanesiti.ties.new(obj.body, obj.hand, pantsColor, true, false, obj.body.size*0.8, 0.75)
                end

                local curlyness = 0--math.random(0, 10)/1
                
                for l = -range, range do

                    local layer = links2[l]

                    local sizeNorm = 0.2
                    local sizeDDiv = 4
                    for r = 1, #layer do

                        local link = layer[r]

                        link.size = sizeNorm/(1+r/sizeDDiv)

                        if r == 1 then
                            link.parent = obj.head
                            link.idealDistanceFromParent = link.parent.size*1
                        else
                            link.idealDistanceFromParent = 0.25/4
                        end

                        local mass = Nodeworks.objects.get.mass(link)

                        --link.idealDistanceFromParent = link.size*2 --- (link.size*4) - 0.1
                        link.correctionForce = 50 * mass
                        link.correctionDampening = 40
                        link.parent = link.parent or layer[r-1]
                        link.noHardCorrection = true
                        --link.color = Colors.light
                        --link.gravitate = true
                        
                        if r > 1 then
                            link.affectParent = true
                        end

                        --link.ignoreColisions = true

                        table.insert(obj.drags, link)

                        local cc = hairColor
                        
                        link.colorCoef = 1/(1+r/8)

                        local c = cc * link.colorCoef
                        c.a = 1

                        local angle = ((l/range)*math.pi/4) + math.pi*0.25

                        link.root = obj.head
                        link.forceFromRoot = Vector.new(angle, 20) --(angle, force)
                        if r > 1 then
                            Kanesiti.ties.new(link, link.parent, c)
                            --Kanesiti.ties.new(link.parent, link, c)
                            link.ignoreGravity = true
                        else

                            --Kanesiti.ties.new(link, link.parent, c, true, true, link.size)

                            --link.constantForce = Vector.sincos(angle) * 10 * mass

                            link.dragOffset = Vector.new(angle, link.parent.size)--Vector.sincos(angle) * link.parent.size

                            link.rotateDragOffset = true

                            link.angleLimit = math.pi--/2
                            link.minimumAngle = 0--math.pi/1.1
                            link.flipByAngle = true

                            link.locked = true

                        end

                        link.angleLimit = math.pi--/2
                        link.minimumAngle = 0--math.pi/1.1
                        link.flipByAngle = true

                        link.color = c

                        link.skipColor = true

                    end

                end
                
                if obj.shirt then
                    Kanesiti.ties.new(obj.shirt, obj.head, shirtColor, true, false, 0.75, 0.75, -0.5, 1.25)
                end

                --Kanesiti.ties.new(obj.shirt, obj.head, shirtColor)

                --local w = (Nodeworks.objects.get.mass(p1) + Nodeworks.objects.get.mass(p2))/2

                --Nodeworks.objects.springs.new(p1, p2, 16, w*1)

                Nodeworks.templates['dataPage'](obj, position, isPlayer)

                obj.data.sounds = {
                    step = love.audio.newSource(root.."sounds/step1.wav", "static"),
                    ['i'] = love.audio.newSource(root.."sounds/koranike/sil/i.wav", "static"),
                    ['a'] = love.audio.newSource(root.."sounds/koranike/sil/a.wav", "static"),
                    ['e'] = love.audio.newSource(root.."sounds/koranike/sil/e.wav", "static"),
                    ['o'] = love.audio.newSource(root.."sounds/koranike/sil/o.wav", "static"),
                    ['u'] = love.audio.newSource(root.."sounds/koranike/sil/u.wav", "static"),
                    ['&'] = love.audio.newSource(root.."sounds/koranike/sil/&.wav", "static"),
                    
                    ['r'] = love.audio.newSource(root.."sounds/koranike/sil/r.wav", "static"),
                    ['n'] = love.audio.newSource(root.."sounds/koranike/sil/n.wav", "static"),
                    ['b'] = love.audio.newSource(root.."sounds/koranike/sil/b.wav", "static"),
                    ['k'] = love.audio.newSource(root.."sounds/koranike/sil/k.wav", "static"),
                    ['t'] = love.audio.newSource(root.."sounds/koranike/sil/t.wav", "static"),
                    ['v'] = love.audio.newSource(root.."sounds/koranike/sil/v.wav", "static"),
                    ['p'] = love.audio.newSource(root.."sounds/koranike/sil/p.wav", "static"),
                    ['s'] = love.audio.newSource(root.."sounds/koranike/sil/s.wav", "static"),
                }

                --obj.talk = {
                --    string = string.lower(obj.lore.npcName.first .. ' ' .. obj.lore.npcName.middle .. ' ' .. obj.lore.npcName.last),
                --}

            end,
        },
        {
            name = 'pick',
            new = function(obj, position, extra)

                obj.data = {
                    behaviors = {
                        '[gravity]',
                        '[tool]',
                        '[colidesWithTerrain]',
                        '[preBasics]',
                        '[dynamic]',
                        '[partHandler]',
                    },
                }

                obj.hilt = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.hilt.mat = extra.hilt

                obj.head = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.head.mat = extra.head
                obj.headLeft = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.headLeft.mat = extra.head
                obj.headRight = Kasi.new.part(obj, partTemplates.circle(obj))
                obj.headRight.mat = extra.head

                obj.head.parent = obj.hilt
                obj.head.size = 0.9
                obj.head.idealDistanceFromParent = 6 --- (obj.body.size*4) - 0.1
                obj.head.correctionForce = 20
                obj.head.correctionDampening = 1
                obj.head.color = Colors.light
                obj.head.gravitate = false
                obj.head.affectParent = true
                obj.head.inheritParentVelocity = false
                obj.head.aimTowards = obj.hilt
                obj.head.shareVelocity = true
                obj.head.shareVelocityAverage = true
                obj.head.shareVelocityCoeficient = 1/8

                obj.hilt.parent = obj.head
                obj.hilt.size = 0.6
                obj.hilt.idealDistanceFromParent = obj.head.idealDistanceFromParent --- (obj.body.size*4) - 0.1
                obj.hilt.correctionForce = obj.head.correctionForce
                obj.hilt.correctionDampening = 0
                obj.hilt.color = Colors.light
                obj.hilt.gravitate = false
                obj.hilt.affectParent = true
                obj.hilt.inheritParentVelocity = false
                --obj.hilt.aimTowards = obj.head

                obj.drags = {
                    obj.head,
                    obj.hilt,
                }

                local headAttachments = false

                if headAttachments then
                
                    obj.headLeft.size = obj.head.size/1.5
                    obj.headLeft.idealDistanceFromParent = obj.head.size * 2
                    --obj.eye.speed = 20
                    obj.headLeft.parent = obj.head
                    obj.headLeft.targetterParent = obj.head
                    obj.headLeft.rotation = -math.pi/2
                    
                    obj.headRight.size = obj.head.size/1.5
                    obj.headRight.idealDistanceFromParent = obj.head.size * 2
                    --obj.eye.speed = 20
                    obj.headRight.parent = obj.head
                    obj.headRight.targetterParent = obj.head
                    obj.headRight.rotation = math.pi/2

                    obj.attachements = {
                        obj.headLeft,
                        obj.headRight,
                    }

                else

                    obj.headLeft.parent = obj.head
                    obj.headLeft.size = obj.head.size/1.5
                    obj.headLeft.idealDistanceFromParent = 0 --- (obj.body.size*4) - 0.1
                    obj.headLeft.correctionForce = 15
                    obj.headLeft.correctionDampening = 0
                    obj.headLeft.color = Colors.light
                    obj.headLeft.gravitate = false
                    --obj.headLeft.affectParent = true
                    obj.headLeft.inheritParentVelocity = false
                    obj.headLeft.aimTowards = obj.head
                    
                    --obj.headLeft.shareVelocity = true
                    --obj.headRight.shareVelocityAverage = false
                    --obj.headLeft.shareVelocityCoeficient = 0.5
                    
                    obj.headLeft.dragOffset = Vector.new(-math.pi/2, obj.head.size * 2)
                    obj.headLeft.rotateDragOffset = true

                    

                    obj.headRight.parent = obj.head
                    obj.headRight.size = obj.head.size/1.5
                    obj.headRight.idealDistanceFromParent = 0 --- (obj.body.size*4) - 0.1
                    obj.headRight.correctionForce = 15
                    obj.headRight.correctionDampening = 0
                    obj.headRight.color = Colors.light
                    obj.headRight.gravitate = false
                    --obj.headRight.affectParent = true
                    obj.headRight.inheritParentVelocity = false
                    obj.headRight.aimTowards = obj.head
                    
                    --obj.headRight.shareVelocity = true
                    --obj.headRight.shareVelocityAverage = false
                    --obj.headRight.shareVelocityCoeficient = 0.5
                    
                    obj.headRight.dragOffset = Vector.new(math.pi/2, obj.head.size * 2)
                    obj.headRight.rotateDragOffset = true

                    table.insert(obj.drags, obj.headLeft)
                    table.insert(obj.drags, obj.headRight)

                end

                obj.head.miningTool = {
                    damageType = 'byVelocity',
                    activationModule = 1/50,
                    coeficient = 600,
                    miningArea = obj.head.size * 1
                }

                for i, part in ipairs(obj.parts) do

                    part.size = part.size * 1--math.random(30, 50)/100

                    part.color = part.mat.color
                    
                end
                
                Kanesiti.ties.new(obj.hilt, obj.head, obj.hilt.mat.color, true, true, 0.5)

                Kanesiti.ties.new(obj.head, obj.headLeft, obj.head.mat.color)
                Kanesiti.ties.new(obj.head, obj.headRight, obj.head.mat.color)

            end,
        },
    },
    spawn = function(position, template, extra, extraData)

        local obj = Kasi.new.obj(position)

        obj.seed = NewSeed()
        math.randomseed(obj.seed)

        obj.ties = {}

        obj.velocity = Vector.new()

        obj.template = template

        Nodeworks.objects.templates[template].new(obj, position, extra, extraData)

        for i, part in ipairs(obj.parts) do

            part.velocity = Vector.new()
            part.object = obj
            part.idInObject = i
            table.insert(Nodeworks.objects.parts.all, part)

        end

        table.insert(Nodeworks.objects.all, obj)

        return obj

    end,
    reseed = function(obj)

        if not obj.seedId then obj.seedId = 1 end

        math.randomseed(obj.seed+obj.seedId)

        obj.seedId = obj.seedId + 1

    end
}