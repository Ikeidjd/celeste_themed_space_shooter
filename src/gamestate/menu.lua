local gamestate = require "src.gamestate.gamestate"
local button = require "src.misc.button"
local gamestateList = require "src.gamestate.list"
local audio = require "src.res.audio"
local sprites = require "src.res.sprites"

local menuGamestate = {
    music = audio.menu,
    buttons = {
        button:new({
            y = 240,
            text = 'JUGAR',
            onClick = function() gamestateList.infiniteGamestate:new() end
        }),
        button:new({
            y = 350,
            text = 'INSTRUCCIONES',
            onClick = function() gamestateList.instructionsGamestate:new() end
        }),
        button:new({
            y = 460,
            text = 'SALIR',
            onClick = function() love.event.quit() end
        })
    },
    titleX = 125,
    titleY = 25,
    titleWidth = 350,
    titleHeight = 350 * sprites.title:getPixelHeight() / sprites.title:getPixelWidth(),
    type = 'menuGamestate'
}

gamestate:extend(menuGamestate)

local function drawTitle(self)
    love.graphics.draw(sprites.title, self.titleX, self.titleY, 0, self.titleWidth / sprites.title:getPixelWidth(), self.titleHeight / sprites.title:getPixelHeight())
end

local function buttons(self)
    for _, b in ipairs(self.buttons) do b:update() end
end

function menuGamestate:update()
    drawTitle(self)
    buttons(self)
end

return menuGamestate