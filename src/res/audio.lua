local function makeMusic(name, volume)
    local out = love.audio.newSource('res/audio/music/' .. name .. '.ogg', 'stream')
    out:setLooping(true)
    out:setVolume(volume or 1)
    return out
end

local function makeSoundEffect(name, volume)
    local out = love.audio.newSource('res/audio/sfx/' .. name .. '.ogg', 'stream')
    out:setVolume(volume or 1)
    return out
end

local audio = {
    infinite = makeMusic('infinite', 0.6),
    menu = makeMusic('menu'),
    shoot = makeSoundEffect('shoot'),
    bigBrotherPlayerCollide = makeSoundEffect('bigBrotherPlayerCollide'),
    bigBrotherstorbyCollide = makeSoundEffect('bigBrotherstorbyCollide')
}

local curMusic = nil

function audio.playMusic(music)
    if curMusic and curMusic ~= music then love.audio.stop(curMusic) end
    love.audio.play(music)
    curMusic = music
end

function audio.playSoundEffect(soundEffect)
    love.audio.stop(soundEffect)
    love.audio.play(soundEffect)
end

return audio