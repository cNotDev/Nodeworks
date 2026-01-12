Nodeworks.rendering = {
    canvases = {
        terrain = love.graphics.newCanvas(screen.w*1, screen.h*1),
        lastRenderedTerrainPosition = Vector.new(),
    },
    update = {
        terrain = function(position, viewSize)

            camPos.x, camPos.y = cam:position()

            Nodeworks.rendering.canvases.lastRenderedTerrainPosition = camPos * 1
            Nodeworks.rendering.canvases.lastRenderedTerrainZoom = config['zoom']
            
            cam:attach()

            local prevCanv = love.graphics.getCanvas()
            local prevLineWidth = love.graphics.getLineWidth()
            love.graphics.setCanvas(Nodeworks.rendering.canvases.terrain)
            love.graphics.setLineWidth(Nodeworks.config.nodeThickness)

            local bg = Colors.char
            local worldBg = Colors.background

            love.graphics.clear(bg.r, bg.g, bg.b)

            worldBg:set()
            love.graphics.rectangle('fill', 0, 0, Nodeworks.world.size.x, Nodeworks.world.size.y)

            local px, py = (position:round()):separate()

            --since these values are probably gonna get called alot, its better to divide them beforehand instead of every time they're needed
            --they're floored to remove decimals
            local dvx = math.floor(viewSize.x/2)
            local dvy = math.floor(viewSize.y/2)

            local carrySeed = tonumber(startSeed..'00')
            
            for ly = py - dvy, py + dvy do
                for lx = px - dvx, px + dvx do

                    local tile = Grid_getTile(Nodeworks.world.grid, lx, ly)

                    if tile then

                        local averageAirPos = Vector.new()
                        local nums = 0

                        tile.m = false

                        local mat = Nodeworks.materials[tile.d]

                        if mat.draw then

                            for _, v in ipairs(Nodeworks.snips.quad) do

                                local x, y = lx + v.x, ly + v.y

                                local ntile = Grid_getTile(Nodeworks.world.grid, x, y)

                                if ntile then

                                    local mat2 = Nodeworks.materials[ntile.d]

                                    if mat2.transparent then

                                        tile.m = true
                                        averageAirPos = averageAirPos + v
                                        nums = nums + 1
                                        --break

                                    end

                                end

                            end

                        end

                        tile.normal = averageAirPos / nums

                    end

                end
            end

            --loop for every tile in the view region

            if Nodeworks.config.drawHiddenNodes then
                for ly = py - dvy, py + dvy do
                    for lx = px - dvx, px + dvx do

                        local tile = Grid_getTile(Nodeworks.world.grid, lx, ly)

                        if tile then

                            local mat = Nodeworks.materials[tile.d]

                            if not tile.m and mat.draw then

                                local localSeed = tonumber(carrySeed..lx*ly)
                                math.randomseed(localSeed)

                                local c = mat.color/1.4
                                c:set()

                                if mat.hiddenDraw then

                                    --local ff = frame / 120

                                    local divs = 100

                                    if mat.hiddenDraw.mode == 'line' then --eventually replace with drawModes['line']

                                        local center = Vector.new(lx, ly)
                                        
                                        local ix = ((lx / Nodeworks.world.size.x)*4) + math.random(-10, 10)/500
                                        local iy = (((ly / Nodeworks.world.size.y)*3) + (lx / Nodeworks.world.size.x)) + math.random(-10, 10)/500

                                        local angle = 0

                                        if mat.hiddenDraw.angleRange then
                                            angle = mat.hiddenDraw.angleRange.x + (love.math.noise( ix, iy ) * (mat.hiddenDraw.angleRange.x + mat.hiddenDraw.angleRange.y))
                                        elseif not mat.hiddenDraw.angle then

                                            local ax = lx + (love.math.noise(ix) - 0.5) * 2
                                            local ay = ly + (love.math.noise(iy) - 0.5) * 2

                                            angle = Vector.getAngle(center, Vector.new(ax, ay))

                                        else

                                            angle = mat.hiddenDraw.angle

                                        end
                                        
                                        --local radius = mat.hiddenDraw.radiusRange.x + (love.math.noise( ix, iy ) * mat.hiddenDraw.radiusRange.y)
                                        --math.random(mat.hiddenDraw.radiusRange.x * divs, mat.hiddenDraw.radiusRange.y * divs)/divs
                                        
                                        local radius = mat.hiddenDraw.radius

                                        local p1 = center + (Vector.sincos(angle) * radius)
                                        local p2 = center - (Vector.sincos(angle) * radius)

                                        love.graphics.line(p1.x, p1.y, p2.x, p2.y)

                                        if mat.hiddenDraw.roundEdges then

                                            love.graphics.circle('fill', p1.x, p1.y, love.graphics.getLineWidth()/2)
                                            love.graphics.circle('fill', p2.x, p2.y, love.graphics.getLineWidth()/2)

                                        end

                                    end

                                    if mat.hiddenDraw.mode == 'messyCircles' then

                                        local center = Vector.new(lx, ly)

                                        local depth = 2
                                        
                                        local ix = ((lx / Nodeworks.world.size.x)*depth)-- + math.random(-10, 10)/500
                                        local iy = ((ly / Nodeworks.world.size.y)*depth)-- + math.random(-10, 10)/500
                                        
                                        --local radius = mat.hiddenDraw.radiusRange.x + (love.math.noise( ix, iy ) * mat.hiddenDraw.radiusRange.y)
                                        --math.random(mat.hiddenDraw.radiusRange.x * divs, mat.hiddenDraw.radiusRange.y * divs)/divs
                                        
                                        local mass = mat.hiddenDraw.spread

                                        for r=1, math.random(1, mat.hiddenDraw.maxCircles) do

                                            local c = center --+ Vector.new((love.math.noise(ix+20*r) - 0.5) * mass, (love.math.noise(iy+20*r) - 0.5) * mass)

                                            local radius = mat.hiddenDraw.radiusRange.x + (love.math.noise( ix, iy ) * mat.hiddenDraw.radiusRange.y)

                                            --love.graphics.getLineWidth()/2
                                            love.graphics.circle('fill', c.x, c.y, radius)

                                        end

                                    end

                                end

                            end

                        end

                    end
                end
            end

            for ly = py - dvy, py + dvy do
                for lx = px - dvx, px + dvx do

                    local tile = Grid_getTile(Nodeworks.world.grid, lx, ly)

                    if tile then

                        tile.cs = {}

                        local mat = Nodeworks.materials[tile.d]

                        if mat.draw then

                            local localSeed = tonumber(carrySeed..lx*ly)
                            math.randomseed(localSeed)

                            if tile.m or Nodeworks.config.drawHiddenNodes then

                                local div = tile.damage or 0

                                (mat.color/(1+(div/mat.health))):set()

                                for _, v in ipairs(Nodeworks.snips.octo) do

                                    local vv = v/2

                                    local x, y = lx + v.x, ly + v.y

                                    local ntile = Grid_getTile(Nodeworks.world.grid, x, y)

                                    if ntile then

                                        if not tile.m or not ntile.m then

                                            --vv = v/2--(v/2)/sqrt2

                                            local dist = Vector.distance(Vector.new(), vv)

                                            if dist > 0.5 then

                                                local angle = Vector.getAngle(Vector.new(), vv)

                                                vv = Vector.sincos(angle) * 0.5

                                            end

                                        end

                                        local xl, yl = lx + vv.x, ly + vv.y

                                        local mat2 = Nodeworks.materials[ntile.d]

                                        if (ntile.d == tile.d or Nodeworks.config.anyMatLines) and (mat.draw and mat2.draw and (ntile.m or Nodeworks.config.drawHiddenLines or (not ntile.m and (Nodeworks.config.messyNodeLines and mat.drawInLines))) and (tile.m or ((Nodeworks.config.messyNodeLines and mat.drawInLines) and tile.m and not ntile.m))) then

                                            if Nodeworks.config.roughLines then

                                                local roughness = (((mat.roughness or 0)) + ((mat2.roughness or 0)))/2

                                                local p1 = Vector.new(lx, ly)-- + Vector.random(0, roughness)/2000
                                                local p2 = Vector.new(lx, ly) + Vector.random(0, roughness)/(2000/(1+(tile.roughness or 0)))
                                                local p3 = Vector.new(xl, yl) + Vector.random(0, roughness)/(2000/(1+(tile.roughness or 0)))
                                                local p4 = Vector.new(xl, yl)-- + Vector.random(0, roughness)/2000

                                                love.graphics.line(p1.x, p1.y, p2.x, p2.y)
                                                love.graphics.line(p2.x, p2.y, p3.x, p3.y)
                                                love.graphics.line(p3.x, p3.y, p4.x, p4.y)

                                                local ln = love.graphics.getLineWidth()

                                                --love.graphics.circle('fill', p1.x, p1.y, ln/2)
                                                love.graphics.circle('fill', p2.x, p2.y, ln/2)
                                                love.graphics.circle('fill', p3.x, p3.y, ln/2)

                                            else

                                                local p1 = Vector.new(lx, ly)
                                                local p2 = Vector.new(xl, yl)

                                                love.graphics.line(p1.x, p1.y, p2.x, p2.y)

                                            end

                                        end

                                        if (ntile.d == tile.d or Nodeworks.config.anyMatLines) and (mat.draw and mat2.draw) then
                                            
                                            table.insert(tile.cs, vv)

                                        end

                                    end

                                end

                                if tile.m then
                                    love.graphics.circle('fill', lx, ly, Nodeworks.config.nodeRadius)
                                end

                            end

                        end

                    end

                end
            end
                    
            --math.randomseed(carrySeed)

            love.graphics.setCanvas(prevCanv)
            love.graphics.setLineWidth(prevLineWidth)
            
            cam:detach()

        end,
    },
    springs = {
        draw = {
            one = function(spring)

                Colors.yellow:set()

                local p1 = spring.part1
                local p2 = spring.part2

                local pos1 = p1.position
                local pos2 = p2.position

                local length = 10--Vector.distance(pos1, pos2)

                local density = 1--spring.strength * 1

                local a = Vector.getAngle(pos1, pos2)+(math.pi/2)

                local prevLineWidth = love.graphics.getLineWidth()

                local w = 1/4

                love.graphics.setLineWidth(w*2)

                for i = 1, (length*density)/2 do

                    local l = i*2

                    local l2 = l + 1

                    local t1 = l / (length*density)
                    local t2 = l2 / (length*density)

                    local pos1 = lerp(pos1, pos2, t1)
                    local pos2 = lerp(pos1, pos2, t2)

                    local m1 = 1
                    local m2 = 1
                    local m3 = 1

                    if l % 2 == 0 then
                        m1 = m1 * -1
                    end
                    if l2 % 2 == 0 then
                        m2 = m2 * -1
                    end

                    local p1 = pos1 + Vector.sincos(a) * m1
                    local p2 = pos1 + Vector.sincos(a) * m2
                    --local p3 = pos2 + Vector.sincos(a) * m3

                    love.graphics.circle('fill', p1.x, p1.y, w)
                    love.graphics.line(p1.x, p1.y, p2.x, p2.y)
                    --love.graphics.line(p2.x, p2.y, p3.x, p3.y)

                end
                
                love.graphics.setLineWidth(prevLineWidth)

            end,
            all = function()

                for s, spring in ipairs(Nodeworks.objects.springs.all) do

                    Nodeworks.rendering.springs.draw.one(spring)

                end

            end,
        }
    },
    ties = {
        draw = {
            one = function(tie, outline)

                local p1 = tie.part1
                local p2 = tie.part2

                if tie.middleTie then

                    local pos = (tie.part1.position + tie.part2.position)/2

                    if tie.middleTieFlush then
                        pos = tie.part2.position
                    elseif tie.middleTieCoef then

                        pos = lerp(tie.part1.position, tie.part2.position, tie.middleTieCoef)

                    end

                    p2 = {
                        position = pos,
                        size = ((tie.part1.size + tie.part2.size)/2) * tie.middleTieSize,
                    }

                end

                if tie.startLerp then

                    local pos = lerp(p1.position, p2.position, tie.startLerp)

                    p1 = {
                        position = pos,
                        size = tie.part1.size
                    }

                end

                local root1 = p1.position
                local root2 = p2.position

                local s1 = p1.size * (tie.size1 or 1)
                local s2 = p2.size * (tie.size2 or 1)

                local angle = Vector.getAngle(root1, root2)

                --local w = 1/4

                local ss = 0--w/2

                local pos1 = root1 + Vector.sincos(angle + math.pi/2) * (s1 - ss) * 1--(1+(sqrt2/2))
                local pos2 = root1 + Vector.sincos(angle - math.pi/2) * (s1 - ss) * 1--(1+(sqrt2/2))

                local pos3 = root2 + Vector.sincos(angle - math.pi/2) * (s2 - ss) * 1--(1+(sqrt2/2))
                local pos4 = root2 + Vector.sincos(angle + math.pi/2) * (s2 - ss) * 1--(1+(sqrt2/2))

                local prevLineWidth = love.graphics.getLineWidth()

                if outline then

                    Colors.black:set()

                    local w = Kasi.outline.size*2

                    love.graphics.setLineWidth(w)

                    love.graphics.line(pos1.x, pos1.y, pos2.x, pos2.y)
                    love.graphics.line(pos2.x, pos2.y, pos3.x, pos3.y)
                    love.graphics.line(pos3.x, pos3.y, pos4.x, pos4.y)
                    love.graphics.line(pos4.x, pos4.y, pos1.x, pos1.y)

                    local cs = w/2
                    
                    love.graphics.circle('fill', pos1.x, pos1.y, cs)
                    love.graphics.circle('fill', pos2.x, pos2.y, cs)
                    love.graphics.circle('fill', pos3.x, pos3.y, cs)
                    love.graphics.circle('fill', pos4.x, pos4.y, cs)

                    love.graphics.setLineWidth(prevLineWidth)

                else

                    tie.color:set()
                    love.graphics.polygon('fill', pos1.x, pos1.y, pos2.x, pos2.y, pos3.x, pos3.y, pos4.x, pos4.y)

                end

            end,
            all = function(outline)

                for s, tie in ipairs(Kanesiti.ties.all) do

                    Nodeworks.rendering.ties.draw.one(tie, outline)

                end

            end,
        }
    },
}