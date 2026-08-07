local gamestate = require "src.gamestate.gamestate"
local gamestateList = require "src.gamestate.list"
local scrollingBackground = require "src.misc.scrollingBackground"
local audio = require "src.res.audio"
local text = require "src.res.text"

local instructionsGamestate = {
    background = scrollingBackground:new({speed = 0, color = {0, 0, 0}}),
    ui = {},
    music = audio.menu,
    text = text:new({filepath = 'res/text/instructions.txt'}),
    hiddenText = text:new({filepath = 'res/text/secret_instructions.txt'}),
    type = 'instructionsGamestate'
}

gamestate:extend(instructionsGamestate)

local function checkKeyboardInput(self)
    if love.keyboard.isDown('escape') then gamestateList.menuGamestate:new()
    elseif Pressed['f1'] then self.text, self.hiddenText = self.hiddenText, self.text end
end

local function printText(self)
    self.text:print()
end

function instructionsGamestate:update()
    checkKeyboardInput(self)
    printText(self)
end

return instructionsGamestate