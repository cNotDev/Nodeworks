--grid data stuff:
--data (d) is the material index
--mode (m) is the depth (re-calculated when the current collum is altered) (not yet implemented)
--alpha is if the tile is exposed (if it has an air block around it)
--'q' is a secondary material index, intended for background tiles (or walls ig)

loadFunctions[1] = function()
    
    globalTestValue = 0.406

    Setup.seed()
    Setup.colors()
    Setup.measures()
    Setup.camera()
    Setup.tick()
    Setup.vectors()
    Setup.prepare()

    require(root..'mainCode/koranike/rinototuko')

    sqrt2 = math.sqrt(2)
    
    require (root..'libs/kanesiti')

    frame = 0

    Nodeworks = {}
    require(root..'mainCode/nodeworks/config')
    require(root..'mainCode/nodeworks/snips')
    require(root..'mainCode/nodeworks/physics')
    require(root..'mainCode/nodeworks/world')
    require(root..'mainCode/nodeworks/materials')
    require(root..'mainCode/nodeworks/rendering')
    require(root..'mainCode/nodeworks/templates/general')
    require(root..'mainCode/nodeworks/objects')
    require(root..'mainCode/nodeworks/tiles')

    require(root..'mainCode/inventory')

    Nodeworks.config.nodeThickness = Nodeworks.config.nodeRadius*2
    for i, mat in ipairs(Nodeworks.materials) do
        Nodeworks.materials[mat.name] = mat
        Colors[mat.name] = mat.color --YIPPIEE!!!
    end
    for i, behv in ipairs(Nodeworks.objects.behaviors) do
        Nodeworks.objects.behaviors[behv.name] = behv
    end
    for i, temp in ipairs(Nodeworks.objects.templates) do
        Nodeworks.objects.templates[temp.name] = temp
    end

    worldCenter = Vector.new(Nodeworks.world.size.x/2, Nodeworks.world.size.y/1.5)

    --require(root..'mainCode/world')
    createWorld()

    local characterSeed = startSeed..'246810' --wawawa

    cam:lookAt(worldCenter.x, worldCenter.y)

    for r = 1, 0 do

        local v = worldCenter + Vector.random(0, 100)/10
        Nodeworks.objects.spawn(v, 'testObj')

    end

    local v = worldCenter

    local charInd = 0

    charInd = charInd + 1
    math.randomseed(tonumber(characterSeed..charInd))
    
    player = Nodeworks.objects.spawn(v, 'sikorani', true)

    for r = 1, 4 do

        charInd = charInd + 1
        math.randomseed(tonumber(characterSeed..r)) --math.randomseed(tonumber(characterSeed..charInd))
        
        Nodeworks.objects.spawn(v + Vector.random(1, 9), 'sikorani')

    end
    
    for r = 1, 1 do

        charInd = charInd + 1
        math.randomseed(tonumber(characterSeed..r))

        Nodeworks.objects.spawn(v + Vector.random(1, 9), 'tosonirani')

    end

    local pick = Nodeworks.objects.spawn(v, 'pick', {hilt = Nodeworks.materials['beech_wood'], head = Nodeworks.materials['iron']})
        
    --Nodeworks.objects.spawn(v + Vector.random(1, 9), 'box')

    charInd = charInd + 1
    math.randomseed(tonumber(characterSeed..charInd))

    --grabbedPart = pick.hilt--nil

    updateTerrain = true
    
    love.graphics.setColor(1, 1, 1)
    Nodeworks.rendering.update.terrain(Nodeworks.world.size/2, Nodeworks.world.size)

    tesIntv = Containers.new(worldCenter*1, Vector.new(16, 4)) --currently theres only background for testInv, fix that

    selectedSlot = nil

end

updateFunctions[1] = function(tdt)

    updateSeed = startSeed .. frame
    math.randomseed(tonumber(updateSeed))

    local dt = 1/60

    tick = false
    if tickTimer >= tickTime then
        tick = true
        tickTimer = 0
        --print('tick')
    end
    tickTimer = tickTimer + 1 * dt

    mouse.hoveringOverInvetory = false

    for c, cont in ipairs(Containers.all) do

        local pos = mouse.position

        local scl = cont.sizeScale * Containers.globalSize
        local r = cont.radius * scl

        if (pos.x >= cont.position.x - r) and (pos.x <= cont.position.x + r) and (pos.y >= cont.position.y - r) and (pos.x <= cont.position.x + r) then

            local dist = Vector.distance(pos, cont.position)

            if dist <= r then

                mouse.hoveringOverInvetory = cont --i feel smart :)

                --cound break the loop here, but that would make the player select the inventory at the bottom of the "pile" when there are some overlapping(?)

            end

        end

    end

    if not paused then

        if love.mouse.isDown(3) then

            if not anchorSet then

                anchor = mouse.position

            end

            local pos = camPos + (anchor - mouse.position)
            
            cam:lookAt(pos.x, pos.y)

            anchorSet = true

        else

            anchorSet = false

        end

        if config['holdGrab'] then

            if love.keyboard.isDown(keys['hold'])  then

                if not grabbedPart then

                    for i, part in ipairs(Nodeworks.objects.parts.all) do

                        local d = Vector.distance(mouse.position, part.position)

                        if d < part.size then

                            grabbedPart = part

                            if love.keyboard.isDown(keys['intense']) then

                                if grabbedPart.parent then

                                    repeat
                                        if grabbedPart.parent then
                                            grabbedPart = grabbedPart.parent
                                        end
                                    until not grabbedPart.parent

                                end

                            end

                            grabbedPart.frozen = nil

                            break

                        end

                    end

                end

            else

                grabbedPart = nil

            end

        end

        if grabbedPart then

            local part = grabbedPart

            local angle = Vector.getAngle(part.position, mouse.position)
            local distance = Vector.distance(part.position, mouse.position)

            local w = Nodeworks.objects.get.mass(part)

            local coef = 20

            local dd = distance

            if love.keyboard.isDown(keys['intense']) then

                dd = distance * distance

            end

            part.velocity = part.velocity + Vector.sincos(angle) * dd * coef * w * dt

            if globalKeyPress == keys['ragdoll'] then

                part.obj.ragdoll = not part.obj.ragdoll

            end
            
            if globalKeyPress == keys['forceFollow'] then

                part.obj.following = player
                part.obj.lookAtGuide = true

            end

            local decel = Vector.new(1,1) * 20

            part.decel = (part.decel or Vector.new()) + decel

            if love.keyboard.isDown(keys['freeze']) then

                if part.frozen then

                    part.frozen = nil

                else

                    part.frozen = Vector.new(mouse.position.x, mouse.position.y)
                    grabbedPart = nil

                end

            end

        end

        --config['debug'] = love.keyboard.isDown('p')

        --add stuff here

        Nodeworks.objects.springs.update.all(dt)
        
        for i, obj in ipairs(Nodeworks.objects.all) do

            for b, behv in ipairs(obj.data.behaviors) do

                if Nodeworks.objects.behaviors[behv] then
                    Nodeworks.objects.behaviors[behv].funct(obj, dt)
                end

            end

        end
        
        for i, part in ipairs(Nodeworks.objects.parts.all) do

            if part.position.x > Nodeworks.world.size.x then
                part.position.x = 0
                part.velocity = Vector.new()
            elseif part.position.x < 0 then
                part.position.x = Nodeworks.world.size.x
                part.velocity = Vector.new()
            end
            
            if part.position.y > Nodeworks.world.size.y then
                part.position.y = 0
                part.velocity = Vector.new()
            elseif part.position.y < 0 then
                part.position.y = Nodeworks.world.size.y
                part.velocity = Vector.new()
            end

        end
        
        for i, obj in ipairs(Nodeworks.objects.all) do

            local fallBack = 0

            for p=1, #obj.parts do

                local part = obj.parts[p]

                if part then
                    if part.kill then

                        table.remove(obj.parts, p)
                        fallBack = fallBack + 1

                        p = p - 1

                        Terminal.print('killed part')

                    end
                end

            end

            for p=1, #obj.parts do

                local part = obj.parts[p]

                if part then

                    part.idInObject = part.idInObject - fallBack

                end

            end

        end
        
        for i=1, #Nodeworks.objects.all do

            local obj = Nodeworks.objects.all[i]

            if obj then

                if #obj.parts == 0 then

                    table.remove(Nodeworks.objects.all, i)

                    i = i - 1

                    Terminal.print('killed obj')

                end

            end

        end

        --new code goes here { --12:10 PM | 04/08/2024

        Containers.update.all(dt)

        if mouse.hoveringOverInvetorySlot then

            if love.mouse.isDown(1) then

                selectedSlot = mouse.hoveringOverInvetorySlot

            end

        end

        if selectedSlot then

            --if the player hasn't run out of the material in said slot
            if selectedSlot.q > 0 then

                if love.mouse.isDown(2) then

                    local x, y = (mouse.position:round()):separate()

                    local tile = Grid_getTile(Nodeworks.world.grid, x, y)

                    if tile then

                        if tile.d == 'air' then
                    
                            tile.d = selectedSlot.d

                            updateTerrain = true

                            selectedSlot.q = selectedSlot.q - 1

                        end

                    end

                end

            else

                selectedSlot = nil

            end

        end

        --new code goes here }

        if Nodeworks.rendering.canvases.lastRenderedTerrainPosition ~= camPos or Nodeworks.rendering.canvases.lastRenderedTerrainZoom ~= config['zoom'] then
        
            updateTerrain = true

        end

        if updateTerrain and (tick or true) then
            love.graphics.setColor(1, 1, 1)
            Nodeworks.rendering.update.terrain(camPos, Nodeworks.config.viewArea)
            updateTerrain = false
        end

    end

    cam:zoomTo(config['zoom'])

end

updateFunctions[2] = function(dt)

end

drawFunctions[1] = function()

    love.graphics.setColor(1, 1, 1)
        
    love.graphics.rectangle('fill', 0, 0, screen.w, screen.h)

    local diffPos = (Nodeworks.rendering.canvases.lastRenderedTerrainPosition - camPos)*config['zoom']

    local ss = 1

    local size = Vector.new(Nodeworks.rendering.canvases.terrain:getWidth(), Nodeworks.rendering.canvases.terrain:getHeight())

    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(Nodeworks.rendering.canvases.terrain, screen.center.x + diffPos.x, screen.center.y + diffPos.y, 0, ss, ss, size.x/2, size.y/2)

    cam:attach()

        --Colors.background:set()

        --love.graphics.rectangle('fill', 0, 0, Nodeworks.world.size.x, Nodeworks.world.size.y)

        local cx, cy = camPos:separate()
        local rcx, rcy = round(cx), round(cy)

        --Nodeworks.rendering.update.terrain(camPos, Vector.new(40, 32)*3)

        --love.graphics.draw(Nodeworks.rendering.canvases.terrain, 0, 0)

        love.graphics.setColor(1, 1, 1)
        --Kasi.rendering.draw.all()

        local outline = true
        for i, obj in ipairs(Kasi.objects) do
            Kasi.rendering.draw.one(obj, outline)

            --if obj.ties then

            --    for t, tie in ipairs(obj.ties) do

            --        Nodeworks.rendering.ties.draw.one(tie, outline)

            --    end

            --end

        end
        --Nodeworks.rendering.ties.draw.all(outline)
        local outline = false
        --Nodeworks.rendering.ties.draw.all(outline)
        for i, obj in ipairs(Kasi.objects) do
            Kasi.rendering.draw.one(obj, outline)

            --if obj.ties then

            --    for t, tie in ipairs(obj.ties) do

            --        Nodeworks.rendering.ties.draw.one(tie, outline)

            --    end

            --end
        end

        for i, part in ipairs(Nodeworks.objects.parts.all) do

            if part.target and (part.obj == player or config['debug']) then

                love.graphics.setColor(1, 1, 1, 1/16)
                local density = 2
    
                if part.mining then
                    love.graphics.setColor(1, 1, 1, 1/4)
                    density = 3
                end

                local dist = Vector.distance(part.position, part.target)

                for r = 1.5*density, math.ceil((dist) * density) do

                    local t = r / (dist * density)

                    local pos = lerp(part.position, part.target, t)

                    love.graphics.circle('fill', pos.x, pos.y, 1/6)

                end

            end
            love.graphics.setColor(1, 1, 1)

        end
        
        Nodeworks.rendering.springs.draw.all()

        Containers.rendering.draw.all()

        if config['debug'] then

            for i, obj in ipairs(Nodeworks.objects.all) do

                local dist = Vector.distance(mouse.position, obj.position)

                local alpha = 1

                if dist > 2 then

                    alpha = 1/math.pow(dist-2, 2)

                end

                if obj.following then

                    local prevLineWidth = love.graphics.getLineWidth()
                    love.graphics.setLineWidth(1/8)

                    local color = Color.new(1, 0.9, 0, 1)
                    color:set()

                    local source = obj.eye or obj.head or obj

                    local ss = 0

                    if source.size then ss = source.size end

                    local p1 = source.position
                    local p2 = obj.following.position

                    local angle = Vector.getAngle(p1, p2)

                    p1 = p1 + Vector.sincos(angle) * ss

                    love.graphics.line(p1.x, p1.y, p2.x, p2.y)

                    local a = math.pi

                    local angle3 = angle + a + math.pi/4
                    local angle4 = angle + a - math.pi/4

                    local s = 1/4

                    local p3 = p2 + Vector.sincos(angle3) * s
                    local p4 = p2 + Vector.sincos(angle4) * s

                    love.graphics.line(p3.x, p3.y, p2.x, p2.y, p4.x, p4.y)

                    love.graphics.setLineWidth(prevLineWidth)

                end

                if obj.randomTarget then

                    local prevLineWidth = love.graphics.getLineWidth()
                    love.graphics.setLineWidth(1/8)

                    local color = Color.new(0.2, 0.3, 0.9, 1)
                    color:set()

                    local source = obj.eye or obj.head or obj

                    local ss = 0

                    if source.size then ss = source.size end

                    local p1 = source.position
                    local p2 = obj.randomTarget

                    local angle = Vector.getAngle(p1, p2)

                    p1 = p1 + Vector.sincos(angle) * ss

                    love.graphics.line(p1.x, p1.y, p2.x, p2.y)

                    local a = math.pi

                    local angle3 = angle + a + math.pi/4
                    local angle4 = angle + a - math.pi/4

                    local s = 1/4

                    local p3 = p2 + Vector.sincos(angle3) * s
                    local p4 = p2 + Vector.sincos(angle4) * s

                    love.graphics.line(p3.x, p3.y, p2.x, p2.y, p4.x, p4.y)

                    love.graphics.setLineWidth(prevLineWidth)

                end

                if obj.currentEyeTarget then

                    local prevLineWidth = love.graphics.getLineWidth()
                    love.graphics.setLineWidth(1/8)

                    local color = Color.new(0.2, 0.9, 0.3, 1)
                    color:set()

                    local source = obj.eye or obj.head or obj

                    local ss = 0

                    if source.size then ss = source.size end

                    local p1 = source.position
                    local p2 = obj.currentEyeTarget

                    local angle = Vector.getAngle(p1, p2)

                    p1 = p1 + Vector.sincos(angle) * ss

                    love.graphics.line(p1.x, p1.y, p2.x, p2.y)

                    local a = math.pi

                    local angle3 = angle + a + math.pi/4
                    local angle4 = angle + a - math.pi/4

                    local s = 1/4

                    local p3 = p2 + Vector.sincos(angle3) * s
                    local p4 = p2 + Vector.sincos(angle4) * s

                    love.graphics.line(p3.x, p3.y, p2.x, p2.y, p4.x, p4.y)

                    love.graphics.setLineWidth(prevLineWidth)

                end

                if obj.dataPage then

                    local cc = Color.new(obj.dataPage.colors.background.r, obj.dataPage.colors.background.g, obj.dataPage.colors.background.b, alpha)
                    cc:set()

                    local pos = obj.position
                    local w, h = obj.dataPage.dimensions.x, obj.dataPage.dimensions.y

                    love.graphics.rectangle('fill', pos.x, pos.y, w, h)

                    for p, data in ipairs(obj.dataPage.list) do

                        local s = obj.dataPage.scale

                        local x = pos.x + font:getWidth('|') * s
                        local x2 = x + font:getWidth(data.displayName) * s

                        local y = pos.y + (p-1) * font:getHeight('a') * s

                        local cc = Color.new(data.nameColor.r, data.nameColor.g, data.nameColor.b, alpha)
                        cc:set()
                        love.graphics.print(data.displayName, x, y, 0, obj.dataPage.scale)
                        
                        local cc = Color.new(data.dataColor.r, data.dataColor.g, data.dataColor.b, alpha)
                        cc:set()
                        love.graphics.print(data.data, x2, y, 0, obj.dataPage.scale)

                    end

                end

            end

        end

    cam:detach()
    
    love.graphics.setColor(1, 1, 1)

    if selectedSlot then

        love.graphics.print(selectedSlot.d, 0, 0)

    end

    if config['debug'] then

        local txt = 'globalTestValue: ['..globalTestValue..']\n-left/right+'

        local h = font:getHeight(txt)

        love.graphics.print(txt, 0, screen.h-h)

    end

end

wheelmoveFunctions[1] = function(x, y)

    if not paused then

        local dd = 1.222222

        if y > 0 then
            config['zoom'] = config['zoom'] * dd
            bufferChange = true
        elseif y < 0 then
            config['zoom'] = config['zoom'] / dd
            bufferChange = true
        end
        
        if config['zoom'] < config['minZoom'] then config['zoom'] = config['minZoom'] end
        if config['zoom'] > config['maxZoom'] then config['zoom'] = config['maxZoom'] end

        --updateTerrain = true

        cam:zoomTo(config['zoom'])

    end

end

keyPressFunctions[1] = function(key)

    if key == 'p' then
        config['debug'] = not config['debug']
    end

    if not paused then

        if not config['holdGrab'] then

            if key == keys['hold']  then

                if not grabbedPart then

                    for i, part in ipairs(Nodeworks.objects.parts.all) do

                        local d = Vector.distance(mouse.position, part.position)

                        if d < part.size then

                            grabbedPart = part

                            if love.keyboard.isDown(keys['intense']) then

                                if grabbedPart.parent then

                                    repeat
                                        if grabbedPart.parent then
                                            grabbedPart = grabbedPart.parent
                                        end
                                    until not grabbedPart.parent

                                end

                            end

                            grabbedPart.frozen = nil

                            break

                        end

                    end

                else

                    grabbedPart = nil

                end

            end

        end

        if config['debug'] then

            if key == 't' then

                local data = {
                    hair = {
                        color = Nodeworks.objects.colors.hairs[1] * 1,
                        averageLength = 3,
                        lengthVariance = 1,
                        range = 8,
                        mainStrandlength = 3,
                    },
                }
    
                local rani = Nodeworks.objects.spawn(mouse.position, 'sikorani', nil, data)
    
            end

            local s = 1

            if love.keyboard.isDown('lshift') then

                s = 10

            end

            if love.keyboard.isDown('lctrl') then

                s = 1/10

            end

            if key == 'right' then
                globalTestValue = globalTestValue + s/100
            end

            if key == 'left' then
                globalTestValue = globalTestValue - s/100
            end

        end

    end

end

mousePressFunctions[1] = function(x, y, button)

    if button == 1 then

        --breakTile(((mouse.position):round()):separate())

    end

end