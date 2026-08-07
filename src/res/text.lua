local class = require "src.misc.class"
local fonts = require "src.res.fonts"

local text = {
    bigFont = fonts[40],
    font = fonts[16],
    lines = {},
    noCopy = true,
    type = 'text'
}

class:extend(text)

local function decorateText(font, text)
    local textWidth = love.graphics.newText(font, text):getWidth()
    local space = (600 - textWidth) / 2
    local hyphenSize = love.graphics.newText(font, '-'):getWidth()
    local numberOfHyphens = space / hyphenSize
    for i = 1, numberOfHyphens do text = '-' .. text .. '-' end
    return text
end

function text:init()
    local file = io.open(self.filepath)
    self.filepath = nil
    assert(file, "Couldn't open file")
    for line in string.gmatch(file:read('a'), '[^\r\n]+') do
        if line:sub(1, 2) == '%h' then line = '%h' .. decorateText(self.bigFont, line:sub(3)) end
        table.insert(self.lines, line)
    end
    file:close()
end

local function printHeader(self, line, y)
    love.graphics.setFont(self.bigFont)
    love.graphics.printf(line:sub(3), 0, y, 600, 'center')
    return y + 60
end

local function printNormal(self, line, y)
    love.graphics.setFont(self.font)
    love.graphics.printf(line, 20, y, 580)
    return y + 30
end

function text:print()
    local y = 0
    for _, line in pairs(self.lines) do
        if line:sub(1, 2) == '%h' then y = printHeader(self, line, y)
        elseif line:sub(1, 2) == '%s' then y = y + tonumber(line:sub(3))
        else y = printNormal(self, line, y) end
    end
    love.graphics.setFont(self.font)
end

return text