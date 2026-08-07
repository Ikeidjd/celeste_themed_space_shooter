local game = require "src.misc.game"
local gamestateList = require "src.gamestate.list"
local fonts = require "src.res.fonts"

local function loadGamestates()
    require "src.gamestate.infinite"
    require "src.gamestate.gameover"
    require "src.gamestate.menu"
    require "src.gamestate.instructions"
end

function love.load()
    if unpack then table.unpack = unpack end
    love.window.setMode(600, 600, {fullscreen = false, resizable = true})
    love.window.setTitle('Celeste')
    love.graphics.setFont(fonts[16])
    loadGamestates()
    gamestateList.menuGamestate:new()
    math.randomseed(os.time())
    for key, value in pairs(gamestateList) do
        print(key, value)
    end
end

function love.draw()
    game.gamestate:update()
    Pressed = {}
    Released = {}
end

function love.keypressed(key)
    Pressed[key] = true
end

function love.keyreleased(key)
    Released[key] = true
end