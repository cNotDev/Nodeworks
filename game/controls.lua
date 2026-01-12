keys = {
}

keys['up'] = 'w'
keys['left'] = 'a'
keys['down'] = 's'
keys['right'] = 'd'
keys['jump'] = 'space' --not used
keys['dash'] = 'x' --not used
keys['run'] = 'lshift' --not used
keys['mouse1'] = 1
keys['mouse2'] = 2
keys['menu'] = 'tab'
keys['grab'] = 'e'
keys['hold'] = 'z'
keys['intense'] = 'lshift'
keys['ragdoll'] = 'x'
keys['forceFollow'] = 'f'
keys['freeze'] = 'g'--freeze when held

input = {
    up = false,
    left = false,
    down = false,
    right = false,
    jump = false,
    dash = false,
    run = false,
    mouse1 = false,
    mouse2 = false,
    menu = false,
}

function updateInputs()

    input.up = false
    input.left = false
    input.down = false
    input.right = false
    input.jump = false
    input.dash = false
    input.run = false
    input.mouse1 = false
    input.mouse2 = false
    
    input.menu = false

    if love.keyboard.isDown(keys['up']) then input.up = true end
    if love.keyboard.isDown(keys['left']) then input.left = true end
    if love.keyboard.isDown(keys['down']) then input.down = true end
    if love.keyboard.isDown(keys['right']) then input.right = true end
    if love.keyboard.isDown(keys['jump']) then input.jump = true end
    if love.keyboard.isDown(keys['dash']) then input.dash = true end
    if love.keyboard.isDown(keys['run']) then input.run = true end

    if love.mouse.isDown(keys['mouse1']) then input.mouse1 = true end
    if love.mouse.isDown(keys['mouse2']) then input.mouse2 = true end
    
    if love.keyboard.isDown(keys['menu']) then input.menu = true end

end