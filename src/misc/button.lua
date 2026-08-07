local class = require "src.misc.class"
local collisions = require "src.misc.collisions"

local button = {
    x = 100,
    y = 250,
    width = 400,
    height = 100,
    color = {1, 1, 1},
    hoverColor = {0.75, 0.75, 0.75},
    text = 'TEXT HERE',
    textColor = {0, 0, 0},
    textHoverColor = {0, 0, 0},
    onClick = function(self) error('Expected implementation of button:onClick on button with text ' .. self.text) end,
    type = 'button'
}

class:extend(button)

local function checkMouse(self)
    local x, y = love.mouse.getPosition()
    if collisions.collideRectPoint(self, {x = x, y = y}) then
        if love.mouse.isDown(1) then self:onClick()
        else self.hover = true end
    else self.hover = false end
end

local function draw(self)
    love.graphics.setColor(table.unpack(self.hover and self.hoverColor or self.color))
    love.graphics.rectangle('fill', self.x, self.y, self.width, self.height)
    love.graphics.setColor(table.unpack(self.hover and self.textHoverColor or self.textColor))
    love.graphics.printf(self.text, self.x, self.y + self.height / 2 - love.graphics.getFont():getHeight() / 2, self.width, 'center')
    love.graphics.setColor(1, 1, 1)
end

function button:update()
    checkMouse(self)
    draw(self)
end

return button