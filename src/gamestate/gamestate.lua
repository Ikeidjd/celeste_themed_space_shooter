local class = require "src.misc.class"
local game = require "src.misc.game"
local gamestateList = require "src.gamestate.list"
local audio = require "src.res.audio"

local gamestate = {
    type = 'gamestate'
}

class:extend(gamestate)

--Declaring the static constructor after inheriting from class means it won't be called on gamestate; only on its subclasses
function gamestate:static()
    gamestateList[self.type] = self
end

function gamestate:init()
    if self.music then audio.playMusic(self.music) end
    game.gamestate = self
end

return gamestate