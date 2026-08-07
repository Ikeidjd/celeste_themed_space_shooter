--Indexed by font size; creates new font with specified size if it doesn't exist
local fonts = {}

function fonts:__index(k)
    assert(type(k) == 'number', 'Font size must be a number, so ' .. k .. ' is not a valid font size')
    self[k] = love.graphics.newFont(k)
    return self[k]
end

setmetatable(fonts, fonts)

return fonts