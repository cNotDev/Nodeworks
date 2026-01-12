
mask = {
    {x = 0, y = 0},

    {x = -1, y = -1},
    {x = 0, y = -1},
    {x = 1, y = -1},
    
    {x = 1, y = 0},

    {x = 1, y = 1},
    {x = 0, y = 1},
    {x = -1, y = 1},
    
    {x = -1, y = 0},
}
mask4 = {
    {x = 0, y = -1},
    
    {x = -1, y = 0},
    {x = 0, y = 0},
    {x = 1, y = 0},

    {x = 0, y = 1},
}

MBGrid_emptyTile = {e = {} }

--Creates a new grid with the given dimentions
function MBGrid_newGrid(width, height)

    local grid = {}

    for i = 1, width do

        local line = {}

        for j = 1, height do

            --each tile has 4 normal values ("d" for "Data", "b" for "Buffer", m for "Mode" and "s" for "String" ) and an extra table (e, for "Extra")
            local tile = {e = {} }

            table.insert( line, tile )

        end

        table.insert( grid, line )

    end

    return grid

end


--Returns the grid width (w) and height (h)
function MBGrid_getDimentions( grid )

    local w, h = #grid, #grid[1]

end


--Checks if a tile exists in the given position
function MBGrid_checkTile( grid, x, y )

    local tileFound = false

    if grid[x] == nil == false then

        if grid[x][y] == nil == false then

            tileFound = true
            
        end

    end

    return tileFound

end

--Returns the tile.
function MBGrid_getTile( grid, x, y )

    local tile = nil

    if MBGrid_checkTile(grid, x, y) then

        tile = grid[x][y]

    end

    return tile

end

--Modifies the tile.
function MBGrid_setTile( grid, x, y, tile )

    local success = false

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y] = tile

        success = true

    end

    return success

end


--Returns the data (d) value from a tile.
function MBGrid_getTileData( grid, x, y )

    local data = 0

    if MBGrid_checkTile(grid, x, y) then

        data = grid[x][y].d

    end

    return data

end

--Returns the data (d) value from a tile.
function MBGrid_getTileLight( grid, x, y )

    local l = Color.new()

    if MBGrid_checkTile(grid, x, y) then

        l = grid[x][y].l

    end

    return l

end

--Returns the data (d) value from a tile.
function MBGrid_setTileLight( grid, x, y, l )

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y].l = l

        return true

    end

end

--Returns the data (d) value from a tile.
function MBGrid_getTileProgress( grid, x, y )

    local p = 0

    if MBGrid_checkTile(grid, x, y) then

        p = grid[x][y].p

    end

    return p

end

--Returns if the tile is loaded.
function MBGrid_getTileLoaded( grid, x, y )

    local loaded = false

    if MBGrid_checkTile(grid, x, y) then

        loaded = grid[x][y].loaded

    end

    return loaded

end

--Returns the buffer (b) value from a tile.
function MBGrid_getTileBuffer( grid, x, y )

    local buffer = 0

    if MBGrid_checkTile(grid, x, y) then

        buffer = grid[x][y].b

    end

    return buffer

end

--Returns the mode (m) value from a tile.
function MBGrid_getTileMode( grid, x, y )

    local mode = 0

    if MBGrid_checkTile(grid, x, y) then

        mode = grid[x][y].m

    end

    return mode

end

--Returns the string (s) value from a tile.
function MBGrid_getTileString( grid, x, y )

    local string = 0

    if MBGrid_checkTile(grid, x, y) then

        string = grid[x][y].s

    end

    return string

end

--Returns the extra (e) table from a tile.
function MBGrid_getTileExtra( grid, x, y )

    local extra = 0

    if MBGrid_checkTile(grid, x, y) then

        extra = grid[x][y].e

    end

    return extra

end

--Returns the extra (e) table from a tile.
function MBGrid_setTileExtra( grid, x, y, e )
    
    local success = false

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y].e = e

        success = true

    end

    return success

end

--inserts the extra (e) table from a tile.
function MBGrid_insertTileExtra( grid, x, y, e )
    
    local success = false

    if MBGrid_checkTile(grid, x, y) then

        table.insert(grid[x][y].e, e)

        success = true

    end

    return success

end

--Returns the value stored at the index (id) from a tile.
function MBGrid_getTileIndexedValue( grid, x, y, id )

    local value = 0

    if MBGrid_checkTile(grid, x, y) then

        if not (grid[x][y][id] == nil) then

            value = grid[x][y][id]

        end

    end

    return value

end


--Modifies the data (d) value in a tile.
function MBGrid_setTileData( grid, x, y, data )

    local success = false

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y].d = data

        success = true

    end

    return success

end

--Returns the data (d) value from a tile.
function MBGrid_setTileProgress( grid, x, y, p )

    local success = false

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y].p = p

        success = true

    end

    return success

end

--Returns if the tile is loaded.
function MBGrid_setTileLoaded( grid, x, y, loaded )

    local success = false

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y].loaded = loaded

        success = true

    end

    return success

end

--Modifies the buffer (b) value in a tile.
function MBGrid_setTileBuffer( grid, x, y, buffer )

    local success = false

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y].b = buffer

        success = true

    end

    return success

end

--Modifies the mode (m) value in a tile.
function MBGrid_setTileMode( grid, x, y, mode )

    local success = false

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y].m = mode

        success = true

    end

    return success

end

--Modifies the string (s) value in a tile.
function MBGrid_setTileString( grid, x, y, string )

    local success = false

    if MBGrid_checkTile(grid, x, y) then

        grid[x][y].s = string

        success = true

    end

    return success

end

--Modifies the value stored at the index (id) in a tile.
function MBGrid_setTileIndexedValue( grid, x, y, id, value )

    local success = false

    if MBGrid_checkTile(grid, x, y) then

        if not ( grid[x][y][id] == nil ) then

            grid[x][y][id] = value

            success = true

        end

    end

    return success

end

--Basic grid smoothing function where 'n' is the minimal ammount of neighbors a tile needs and 'm' is the maximum
function MBGrid_basicSmooth(grid, n, m)

    local gridp = {w = #grid, h = #grid[1]}

    for i=1, gridp.w do

        for l=1, gridp.h do
            
            MBGrid_setTileBuffer(grid, i, l, MBGrid_getTileData(grid, i, l))

        end

    end

    for i=1, gridp.w do

        for l=1, gridp.h do

            local neighbors = 0

            local threshold = 0

            for s, m in ipairs(mask) do

                if MBGrid_getTileData(grid, i + m.x, l + m.y) > threshold then

                    neighbors = neighbors + 1

                end

            end

            if neighbors >= m then

                MBGrid_setTileBuffer(grid, i, l,  1)

            end

            if neighbors < n then

                MBGrid_setTileBuffer(grid, i, l, 0)

            end

        end

    end

    for i=1, gridp.w do

        for l=1, gridp.h do
            
            MBGrid_setTileData(grid, i, l, MBGrid_getTileBuffer(grid, i, l))

        end

    end

end