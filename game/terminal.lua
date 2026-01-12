Terminal = {}
Terminal.canvas = love.graphics.newCanvas(720, 360)
Terminal.canvasBuffer = love.graphics.newCanvas(720, 360)

fw = font:getWidth('a')

function Terminal.print(string)

    print(string)

    --string = formatString(string, Terminal.canvas:getWidth()/fw)

    --Terminal.canvasBuffer = Terminal.canvas

    local pc = love.graphics.getCanvas()

    love.graphics.setCanvas(Terminal.canvasBuffer)

        love.graphics.draw(Terminal.canvas)

    love.graphics.setCanvas(pc)

    local pc = love.graphics.getCanvas()

    love.graphics.setCanvas(Terminal.canvas)
    
        local cw, ch = Terminal.canvas:getWidth(), Terminal.canvas:getHeight()

        love.graphics.setColor(0, 0, 0)
        
        love.graphics.rectangle('fill', 0, 0, cw, ch)

        love.graphics.setColor(1, 1, 1)
        
        local h = font:getHeight(string)
        
        love.graphics.draw(Terminal.canvasBuffer, 0, -(h-2))

        love.graphics.print(string, 0, ch-h)

    love.graphics.setCanvas(pc)

end

function formatString(string, limit)

    if string then

        local j = 0
        for i = 1, #string do
            j = j + 1
            if j > limit-1 then

                string = string:sub(1, i)..'\n'string:sub(i+1, #string)

                j = 0

            end
        end

        return string

    end

end