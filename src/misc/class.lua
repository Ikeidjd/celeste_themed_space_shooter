local class = {
    type = 'class'
}

class.__index = class

function class:extend(subclass)
    assert(subclass, 'No table provided to extend ' .. self.type)
    assert(subclass.type, "Subclass of " .. self.type .. " doesn't have a defined type")
    assert(subclass.type ~= self.type, "Subclass of " .. self.type .. " can't have type " .. self.type)

    setmetatable(subclass, self)
    if subclass.static then subclass:static() end
    subclass.__index = subclass
    return subclass
end

function class:new(o)
    o = o or {}
    for k, v in pairs(self) do
        if type(v) == 'table' and not v.noCopy and not o[k] then o[k] = self.copy(v) end
    end
    setmetatable(o, self)
    if o.init then o:init() end
    return o
end

function class:copy()
    local o = {}
    for k, v in pairs(self) do o[k] = v end
    return setmetatable(o, getmetatable(self))
end

return class