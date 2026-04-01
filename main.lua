--[[

    going to try my best at this lua stuff
    gd50 gamedev mode

]]

--[[
    push is a library that will allow us to draw our game at a virtual
    resolution, instead of however large our window is; used to provide
    a more retro aesthetic
]]
push = require 'push'


--[[
    the "Class" library we're using will allow us to represent anything in
    our game as code, rather than keeping track of many disparate variables and
    methods
]]
Class = require 'class'

--[[
    our Paddle class, which stores position and dimensions for each Paddle
    and the logic for rendering them
]]
require 'Paddle'

--[[
    our Ball class, which isn't much different than a Paddle structure-wise
    but which will mechanically function very differently
]]
-- require 'Ball'



-- size of the game window
WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

--size we are actuallt trying to emulate with push
VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

-- speed at which we will move our paddle; multiplied by DT in update
PADDLE_SPEED = 200
 


-- runs the game first at start up, only once. used to initialize the game
function love.load()
    love.graphics.setDefaultFilter('nearest', 'nearest')

    -- retro looking font we can use for any obj
    smallFont = love.graphics.newFont('font.ttf', 8)

    -- larger font for drawing score on screen
    scoreFont = love.graphics.newFont('font.ttf', 32)

    --sets love2d active font to smallFont obj
    love.graphics.setFont(smallFont)

    push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {
        vsync = true,
        fullscreen = false,
        resizable = true
    })

    --init score variables, sued for rendering on the sceen and keeping trasck of winner
    player1score = 0
    player2score = 0

    -- paddle positions on the Y axis (they can only move up or down)
    player1 = Paddle(10, 30, 5, 20)
    player2 = Paddle(VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 30, 5, 20)
end

function love.update(dt)
    -- player1 movement
    if love.keyboard.isDown('w') then
        -- add negative paddle speed to current Y; scaled by deltaTime
        player1.y = player1.y + -PADDLE_SPEED * dt
    elseif love.keyboard.isDown('s') then
        -- add positive paddle speed to current Y; scaled by deltaTime
        player1.y = player1.y + PADDLE_SPEED * dt
    end

    --player 2 movement
    if love.keyboard.isDown('up') then
        -- add negative paddle speed to current Y; scaled by deltaTime
        player2.y = player2.y + -PADDLE_SPEED * dt
    elseif love.keyboard.isDown('down') then
        -- add positive paddle speed to current Y; scaled by deltaTime
        player2.y = player2.y + PADDLE_SPEED * dt
    end
end



function love.resize(w, h)
    push:resize(w, h)
end 



-- this howe we puitting shit on the screen naaaaaaaa
function love.draw()
    -- begin rendering at virtual resolution
    -- anything between 'start' and 'end' will be rendered at virtual res
    push:apply('start')

    --clear screen with specific color; in this case, a color similar
    -- to some version of the original Pong
    love.graphics.clear(40/255, 45/255, 52/255, 1) -- greyish color

    --SCORE, on left and right side of screen
    -- needs to switch fonts before displaying (smallfont vs big)
    love.graphics.setFont(scoreFont)
    love.graphics.print(tostring(player1score), VIRTUAL_WIDTH / 2 - 50, VIRTUAL_HEIGHT / 3)
    love.graphics.print(tostring(player2score), VIRTUAL_WIDTH / 2 + 30, VIRTUAL_HEIGHT / 3)


    -- render first paddle (left)
    --love.graphics.rectangle('fill', 10, 30, 5, 20)
    player1:render()

    -- render second paddle (right)
    --love.graphics.rectangle('fill', VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 50, 5, 20)
    player2:render()

    -- render ball (center)
    love.graphics.rectangle('fill', VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, 4)



    -- draws welcome text at top of screen
    love.graphics.printf('Hello Pong!', 0, 20, VIRTUAL_WIDTH, 'center')

    --end rendering at virtual resolution
    push:apply('end')    
    
end


--[[
    Keyboard handling called by Love2d each frame;
    passes in the key we pressed so we can access.
]]
function love.keypressed(key)
    -- keys can be accessed by String name
    if key == 'escape' then
        love.event.quit()
    end
end

