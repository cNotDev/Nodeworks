--to do:
--add gameStates

function love.load()
    
    root = root or ''

    font = love.graphics.newFont(15)
    love.graphics.setFont(font)

    require(root..'terminal')

    Terminal.print 'launching'
    
    love.graphics.setDefaultFilter('nearest', 'nearest')

    Terminal.print('setting up function lists')

    engine = {}

    engine.quit = function()
        love.event.quit()
    end

    loadFunctions = {}
    updateFunctions = {}
    drawFunctions = {}
    keyPressFunctions = {}
    mousePressFunctions = {}
    wheelmoveFunctions = {}

    mouse = {
        x=0,y=0,
        sx=0,sy=0
    }

    --
    
    Terminal.print 'setting up screen data'
    screen = {w = love.graphics.getWidth(), h = love.graphics.getHeight()}
    virtualScreen = {w = 1366/1, h = 768/1}
    virtualScreen = screen

    Terminal.print 'creating canvases'
    canvases = {
        virtualScreen = love.graphics.newCanvas(1366, 768)
    }
    
    love.keyboard.setKeyRepeat(true)
    love.graphics.setLineStyle( 'rough' )
    
    Terminal.print 'loading libraries'
    require (root..'libs/generalMath')
    require (root..'libs/easings')
    require (root..'libs/color')
    require (root..'libs/functions')
    --require (root..'libs/vector3')

    vectors = {
        null = Vector.new(),
        up = Vector.new(0, 1),
    }

    --require (root..'libs/vecDraw')
    require (root..'config')
    --require (root..'libs/tags')
    --require (root..'libs/MBGrid')
    require (root..'libs/OBGrid')
    --require (root..'libs/ZGrid')
    require (root..'text')
    require (root..'requirements')
    camera = require (root..'libs/camera')

    require (root..'game')

    Terminal.print 'creating global variables'
    mouse.position = Vector.new()
    
    screen.center = Vector.new(screen.w/2, screen.h/2)

    --

    cam = camera(virtualScreen.w, virtualScreen.h)
    
    camPos = Vector.new(cam:position())
    
    --cam:lookAt(0, 0)

    globalKeyPress = ''

    paused = false

    for i, func in ipairs(loadFunctions) do

        Terminal.print('activating load function ['..i..']')

        func()

    end

    Terminal.print 'finished loading'

    frame = 0

end

function love.update(dt)

    mouse.sx = love.mouse.getX()
    mouse.sy = love.mouse.getY()

    mouse.sPosition = Vector.new(mouse.sx, mouse.sy)

    local r = Vector.getAngle(screen.center, mouse.sPosition)

    local dw = virtualScreen.w / screen.w
    local dh = virtualScreen.h / screen.h
    local ss = dw
    if dh < dw then ss = dh end

    local d = Vector.distance(screen.center, mouse.sPosition) / (cam:getZoom() / ss)

    camPos = Vector.new(cam:position())

    mouse.position = camPos +  Vector.sincos(r) * d

    updateInputs()

    --if dt > 2/60 then dt = 2/60 end

    if textinput then

    else

        for i, func in ipairs(updateFunctions) do

            func(dt)

        end

    end

end

function love.keypressed(key)

    if key == 'return' and not love.keyboard.isDown('lshift') and not love.keyboard.isDown('lctrl') then

        if textinput then

            local txt = textManager.text

            local cmd = txt
            local data = ''

            for r=1, #txt do

                if string.sub(txt, r, r) == ' ' then

                    cmd = string.sub(txt, 1, r-1)
                    data = string.sub(txt, r+1, #txt)

                    break

                end

            end
            
            Terminal.print(cmd)

            if string.sub(txt, 1, 1) == '/' then

                if cmd == '/bool' then

                    local txt = data

                    if config[txt] ~= nil then

                        if type(config[txt]) == 'boolean' then

                            config[txt] = not config[txt]

                            local truth = 'false'

                            if config[txt] then truth = 'true' end

                            Terminal.print('config['..txt..'] toggled to ['..truth..']')

                        else

                            Terminal.print('config['..txt..'] is not a boolean')

                        end

                    else

                        Terminal.print('config['..txt..'] does not exist')

                    end

                elseif cmd == '/key' then

                    local con = ''
                    local dat = ''
        
                    for r=1, #data do
        
                        if string.sub(data, r, r) == ' ' then
        
                            con = string.sub(data, 1, r-1)
                            dat = string.sub(data, r+1, #data)

                            break
        
                        end
        
                    end

                    if keys[con] ~= nil then

                        if type(keys[con]) == 'string' then

                            local ndat = dat

                            if type(ndat) ~= 'string' then

                                Terminal.print('['..ndat..'] is not a string, ['..con..'] was not updated')

                            end

                            keys[con] = ndat or keys[con]

                            if keys[con] == ndat then Terminal.print('keys['..con..'] updated to ['..ndat..']') end

                            

                        else

                            Terminal.print('keys['..con..'] is not a string')

                        end

                    else

                        Terminal.print('keys['..con..'] does not exist')

                    end

                elseif cmd == '/number' then

                    local con = ''
                    local dat = ''
        
                    for r=1, #data do
        
                        if string.sub(data, r, r) == ' ' then
        
                            con = string.sub(data, 1, r-1)
                            dat = string.sub(data, r+1, #data)

                            break
        
                        end
        
                    end

                    if config[con] ~= nil then

                        if type(config[con]) == 'number' then

                            local ndat = tonumber(dat) or 'null'

                            if type(ndat) ~= 'number' then

                                Terminal.print('['..ndat..'] is not a number, ['..con..'] was not updated')

                            end

                            config[con] = ndat or config[con]

                            if config[con] == ndat then Terminal.print('config['..con..'] updated to ['..ndat..']') end

                            

                        else

                            Terminal.print('config['..con..'] is not a number')

                        end

                    else

                        Terminal.print('config['..con..'] does not exist')

                    end

                elseif cmd == '/reset' then
                
                    reset()

                elseif cmd == '/lua' then

                    love.filesystem.write('tempCommand', data)
                    local func, error = love.filesystem.load('tempCommand')

                    func()

                end

            end

            textManager.text = ''

        else
        
            texter.load()

        end

        textinput = not textinput

    end

    if textinput then

        if love.keyboard.isDown("lctrl","rctrl") then

            if key == 'c' then

                love.system.setClipboardText( textManager.text )
                Terminal.print('trying to copy "'..textManager.text..'" to clipboard')

            end
            if key == 'v' then

                local txt = love.system.getClipboardText()
                love.textinput(txt)
                textManager.cursor.i = textManager.cursor.i + (#txt)-1

            end

        end

        if key == 'return' then

            if love.keyboard.isDown('lshift') then
    
                love.textinput('\n')
    
            end
            
        end
    
        if key == 'backspace' then
    
            textManager.text = string.sub(textManager.text, 1, textManager.cursor.i-2) .. string.sub(textManager.text, textManager.cursor.i, #textManager.text)
            
            if textManager.cursor.i ~= 1 then

                textManager.cursor.i = textManager.cursor.i - 1

            end
    
        end

    else

        globalKeyPress = key

        for i, func in ipairs(keyPressFunctions) do

            func(key)

        end

    end

    if key == 'escape' then

        if textinput then
            
            texter.load()

            textinput = false

        else

            if paused then 
                menu = menus.main
                paused = false
            else
                engine.quit()
            end

        end

    end

end

function love.draw()

    frame = frame + 1

    for i, func in ipairs(drawFunctions) do

        func()

    end

    globalKeyPress = ''

end

function love.mousepressed(x, y, button)

    for i, func in ipairs(mousePressFunctions) do

        func(x, y, button)

    end

end

function love.wheelmoved(x, y)

    for i, func in ipairs(wheelmoveFunctions) do

        func(x, y)

    end

end