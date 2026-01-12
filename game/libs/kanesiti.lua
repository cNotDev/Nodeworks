
Kanesiti = { --"draw" in ko'rãni'ké x3
    objects = {},
    outline = {
        size = 0.5,
        color = Colors.black,
    },
    rendering = {
        drawModes = {
            ['circle'] = function(part, outline, both)

                if outline then
                    if part.outline then

                        (part.outline.color or Kasi.outline.color):set()
                        love.graphics.circle('fill', part.position.x, part.position.y, part.size + (part.outline.size or Kasi.outline.size))

                    end
                end

                if not outline or both then
                    (part.color or Colors.light):set()
                    love.graphics.circle('fill', part.position.x, part.position.y, part.size)
                end

            end,
            ['rectangle'] = function(part, outline, both)

                local size = part.size * 2

                if outline then
                    if part.outline then

                        (part.outline.color or Kasi.outline.color):set()

                        local out = (part.outline.size or Kasi.outline.size) * 2

                        local sx = size.x + out
                        local sy = size.y + out

                        love.graphics.rectangle('fill', part.position.x - out/2, part.position.y - out/2, sx, sy)

                    end
                end

                if not outline or both then
                    (part.color or Colors.light):set()
                    love.graphics.rectangle('fill', part.position.x, part.position.y, size.x, size.y)
                end

            end,
            ['smoothRectangle'] = function(part, outline, both)

                local size = part.size * 2

                local segs = 16

                if outline then
                    if part.outline then

                        (part.outline.color or Kasi.outline.color):set()

                        local out = (part.outline.size or Kasi.outline.size) * 2

                        local sx = size.x + out
                        local sy = size.y + out

                        local v = sx
                        if sy < v then v = sy end

                        love.graphics.rectangle('fill', part.position.x - sx/2, part.position.y - sy/2, sx, sy, v/4, v/4, segs)

                    end
                end

                if not outline or both then
                    (part.color or Colors.light):set()

                    local v = size.x
                    if size.y < v then v = size.y end

                    love.graphics.rectangle('fill', part.position.x - size.x/2, part.position.y - size.y/2, size.x, size.y, v/4, v/4, segs)
                end

            end,
        },
        draw = {
            one = function(obj, outline, both)

                for i, part in ipairs(obj.parts) do

                    if part.ties then

                        for t, tie in ipairs(part.ties) do

                            if (tie.part1 == part and not tie.drawOnSecondPart) or (tie.part2 == part and tie.drawOnSecondPart) then
            
                                Kanesiti.ties.draw.one(tie, outline, both)

                            end
            
                        end
            
                    end

                    if not part.dontDraw then
                        
                        Kasi.rendering.drawModes[part.drawMode](part, outline, both)

                    end

                end

            end,
            list = function(objs)

                for i, obj in ipairs(objs) do
                    Kasi.rendering.draw.one(obj)
                end

            end,
            all = function()

                local outline = true
                for i, obj in ipairs(Kasi.objects) do
                    Kasi.rendering.draw.one(obj, outline)
                end
                local outline = false
                for i, obj in ipairs(Kasi.objects) do
                    Kasi.rendering.draw.one(obj, outline)
                end

            end,
        },
    },
    new = {
        part = function(obj, part)

            part.obj = obj
            table.insert(obj.parts, part)
            part.partIdInObj = #obj.parts
            part.ties = {}

            return part

        end,
        obj = function(position)

            local obj = {
                position = Vector.new(position.x, position.y),
                parts = {},
            }

            table.insert(Kasi.objects, obj)

            return obj

        end
    },
    ties = {
        all = {},
        loaded = {},
        new = function(part1,part2,color,middleTie,middleTieFlush,middleTieSize,middleTieCoef,startLerp,size1,size2)

            local tie = {
                part1 = part1,
                part2 = part2,
                color = color or colors.light,
                middleTie = middleTie,
                middleTieSize = middleTieSize,
                middleTieFlush = middleTieFlush,
                middleTieCoef = middleTieCoef,
                startLerp = startLerp,
                size1 = size1,
                size2 = size2,
            }

            table.insert(Kanesiti.ties.all, tie)

            table.insert(part1.ties, tie)
            table.insert(part2.ties, tie)

            --part1.tie = tie
            --part2.tie = tie

            table.insert(part1.obj.ties, tie)
            table.insert(part2.obj.ties, tie)

            return tie

        end,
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

                local scale1 = (s1 - ss) * 1

                --math.pi/2 - math.pi/4
                --0.5pi - 0.25pi
                
                --pi/2 + pi/4
                --0.5pi + 0.25pi
                --0.75pi

                local angOff = math.pi*0.5--globalTestValue--0.5
                --that value was found manually

                local agoff1 = math.pi*0.5
                local agoff2 = math.pi*0.5

                --if p1.size < p2.size then
                --    agoff2 = math.pi/4
                --elseif p2.size < p1.size then
                --    agoff1 = math.pi/4
                --end

                local pos1 = root1 + Vector.sincos(angle + (agoff1)) * scale1--(1+(sqrt2/2))
                local pos2 = root1 + Vector.sincos(angle - (agoff1)) * scale1--(1+(sqrt2/2))

                local scale2 = (s2 - ss) * 1

                local pos3 = root2 + Vector.sincos(angle - (agoff2)) * scale2--(1+(sqrt2/2))
                local pos4 = root2 + Vector.sincos(angle + (agoff2)) * scale2--(1+(sqrt2/2))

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

                    Kanesiti.ties.draw.one(tie, outline)

                end

            end,
        },
    },
}
Kasi = Kanesiti --easier to type

partTemplates = {
circle = function(obj)
    return {
        position = obj.position,

        drawMode = 'circle',
        color = Colors.red,
        size = 1,
        outline = {}
    }
end,
rectangle = function(obj)
    return {
        position = obj.position,

        drawMode = 'rectangle',
        color = Colors.red,
        size = Vector.new(1, 1),
        outline = {}
    }
end,
smoothRectangle = function(obj)
    return {
        position = obj.position,

        drawMode = 'smoothRectangle',
        color = Colors.red,
        size = Vector.new(1, 1),
        outline = {}
    }
end,
}