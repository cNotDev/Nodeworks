 -- Texture metatable:
 Texture = {}
 Texture.__index = Texture
 
 -- Texture constructor:
 function Texture.new(atlas, quad, size, scale, offset)

    if type(atlas) == 'string' then
        atlas = love.graphics.newImage(atlas)
    end
    if type(quad) == 'table' then
        quad = love.graphics.newQuad(quad.x, quad.y, quad.w, quad.h, atlas)
    end
    scale = scale or 1

    local t = {
        atlas = atlas,
        quad = quad,
        size = size,
        scale = scale,
        offset = offset,
    }

   setmetatable(t, Texture)
   return t
 end

 function Texture:draw(px, py, scale, rotation, kx, ky)

    love.graphics.draw(Texture.atlas, Texture.quad, px, py, rotation, scale * Texture.scale, scale, kx, ky)

 end