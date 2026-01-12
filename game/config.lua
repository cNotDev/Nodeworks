config = {}
local printConfigs = false

reset = function()

    local confs = {
        {'outlines', false},
        {'viewWidth', 24},
        {'viewHeight', 16},
        {'maxCameraDistance', 4},
        {'zoom', 8},
        {'outlineWidth', 1/16},
        {'debug', false},
        {'minZoom', 8},
        {'maxZoom', 2000},
        {'cameraSpeed', 10},--5
        {'dt', 60},
        {'volume:global', 1},
        {'volume:step', 0.25},
        {'volume:voice', 0.5},
    }

    for i=1, #confs do

        config[confs[i][1]] = confs[i][2]

        if printConfigs then
            Terminal.print('config['..confs[i][1]..'] set to '.. tostring(confs[i][2]))
        end

    end

end

reset()

function lineCast(start, finish)

    local dist = Vector.distance(start, finish)

    for r=2, dist*4 do

        local d = r / 4

        local rot = Vector.getAngle(start, finish)

        local checkPos = start + Vector.sincos(rot) * d

        for i, m in ipairs(mask) do

            local x, y = round(checkPos.x) + m.x, round(checkPos.y) + m.y

            local id = Grid_getTileData(grid, x, y)
            local mat = materials[id]

            if mat then

                if mat.solid then

                    local ext = Grid_getTileExtra(grid, x, y)

                    if ext.lines then
                            
                        local og = Vector.new(x, y)

                        local slices = 16

                        local pos = checkPos

                        for i, eln in ipairs(ext.lines) do

                            for dd=1, slices do

                                local ln = og + (eln / 2) * (dd / 4)

                                local hx, hy = findIntersect(start.x,start.y, finish.x,finish.y, og.x,og.y, ln.x,ln.y, true, true)

                                if hx then

                                    return {hitPosition = Vector.new(hx, hy), hitMaterial = mat}

                                end

                            end

                        end

                    end

                end

            end

        end

    end

end