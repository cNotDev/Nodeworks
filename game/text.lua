texter = {}

texter.load = function()

    textManager = {}

    textManager.width = 200
    textManager.height = 300

    textinput = false

    textManager.cursor = {
        i = 1
    }

    textManager.text = ''

    textManager.sine = 0

    function love.textinput( t )

        if love.keyboard.isDown('lctrl') then

        else

            if textinput then

                textManager.text = string.sub(textManager.text, 1, textManager.cursor.i) .. t .. string.sub(textManager.text, textManager.cursor.i, #textManager.text)

                textManager.cursor.i = textManager.cursor.i + 1

            end

        end

    end

    function texter.keypressed(key)

        if key == 'return' then

            if love.keyboard.isDown('lshift') then

                texter.textinput('\n')

            end
            
        end

        if key == 'backspace' then

            textManager.text = string.sub(textManager.text, 1, textManager.cursor.i-2) .. string.sub(textManager.text, textManager.cursor.i, #textManager.text)
            
            textManager.cursor.i = textManager.cursor.i - 1

        end

    end

    function texter.draw()

        local x, y = 4, 4

        local ln = 4

        love.graphics.setColor(0.2, 0.2, 0.25)

        love.graphics.rectangle('fill', x - ln, y - ln, textManager.width + ln * 2, textManager.height + ln * 2)

        love.graphics.setColor(0.1, 0.1, 0.2)

        love.graphics.rectangle('fill', x, y, textManager.width, textManager.height)
        
        love.graphics.setColor(1, 1, 1)

        local txt = ''

        if math.sin(textManager.sine) > 0 then

            txt = string.sub(textManager.text, 1, textManager.cursor.i) .. '|' .. string.sub(textManager.text, textManager.cursor.i, #textManager.text)

        else

            txt = textManager.text

        end

        --love.graphics.print(txt)
        love.graphics.printf( txt, x, y, textManager.width, 'left')

        textManager.sine = textManager.sine + 1 / (math.pi*2)

    end

end

texter.load()