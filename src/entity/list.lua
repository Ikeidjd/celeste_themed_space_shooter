local class = require "src.misc.class"
local collisions = require "src.misc.collisions"

local entityList = {
    type = 'entityList'
}

class:extend(entityList)

function entityList:add(entity)
    self[#self + 1] = entity
end

function entityList:remove(i)
    self[i] = self[#self]
    self[#self] = nil
end

local function deleteDead(self)
    local i = 1
    while i <= #self do
        while self[i] and self[i].dead do self:remove(i) end
        i = i + 1
    end
end

local function checkCollisions(self)
    for i, a in ipairs(self) do
        if not a.dead then
            for j = i + 1, #self do
                local b = self[j]
                if not b.dead and collisions.collideRect(a:getCollider(), b:getCollider()) then
                    a:onCollide(b)
                    b:onCollide(a)
                end
            end
        end
    end
end

function entityList:update()
    for _, entity in ipairs(self) do
        entity:update()
        entity:draw()
    end
    deleteDead(self)
    checkCollisions(self)
end

function entityList:clear()
    for i, _ in ipairs(self) do self[i] = nil end
end

return entityList