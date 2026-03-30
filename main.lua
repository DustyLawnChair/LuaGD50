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
-- require 'Paddle'

--[[
    our Ball class, which isn't much different than a Paddle structure-wise
    but which will mechanically function very differently
]]
-- require 'Ball'



-- size of the game window
WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

--size we are actuallt trying to emulate with push



-- runs the game first at start up, only once. used to initialize the game
function love.load()
    love.window.setMode(WINDOW_WIDTH, WINDOW_HEIGHT, {
        fullscreen = false;
        resizable = true;
        vsync = false;
    })
end


-- this howe we puitting shit on the screen naaaaaaaa
function love.draw()
    love.graphics.printf(
        'Hello Pong!',             -- text to render
        0,                         -- starting X (zero since we are going to center it) 
        WINDOW_HEIGHT / 2 - 6,     -- starting Y (halfway down the screen)
        WINDOW_WIDTH,              -- number of pixels to center within ()
        'center')
end

