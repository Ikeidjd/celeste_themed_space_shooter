local gamestate = require "src.gamestate.gamestate"
local gamestateList = require "src.gamestate.list"
local scrollingBackground = require "src.misc.scrollingBackground"
local sprites = require "src.res.sprites"
local audio = require "src.res.audio"
local game = require "src.misc.game"
local fonts = require "src.res.fonts"

local gameOverGamestate = {
    music = audio.infinite,
    background = scrollingBackground:new({sprite = sprites.gameover}),
    maxScore = 0,
    seconds = 0,
    highScore = 0,
    type = 'gameOverGamestate'
}

gamestate:extend(gameOverGamestate)

local function readHighScore(self)
    local save = io.open('res/save/save.txt', 'r')
    self.highScore = save and save:read('n') or 0
    if save then save:close() end
end

local function writeHighScore(self)
    if self.maxScore + math.floor(self.seconds) > self.highScore then
        local save = io.open('res/save/save.txt', 'w')
        save:write(self.maxScore + math.floor(self.seconds))
        save:close()
    end
end

function gameOverGamestate:init()
    self.maxScore = game.gamestate.maxScore
    self.seconds = game.gamestate.seconds
    gamestate.init(self)
    readHighScore(self)
    writeHighScore(self)
    audio.playSoundEffect(audio.bigBrotherPlayerCollide)
end

local function background(self)
    self.background:update()
end

local function printOutlined(text, y)
    local prevFont = love.graphics.getFont()
    love.graphics.setFont(fonts[40])
    love.graphics.printf({{0, 0, 0}, text}, -2, y, 600, 'center')
    love.graphics.printf({{0, 0, 0}, text}, 2, y, 600, 'center')
    love.graphics.printf({{0, 0, 0}, text}, 0, y - 1, 600, 'center')
    love.graphics.printf({{0, 0, 0}, text}, 0, y + 1, 600, 'center')
    love.graphics.printf({{0, 0, 0}, text}, -2, y - 1, 600, 'center')
    love.graphics.printf({{0, 0, 0}, text}, -2, y + 1, 600, 'center')
    love.graphics.printf({{0, 0, 0}, text}, 2, y - 1, 600, 'center')
    love.graphics.printf({{0, 0, 0}, text}, 2, y + 1, 600, 'center')
    love.graphics.printf(text, 0, y, 600, 'center')
    love.graphics.setFont(prevFont)
    return y + 100
end

local function displayScore(self)
    local y = 130
    y = printOutlined('Puntos máximos: ' .. self.maxScore, y)
    y = printOutlined('Tiempo sobrevivido: ' .. math.floor(self.seconds), y)
    y = printOutlined('Puntuación total: ' .. self.maxScore + math.floor(self.seconds), y)
    y = printOutlined('High score anterior: ' .. self.highScore, y)
end

local function checkKeyboardInput()
    if Pressed['r'] then gamestateList.infiniteGamestate:new()
    elseif love.keyboard.isDown('escape') then gamestateList.menuGamestate:new() end
end

function gameOverGamestate:update()
    background(self)
    displayScore(self)
    checkKeyboardInput()
    --love.graphics.setFont(love.graphics.newFont(20))
    --love.graphics.print('RIP CELESTE STORBY')
end

return gameOverGamestate