easings = {}
function easings.easeInOutBack(x, self)
    local c1 = 2
    local c2 = c1 * 2
    return x < 0.5 and (2 * x) ^ 2 * ((c2 + 1) * 2 * x - c2) / 2 or ((2 * x - 2) ^ 2 * ((c2 + 1) * (x * 2 - 2) + c2) + 2) / 2
end

function easings.custom(x)

    x = (x * 2)-1
    
    local y = 0

    if x > -1 and x < 1 then y = 0.5 + ((x/2)/math.abs(x)) * math.sqrt(math.abs(x)) end

    return y or 0

end