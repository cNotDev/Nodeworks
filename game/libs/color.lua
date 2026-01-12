-- Color data type

Color = {}
Color.__index = Color

Color.hex2rgb = function(hex)
    hex = hex:gsub("#","")
    return tonumber("0x"..hex:sub(1,2)), tonumber("0x"..hex:sub(3,4)), tonumber("0x"..hex:sub(5,6))
end

function Color.new(r, g, b, a)

  if type(r) == 'string' then

    local self = setmetatable({}, Color)
    
    local nr, ng, nb = Color.hex2rgb(r)

    self.r = nr/255
    self.g = ng/255
    self.b = nb/255

    self.a = 1
    
    return self

  else

    local self = setmetatable({}, Color)
    
    self.r = r or 0
    self.g = g or 0
    self.b = b or 0
    self.a = a or 1
    
    return self

  end

end

function Color.__add(a, b)
  return Color.new(a.r + b.r, a.g + b.g, a.b + b.b, a.a + b.a)
end

function Color.__sub(a, b)
  return Color.new(a.r - b.r, a.g - b.g, a.b - b.b, a.a - b.a)
end

function Color.__mul(a, b)
  if type(a) == "number" then
    return Color.new(a * b.r, a * b.g, a * b.b)--, a * b.a
  elseif type(b) == "number" then
    return Color.new(a.r * b, a.g * b, a.b * b)--, a.a * b
  else
    return Color.new(a.r * b.r, a.g * b.g, a.b * b.b)--, a.a * b.a
  end
end

function Color.__div(a, b)
  if type(b) == "number" then
    return Color.new(a.r / b, a.g / b, a.b / b)
  end
end

function Color.__unm(a)
  return Color.new(-a.r, -a.g, -a.b, -a.a)
end

function Color.random(min, max, div)

  div = div or 1

  return Color.new(math.random(min, max)/div, math.random(min, max)/div, math.random(min, max)/div)

end

function Color.random3(min, max, div)

  div = div or 1

  return Color.new(math.random(min.r, max.r)/div, math.random(min.g, max.g)/div, math.random(min.b, max.b)/div)

end

function Color.random3d(min, max, div)

  div = div or 1

  return Color.new(math.random(min.r, max.r)/div.r, math.random(min.g, max.g)/div.g, math.random(min.b, max.b)/div.b)

end

function Color:dot(other)
  return self.r * other.r + self.g * other.g + self.b * other.b + self.a * other.a
end

function Color:length()
  return math.sqrt(self.r * self.r + self.g * self.g + self.b * self.b + self.a * self.a)
end

function Color:normalize()
  local length = self:length()
  
  if length > 0 then
    return self / length
  else
    return Color.new()
  end
end

function Color:set()

    love.graphics.setColor(self.r, self.g, self.b, self.a)

end

function Color.merge(a, b)

    return Color.new(a.r * b.r, a.g * b.g, a.b * b.b)

end

function Color.random(a, b, div)

    local div = div or 10

    a = a * div
    b = b * div

    return Color.new(math.random(a.r, b.r), math.random(a.g, b.g), math.random(a.b, b.b), math.random(a.a, b.a))/div

end

function Color:saturate(level)

  local weight = {self.r, self.g, self.b}
  local weightAddress = {'r', 'g', 'b'}

  for rr=1, 4 do

    for r=1, #weight do
      if r > 1 then

        if weight[r] > weight[r-1] then

          local lw = weight[r]
          local la = weightAddress[r]

          weight[r] = weight[r-1]
          weight[r-1] = lw
          
          weightAddress[r] = weightAddress[r-1]
          weightAddress[r-1] = la

        end

      end
    end

  end

  for r=1, #weight do

    local mult = (3 * level)/r
    weight[r] = weight[r] * mult

  end
  --for r=1, #weight do

  --  Terminal.print(weightAddress[r]..' ['..weight[r]..']')

  --end

  local colorMatrix = {}

  for r=1, #weight do
    colorMatrix[weightAddress[r]] = weight[r]
  end

  self.r = colorMatrix['r']
  self.g = colorMatrix['g']
  self.b = colorMatrix['b']

end

function Color:copy()

  return Color.new(self.r, self.g, self.b, self.a)

end

return Color
