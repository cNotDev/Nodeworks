function round(num, numDecimalPlaces)
    local mult = 10^(numDecimalPlaces or 0)
    return math.floor(num * mult + 0.5) / mult
end

function distance ( x1, y1, x2, y2 )
    local dx = x1 - x2
    local dy = y1 - y2
    return math.sqrt ( dx * dx + dy * dy )
end

function isPair(n)

    return n % 2 == 0

end

function dist ( x1, x2 )
    
    y1=0
    y2=0

    local dx = x1 - x2
    local dy = y1 - y2
    return math.sqrt ( dx * dx + dy * dy )
end

function zDistance(x1,y1,z1,x2,y2,z2)
    return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2 + (z2 - z1) ^ 2)
end

function colided(x1,y1,w1,h1, x2,y2,w2,h2)
    return x1 < x2+w2 and
           x2 < x1+w1 and
           y1 < y2+h2 and
           y2 < y1+h1
end

function math.getAngle(x1, y1, x2, y2)

    local angle = math.atan2(x2-x1,y2-y1)


    return angle
end

function smooth(n, m, s)

    local p= n + ( m - n ) / s

    return p
end

function smoothTurn(current, goal, dt)
    local diff = (goal-current+math.pi)%(2*math.pi)-math.pi
    if(diff>dt)then --this means that we still need to speed up
      return current + dt
    end
    if(diff<-dt)then --and this means we need to slow down
      return current - dt
    end
    return goal --if diff equals 0 then just return goal
end

function deepcopy(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in next, orig, nil do
            copy[deepcopy(orig_key)] = deepcopy(orig_value)
        end
        setmetatable(copy, deepcopy(getmetatable(orig)))
    else -- number, string, boolean, etc
        copy = orig
    end
    return copy
end

function circleColider(x1, y1, s1, x2, y2, s2)

    return distance(x1, y1, x2, y2)<s1+s2

end

function textBox(text, x, y, fs, tonedown)

    love.graphics.setColor(0.1, 0.1, 0.2)
    love.graphics.rectangle("fill", x, y, (#text/2)*(fs/tonedown), fs/tonedown)
    
    love.graphics.setColor(0.2, 0.2, 0.3)
    love.graphics.rectangle("line", x, y, (#text/2)*(fs/tonedown), fs/tonedown)
    
    love.graphics.setColor(1, 1, 1)
    love.graphics.print(text, x+(0), y+(0), 0, 1/(tonedown/5), 1/(tonedown/5))

end


math.lengthOf = function( a, b )
    if (b == nil) then
        b = {x=0,y=0}
    end
    local width, height = b.x-a.x, b.y-a.y
    return (width*width + height*height)^0.5 -- math.sqrt(width*width + height*height)
        -- nothing wrong with math.sqrt, but I believe the ^.5 is faster
end

-- Returns the angle in degrees between the first and second points, measured at the centre
-- Always a positive value
function angleAt( centre, first, second )
	local a, b, c = centre, first, second
	local ab = math.lengthOf( a, b )
	local bc = math.lengthOf( b, c )
	local ac = math.lengthOf( a, c )
	local angle = math.deg( math.acos( (ab*ab + ac*ac - bc*bc) / (2 * ab * ac) ) )
	return angle
end

-- Linear interpolation between two numbers.
function lerp(a,b,t) return (1-t)*a + t*b end
function lerp2(a,b,t) return a+(b-a)*t end


 -- vector metatable:
 Vector = {}
 Vector.__index = Vector
 
 -- vector constructor:
 function Vector.new(x, y)
   local v = {x = x or 0, y = y or 0}
   setmetatable(v, Vector)
   return v
 end
 
 -- vector addition:
 function Vector.__add(a, b)
   return Vector.new(a.x + b.x, a.y + b.y)
 end
 
 -- vector subtraction:
 function Vector.__sub(a, b)
   return Vector.new(a.x - b.x, a.y - b.y)
 end
 
 -- multiplication of a vector by a scalar:
function Vector.__mul(a, b)
    if type(a) == "number" then
        return Vector.new(b.x * a, b.y * a)
    elseif type(b) == "number" then
        return Vector.new(a.x * b, a.y * b)
    elseif type(a) == "table" and type(b) == "table" then
        return vecMult(a, b)
        --error("Can only multiply vector by scalar. "..type(a))
    else
        error("Can only multiply vector by another vector or a scalar. ("..type(a)..'*'..type(b)..')')
    end
 end
 
 -- dividing a vector by a scalar:
 function Vector.__div(a, b)
    if type(b) == "number" then
       return Vector.new(a.x / b, a.y / b)
    else
       -- return dotProduct(a, b)
       error("Invalid argument types for vector division.")
    end
 end
 
 -- vector equivalence comparison:
 function Vector.__eq(a, b)
     return a.x == b.x and a.y == b.y
 end
 
 -- vector not equivalence comparison:
 function Vector.__ne(a, b)
     return not Vector.__eq(a, b)
 end
 
 -- unary negation operator:
 function Vector.__unm(a)
     return Vector.new(-a.x, -a.y)
 end
 
 -- vector < comparison:
 function Vector.__lt(a, b)
      return a.x < b.x and a.y < b.y
 end
 
 -- vector <= comparison:
 function Vector.__le(a, b)
      return a.x <= b.x and a.y <= b.y
 end
 
 -- vector value string output:
 function Vector:tostring()
      return "(" .. self.x .. ", " .. self.y .. ")"
 end
 
 -- vector value string output:
 function Vector:mag()
      return Vector.distance(self, Vector.new())
 end

 function Vector.getAngle(a, b)

    return math.getAngle(a.x, a.y, b.x, b.y)
    
 end
 
 function Vector.distance(a, b)

    return distance(a.x, a.y, b.x, b.y)
    
 end

 function Vector.sincos(r)

    return Vector.new( math.sin(r), math.cos(r) )

 end

 function Vector.random(min, max)

    local r = math.rad(math.random(0, 359))

    return Vector.sincos(r) * math.random(min, max)

 end

 function Vector:round()

    return Vector.new(round(self.x), round(self.y))

 end

 function Vector:separate()

    return self.x, self.y

 end

 function Vector:diagonal(mode)

    local d = self.x + self.y

    if mode == 'abs' then

        d = math.abs(self.x) + math.abs(self.y)

    end

    return d

 end

function clamp(n, min, max)

    local d = n
    local w = false

    repeat

        if d > max then

            d = min + ( d - max )

        elseif d < min then

            d = max - ( min - d )

        else

            w = true

        end

    until w

    return d

end

function Vector:restart()

    self.x = 0
    self.y = 0

end

function smallestAngleDiff( target, source )
    return math.atan2(math.sin(source-target), math.cos(source-target))
end

function dotProduct(vector1, vector2)
    return vector1.x * vector2.x + vector1.y * vector2.y
end
function vecMult(vector1, vector2)
    return Vector.new(vector1.x * vector2.x, vector1.y * vector2.y)
end

-- Function to calculate the closest point on a line segment to a given position
function closestPointOnLineSegment(startPoint, endPoint, position)
    local line = endPoint - startPoint -- Vector representing the line segment
    local lineLength = line:mag() -- Length of the line segment

    if lineLength == 0 then
        -- If the line segment has zero length, return the start point
        return startPoint
    end

    -- Calculate the parameter t, which represents the position of the closest point on the line segment
    local t = dotProduct(position - startPoint, line) / (lineLength * lineLength)

    -- Clamp t to ensure the closest point lies within the line segment
    t = math.max(0, math.min(1, t))

    -- Calculate the closest point on the line segment
    local closestPoint = startPoint + line * t

    return closestPoint
end
