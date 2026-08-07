local sprites = require "src.res.sprites"
local entity = require "src.entity.entity"
local game = require "src.misc.game"
local audio = require "src.res.audio"

local storby = {
    width = 40,
    height = 40,
    speed = 400,
    sprite = sprites.storby,
    col = {
        x = 3,
        width = 30
    },
    type = 'storby'
};

entity:extend(storby)

function storby:update()
    self.y = self.y - self.speed * love.timer.getDelta()
    if self.y + self.height < 0 then
        if not game.gamestate.secretFlags.noStorbyMissLoss then game.player.score = game.player.score - 1 end
        self:die()
    end
end

function storby:onCollide(other)
    if other.type == 'bigBrother' then
        audio.playSoundEffect(audio.bigBrotherstorbyCollide)
        game.player.score = game.player.score + 1
        self:die()
    end
end

return storby