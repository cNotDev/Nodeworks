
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

--Grid_emptyTile = { d = 0, q = 0, b = 0, m = 0, l = Color.new(), nl = Color.new(), loaded = false, p = 0, r = 0, alpha = false, beta = false}

function Grid_newTile()

    return {
        d = 0,
        q = 0,
        b = 0,
        m = 0,
        l = Color.new(),
        loaded = false,
        p = 0,
        depth = 0,
        depthBuffer = 0,
        alpha = false,
        beta = false,
        t = 0,
        cs = {},
    }

end

function Grid_copyTile(tile)

    return {
        d = tile.d,
        q = tile.q,
        b = tile.b,
        m = tile.m,
        l = Color.new(tile.l.r, tile.l.g, tile.l.b),
        loaded = tile.loaded,
        p = tile.p,
        depth = tile.depth,
        depthBuffer = tile.depthBuffer,
        alpha = tile.alpha,
        beta = tile.beta,
        t = tile.t,
        cs = {},
    }

end

--Creates a new grid with the given dimentions
function Grid_newGrid(width, height)

    local grid = {}

    for i = 1, width do

        local line = {}

        for j = 1, height do

            --each tile has 4 normal values ("d" for "Data", "b" for "Buffer", m for "Mode" and "s" for "String" ) and an extra table (e, for "Extra")
            --local tile = { d = 0, q = 0, b = 0, m = 0, l = Color.new(), loaded = false, p = 0, r = 0, alpha = false, beta = false}

            table.insert( line, Grid_newTile() )

        end

        table.insert( grid, line )

    end

    return grid

end


--Returns the grid width (w) and height (h)
function Grid_getDimentions( grid )

    local w, h = #grid, #grid[1]

end


--Checks if a tile exists in the given position
function Grid_checkTile( grid, x, y )

    local tileFound = false

    if grid[x] == nil == false then

        if grid[x][y] == nil == false then

            tileFound = true
            
        end

    end

    return tileFound

end

--Returns the tile.
function Grid_getTile( grid, x, y )

    local tile = nil

    if Grid_checkTile(grid, x, y) then

        tile = grid[x][y]

    end

    return tile

end

--Modifies the tile.
function Grid_setTile( grid, x, y, tile )

    local success = false

    if Grid_checkTile(grid, x, y) then

        grid[x][y] = tile

        success = true

    end

    return success

end


--Returns the data (d) value from a tile.
function Grid_getTileData( grid, x, y )

    local data = 0

    if Grid_checkTile(grid, x, y) then

        data = grid[x][y].d

    end

    return data

end

--Returns the data (d) value from a tile.
function Grid_getTileLight( grid, x, y )

    local l = Color.new()

    if Grid_checkTile(grid, x, y) then

        l = grid[x][y].l

    end

    return l

end

--Returns the data (d) value from a tile.
function Grid_setTileLight( grid, x, y, l )

    if Grid_checkTile(grid, x, y) then

        grid[x][y].l = l

        return true

    end

end

--Returns the data (d) value from a tile.
function Grid_getTileProgress( grid, x, y )

    local p = 0

    if Grid_checkTile(grid, x, y) then

        p = grid[x][y].p

    end

    return p

end

--Returns if the tile is loaded.
function Grid_getTileLoaded( grid, x, y )

    local loaded = false

    if Grid_checkTile(grid, x, y) then

        loaded = grid[x][y].loaded

    end

    return loaded

end

--Returns the buffer (b) value from a tile.
function Grid_getTileBuffer( grid, x, y )

    local buffer = 0

    if Grid_checkTile(grid, x, y) then

        buffer = grid[x][y].b

    end

    return buffer

end

--Returns the mode (m) value from a tile.
function Grid_getTileMode( grid, x, y )

    local mode = 0

    if Grid_checkTile(grid, x, y) then

        mode = grid[x][y].m

    end

    return mode

end

--Returns the string (s) value from a tile.
function Grid_getTileString( grid, x, y )

    local string = 0

    if Grid_checkTile(grid, x, y) then

        string = grid[x][y].s

    end

    return string

end

--Returns the extra (e) table from a tile.
function Grid_getTileExtra( grid, x, y )

    local extra = 0

    if Grid_checkTile(grid, x, y) then

        extra = grid[x][y].e

    end

    return extra

end

--Returns the extra (e) table from a tile.
function Grid_setTileExtra( grid, x, y, e )
    
    local success = false

    if Grid_checkTile(grid, x, y) then

        grid[x][y].e = e

        success = true

    end

    return success

end

--inserts the extra (e) table from a tile.
function Grid_insertTileExtra( grid, x, y, e )
    
    local success = false

    if Grid_checkTile(grid, x, y) then

        table.insert(grid[x][y].e, e)

        success = true

    end

    return success

end

--Returns the value stored at the index (id) from a tile.
function Grid_getTileIndexedValue( grid, x, y, id )

    local value = 0

    if Grid_checkTile(grid, x, y) then

        if not (grid[x][y][id] == nil) then

            value = grid[x][y][id]

        end

    end

    return value

end


--Modifies the data (d) value in a tile.
function Grid_setTileData( grid, x, y, data )

    local success = false

    if Grid_checkTile(grid, x, y) then

        grid[x][y].d = data

        success = true

    end

    return success

end

--Returns the data (d) value from a tile.
function Grid_setTileProgress( grid, x, y, p )

    local success = false

    if Grid_checkTile(grid, x, y) then

        grid[x][y].p = p

        success = true

    end

    return success

end

--Returns if the tile is loaded.
function Grid_setTileLoaded( grid, x, y, loaded )

    local success = false

    if Grid_checkTile(grid, x, y) then

        grid[x][y].loaded = loaded

        success = true

    end

    return success

end

--Modifies the buffer (b) value in a tile.
function Grid_setTileBuffer( grid, x, y, buffer )

    local success = false

    if Grid_checkTile(grid, x, y) then

        grid[x][y].b = buffer

        success = true

    end

    return success

end

--Modifies the mode (m) value in a tile.
function Grid_setTileMode( grid, x, y, mode )

    local success = false

    if Grid_checkTile(grid, x, y) then

        grid[x][y].m = mode

        success = true

    end

    return success

end

--Modifies the string (s) value in a tile.
function Grid_setTileString( grid, x, y, string )

    local success = false

    if Grid_checkTile(grid, x, y) then

        grid[x][y].s = string

        success = true

    end

    return success

end

--Modifies the value stored at the index (id) in a tile.
function Grid_setTileIndexedValue( grid, x, y, id, value )

    local success = false

    if Grid_checkTile(grid, x, y) then

        if not ( grid[x][y][id] == nil ) then

            grid[x][y][id] = value

            success = true

        end

    end

    return success

end

--Basic grid smoothing function where 'n' is the minimal ammount of neighbors a tile needs and 'm' is the maximum
function Grid_basicSmooth(grid, n, m)

    local gridp = {w = #grid, h = #grid[1]}

    for i=1, gridp.w do

        for l=1, gridp.h do

            local tile = Grid_getTile(grid, i, l)

            tile.b = tile.d
            
            --Grid_setTileBuffer(grid, i, l, Grid_getTileData(grid, i, l))

        end

    end

    for i=1, gridp.w do

        for l=1, gridp.h do

            local neighbors = 0

            local threshold = 0

            local tile = Grid_getTile(grid, i, l)

            for s, m in ipairs(mask) do
                
                local ntile = Grid_getTile(grid, i + m.x, l + m.y)

                if ntile then

                    if ntile.d > threshold then

                        neighbors = neighbors + 1

                    end

                end

            end

            if neighbors >= m then

                --Grid_setTileBuffer(grid, i, l,  1)
                tile.b = 1

            end

            if neighbors < n then

                --Grid_setTileBuffer(grid, i, l, 0)
                tile.b = 0

            end

        end

    end

    for i=1, gridp.w do

        for l=1, gridp.h do

            local tile = Grid_getTile(grid, i, l)
            
            tile.d = tile.b
            --Grid_setTileData(grid, i, l, Grid_getTileBuffer(grid, i, l))

        end

    end

end