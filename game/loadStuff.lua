--load functions hath been banished to this realm

Setup = {}

Setup.colors = function()

    Colors = {}

    local r, g, b = Color.hex2rgb('#c97757')

    Terminal.print(r/255)
    Terminal.print(g/255)
    Terminal.print(b/255)

    Colors.background = Color.new(0.2, 0.2, 0.3)
    
    Colors.light = Color.new(0.95, 1, 0.9)
    Colors.char = Color.new(0.05, 0.05, 0.1)

    Colors.red = Color.new(0.9, 0.1, 0.2)
    Colors.green = Color.new(0.1, 0.9, 0.2)
    Colors.blue = Color.new(0.1, 0.1, 0.9)
    Colors.white = Color.new(1, 1, 1)

    Colors.cyan = Color.new(0.1, 0.8, 0.9)
    Colors.yellow = Color.new(0.95, 0.9, 0.1)
    Colors.magenta = Color.new(0.9, 0.1, 0.85)
    Colors.black = Color.new(0, 0, 0)

    Colors.skins = {
        depths = Color.new('#c37289'),
        insane = Color.new('#1f5f57'),

        sanari = Color.new('#d7b594'),
        vorosi = Color.new('#c09473'),
        karini = Color.new('#ad7757'),
        sarano = Color.new('#7a4841'),
        kivera = Color.new('#4d2b32'),
    }

end

Setup.seed = function()

    seed = ''
    for r = 1, 8 do
        seed = seed .. 1--love.math.random(0, 9) -- 0
    end
    Terminal.print('seed['..seed..']')
    math.randomseed(tonumber(seed))
    --the seed used for testing is 00000000 (chosen)

    startSeed = tonumber(seed)

    function NewSeed()

        local ss = ''
        for r = 1, 8 do
            ss = ss .. math.random(0, 9) -- 0
        end
        Terminal.print('seed['..ss..']')
        --math.randomseed(tonumber(seed))

        return tonumber(ss)

    end

end

Setup.measures = function()
    units = 8
end

Setup.camera = function()
    cam:lookAt(0, 0)
    cam:zoomTo(units)
end

Setup.tick = function()
    tick = false
    tickTimer = 0
    tickTime = 1/8
end

Setup.vectors = function()
    Terminal.print('creating vectors')
    deceleration = Vector.new(1, 1)
    gravity = Vector.new(0, 0)
end

Setup.prepare = function()

end