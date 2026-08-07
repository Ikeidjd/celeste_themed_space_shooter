local entity = require "src.entity.entity"
local sprites = require "src.res.sprites"
local game = require "src.misc.game"

local bigBrother = {
    width = 75,
    height = 75,
    speed = 300,
    sprite = sprites.bigBrother,
    type = 'bigBrother'
}

entity:extend(bigBrother)

function bigBrother:update()
    self.y = self.y + self.speed * love.timer.getDelta()
    if self.y > 600 then
        if not game.gamestate.secretFlags.noBigBrotherMissLoss then game.player.score = game.player.score - 1 end
        self:die()
    end
end

function bigBrother:onCollide(other)
    if other.type == 'player' and not game.gamestate.secretFlags.noBigBrotherCollideLoss or other.type == 'storby' then self:die() end
end

return bigBrother