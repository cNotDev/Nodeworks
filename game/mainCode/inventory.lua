Containers = {
    globalSize = 0.5,
    all = {},
    loaded = {},
    itemLimit = 16,
}

-- vector metatable:
Containers.container = {}
Containers.container.__index = Containers.container

Containers.new = function(position, size, anchor, color)

    local cont = {
        grid = Grid_newGrid(size.x, size.y),
        position = position,
        size = Vector.new(size.x, size.y),
        anchor = anchor,
        color = color,
    }

    cont.density = 1/2

    cont.radius = ((cont.size.x*cont.density/5)+cont.size.y+0.75)/(0.5/cont.density)

    cont.sizeScale = 0

    table.insert(Containers.all, cont)

    setmetatable(cont, Containers.container)

    return cont

end
Containers.update = {
    one = function(cont, dt)

        if cont.anchor then

            local off = cont.offset or Vector.new()

            cont.position = cont.anchor.position + off

        end

        cont.distanceFromMouse = Vector.distance(cont.position, mouse.position)

        local sz = 1

        local rr = (cont.radius * Containers.globalSize) + sz

        --cont.draw = true--cont.distanceFromMouse <= rr

        sizeScale = (rr - cont.distanceFromMouse)/sz

        if sizeScale > 1 then sizeScale = 1 end

        cont.sizeScale = lerp(cont.sizeScale, sizeScale, 0.2)

        cont.draw = cont.sizeScale > 0

    end,
    all = function(dt)

        for c, cont in ipairs(Containers.all) do

            Containers.update.one(cont, dt)

        end

    end,
}
Containers.rendering = {
    defaultColor = (Colors.red + Colors.red + Colors.red + Colors.green + Colors.char)/5,
    draw = {
        one = function(cont)

            if cont.draw then

                local scl = cont.sizeScale * Containers.globalSize

                local color = cont.color or Containers.rendering.defaultColor

                local pos = cont.position

                local ss = cont.density

                color:set()
                local s = cont.radius-- * Containers.globalSize
                love.graphics.circle('fill', pos.x, pos.y, s * scl)

                local cc = (color/1.5)

                for i = 1, cont.size.x do

                    for l = 1, cont.size.y do

                        cc:set()

                        local r = ((i+l/2) / cont.size.x) * math.pi * 2
                        
                        local d = ((cont.size.x*ss/5)+l)/(0.5/ss)

                        local ppos = pos + Vector.sincos(r) * d * scl
            
                        love.graphics.circle('fill', ppos.x, ppos.y, ss * scl)

                        local slot = Grid_getTile(cont.grid, i, l)

                        if slot then

                            local color = Colors[slot.d] --get material color

                            local iscl = slot.q / Containers.itemLimit

                            local slotSize = ss * scl / 1
                            local itemSize = ss * scl * iscl / 1

                            if color then
                               
                                color:set()
                                
                                love.graphics.circle('fill', ppos.x, ppos.y, itemSize)

                                --displaying item count at the center of the inv wheel
                                if mouse.hoveringOverInvetory == cont then
    
                                    local dist = Vector.distance(mouse.position, ppos)
    
                                    if dist <= slotSize then

                                        Colors.light:set()

                                        local txtScale = (1/16) * scl

                                        local txt = slot.d..'\n'..slot.q

                                        local txtWidth = font:getWidth(txt) * txtScale
                                        local txtHeight = font:getWidth(txt) * txtScale

                                        local tPos = pos - Vector.new(txtWidth, txtHeight)/2

                                        love.graphics.print(txt, tPos.x, tPos.y, 0, txtScale)

                                        mouse.hoveringOverInvetorySlot = slot
    
                                    end
    
                                end

                            end

                        end

                    end

                end

            end

        end,
        all = function()

            for c, cont in ipairs(Containers.all) do

                Containers.rendering.draw.one(cont)

            end

        end,
    },
}

function Containers.container:tryAdd(item, quantity)

    local found = false

    for l = 1, self.size.y do

        for i = 1, self.size.x do

            local slot = Grid_getTile(self.grid, i, l)

            if slot then

                if (slot.d == item or slot.d == 0 or slot.d == nil) and (slot.q + quantity) <= Containers.itemLimit then

                    slot.d = item
                    slot.q = slot.q + quantity or 1

                    found = true

                    break

                end

            end

        end

        if found then break end

    end

    return found

end
function Containers.container:tryRemove()

end