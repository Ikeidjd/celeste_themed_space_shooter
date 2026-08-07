local storby = require "src.entity.storby"
local sprites = require "src.res.sprites"
local entity = require "src.entity.entity"
local game = require "src.misc.game"
local audio = require "src.res.audio"

local player = {
    width = 100,
    speed = 400,
    sprite = sprites.celeste,
    col = {
        x = 40,
        y = 40,
        width = 30,
        height = 50
    },
    shootCooldown = 0.1,
    curShootCooldown = 0,
    score = 0,
    immortal = false,
    noCooldown = false,
    type = 'player'
}

entity:extend(player)

function player:init()
    entity.init(self)
    game.player = self
end

function player:onCollide(other)
    if other.type == 'bigBrother' and not game.gamestate.secretFlags.noBigBrotherCollideLoss then
        self.score = self.score - 10
        audio.playSoundEffect(audio.bigBrotherPlayerCollide)
    end
end

function player:move()
    if love.keyboard.isDown('a') then self.x = self.x - self.speed * love.timer.getDelta() end
    if love.keyboard.isDown('d') then self.x = self.x + self.speed * love.timer.getDelta() end
    if self.x < 0 then self.x = 0
    elseif self.x > 600 - self.width then self.x = 600 - self.width end
end

function player:shoot()
    if love.keyboard.isDown('space') and (self.curShootCooldown == 0 or game.gamestate.secretFlags.noStorbyCooldown) then
        storby:new({x = self.x + self.width / 2 - storby.width / 2, y = self.y})
        audio.playSoundEffect(audio.shoot)
        self.curShootCooldown = self.shootCooldown
    else self.curShootCooldown = math.max(0, self.curShootCooldown - love.timer.getDelta()) end
end

function player:update()
    self:move()
    self:shoot()
    if self.score < 0 then self:die() end
end

function player:die()
    if not game.gamestate.secretFlags.immortal then entity.die(self) end
end

return player