Nodeworks.tiles = {
    functions = {
        swap = function(pos1, pos2)

            pos1 = pos1:round()
            pos2 = pos2:round()

            local tile1 = Grid_getTile(Nodeworks.world.grid, pos1.x, pos1.y)
            local tile2 = Grid_getTile(Nodeworks.world.grid, pos2.x, pos2.y)

            if tile1 and tile2 then

                local tile1Buffer = Grid_copyTile(tile1)
                --local tile2Buffer = Grid_copyTile(tile2)

                Grid_setTile(Nodeworks.world.grid, pos1.x, pos1.y, Grid_copyTile(tile2))
                --tile1 = Grid_copyTile(tile2)
                Grid_setTile(Nodeworks.world.grid, pos2.x, pos2.y, tile1Buffer)
                --tile2 = tile1Buffer

            end

        end,
        move = function(pos1, vec, colide)

            pos1 = pos1:round()
            pos2 = (pos1+vec):round()

            local tile1 = Grid_getTile(Nodeworks.world.grid, pos1.x, pos1.y)
            local tile2 = Grid_getTile(Nodeworks.world.grid, pos2.x, pos2.y)

            local proceed = true

            if tile1 and tile2 then

                if colide then

                    local mat2 = Nodeworks.materials[tile2.d]

                    if mat2 then

                        if mat2.tags['[solid]'] then

                            proceed = false

                        end

                    end

                end

            else

                proceed = false

            end

            if proceed then

                Nodeworks.tiles.functions.swap(pos1, pos2)

            end

        end,
    },
}