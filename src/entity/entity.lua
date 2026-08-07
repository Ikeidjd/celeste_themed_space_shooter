local sprites = require "src.res.sprites"
local alignment = require "src.misc.alignment"
local class = require "src.misc.class"
local game = require "src.misc.game"

local entity = {
    x = 0,
    y = 0,
    width = 0,
    height = 0,
    col = {
        x = 0,
        y = 0,
        width = 0,
        height = 0
    },
    speed = 0,
    dead = false,
    sprite = sprites.default,
    type = 'entity'
}

class:extend(entity)

--Declaring the static constructor after inheriting from class means it won't be called on gamestate; only on its subclasses
function entity:static()
    self.col.x = self.col.x or entity.col.x
    self.col.y = self.col.y or entity.col.y
    self.col.width = self.col.width or entity.col.width
    self.col.height = self.col.height or entity.col.height
end

function entity:init()
    game.gamestate.entityList:add(self)

    if self.width == 0 then self.width = self.height * self.sprite:getPixelWidth() / self.sprite:getPixelHeight()
    elseif self.height == 0 then self.height = self.width * self.sprite:getPixelHeight() / self.sprite:getPixelWidth() end

    self:moveTo(self.x, self.y, self.align)
    self.align = nil

    if self.col.width == 0 then self.col.width = self.width end
    if self.col.height == 0 then self.col.height = self.height end

    return self
end

function entity:update()
    error('Expected override of entity:update in class ' .. self.type)
end

function entity:draw()
    love.graphics.draw(self.sprite, self.x, self.y, 0, self.width / self.sprite:getPixelWidth(), self.height / self.sprite:getPixelHeight())
    if game.gamestate.secretFlags.showHitboxes then
        local col = self:getCollider()
        love.graphics.rectangle('line', col.x, col.y, col.width, col.height)
    end
end

function entity:getCollider()
    return {
        x = self.x + self.col.x,
        y = self.y + self.col.y,
        width = self.col.width,
        height = self.col.height
    }
end

function entity:onCollide(other)
    love.graphics.print(self.type .. ', ' .. other.type, self.x, self.y - 20)
end

function entity:moveTo(x, y, align)
    self.x, self.y = x, y
    alignment.align(self, align)
end

function entity:die()
    self.dead = true
end

return entity