local gamestate = require "src.gamestate.menu"
local bigBrother = require "src.entity.bigBrother"
local scrollingBackground = require "src.misc.scrollingBackground"
local sprites = require "src.res.sprites"
local game = require "src.misc.game"
local gamestateList = require "src.gamestate.list"
local player = require "src.entity.player"
local alignment = require "src.misc.alignment"
local audio = require "src.res.audio"
local entityList = require "src.entity.list"

local infiniteGamestate = {
    music = audio.infinite,
    background = scrollingBackground:new({sprite = sprites.space}),
    entityList = entityList:new(),
    last = love.timer.getTime(),
    speedUpCooldown = 1,
    curSpeedUpCooldown = 1,
    speedUp = 5,
    bigBrotherSpeed = bigBrother.speed,
    minSpawnCooldown = 0.3,
    maxSpawnCooldown = 1,
    spawnCooldown = 1.0,
    secretFlags = {
        showHitboxes = false,
        immortal = false,
        noStorbyCooldown = false,
        noStorbyMissLoss = false,
        noBigBrotherMissLoss = false,
        noBigBrotherCollideLoss = false
    },
    maxScore = 0,
    seconds = 0,
    type = 'infiniteGamestate'
}

gamestate:extend(infiniteGamestate)

function infiniteGamestate:init()
    gamestate.init(self)
    player:new({y = 600, align = alignment.BOTTOM_LEFT})
end

local function updateBackground(self)
    self.background:update()
end

local function trySpawnBigBrother(self)
    if love.timer.getTime() - self.last >= self.spawnCooldown then
        self.last = love.timer.getTime()
        self.spawnCooldown = math.random(self.minSpawnCooldown * 10, self.maxSpawnCooldown * 10) / 10
        local left = math.max(bigBrother.width / 2, game.player.x - 450)
        local right = math.min(game.player.x + 450, 600 - bigBrother.width / 2)
        bigBrother:new({x = math.random(left, right), y = 0, speed = self.bigBrotherSpeed, align = alignment.BOTTOM})
    end
end

local function trySpeedUp(self)
    if self.curSpeedUpCooldown <= 0 then
        self.curSpeedUpCooldown = self.speedUpCooldown
        self.background.speed = self.background.speed + self.speedUp
        game.player.speed = game.player.speed + self.speedUp
        self.bigBrotherSpeed = self.bigBrotherSpeed + self.speedUp
    else self.curSpeedUpCooldown = self.curSpeedUpCooldown - love.timer.getDelta() end
end

local function updateEntities(self)
    self.entityList:update()
end

local function printSecretFlag(flag, text, y)
    if(flag) then
        love.graphics.printf(text, 0, y, 600, 'right')
        y = y + 30
    end
    return y
end

local function updateUI(self)
    love.graphics.print('FPS: ' .. math.floor(1 / love.timer.getDelta() / 10 + 0.5) * 10)
    love.graphics.print('Puntos: ' .. game.player.score, 0, 20)
    love.graphics.print('Máximos puntos: ' .. self.maxScore, 0, 40)
    love.graphics.print('Tiempo: ' .. math.floor(self.seconds), 0, 60)
    if game.player.curShootCooldown > 0 then love.graphics.line(0, 84, 100 * game.player.curShootCooldown / game.player.shootCooldown, 84) end
    local y = 0
    y = printSecretFlag(game.gamestate.secretFlags.showHitboxes, 'Mostrar hitboxes', y)
    y = printSecretFlag(game.gamestate.secretFlags.immortal, 'Inmortal', y)
    y = printSecretFlag(game.gamestate.secretFlags.noStorbyCooldown, 'Cero Cooldown', y)
    y = printSecretFlag(game.gamestate.secretFlags.noStorbyMissLoss, 'Ignorar fresas falladas', y)
    y = printSecretFlag(game.gamestate.secretFlags.noBigBrotherMissLoss, 'Ignorar HM colado', y)
    y = printSecretFlag(game.gamestate.secretFlags.noBigBrotherCollideLoss, 'Ignorar choque con HM', y)
end

local function checkKeyboardInput(self)
    if Pressed['f1'] then self.secretFlags.showHitboxes = not self.secretFlags.showHitboxes end
    if Pressed['f2'] then self.secretFlags.immortal = not self.secretFlags.immortal end
    if Pressed['f3'] then game.player.score = 0 end
    if Pressed['f4'] then game.player.score = game.player.score + 100 end
    if Pressed['f5'] then game.player.score = game.player.score - 100 end
    if Pressed['f6'] then self.secretFlags.noStorbyCooldown = not self.secretFlags.noStorbyCooldown end
    if Pressed['f7'] then self.secretFlags.noStorbyMissLoss = not self.secretFlags.noStorbyMissLoss end
    if Pressed['f8'] then self.secretFlags.noBigBrotherMissLoss = not self.secretFlags.noBigBrotherMissLoss end
    if Pressed['f9'] then self.secretFlags.noBigBrotherCollideLoss = not self.secretFlags.noBigBrotherCollideLoss end
end

local function updateMaxScore(self)
    self.maxScore = math.max(self.maxScore, game.player.score)
end

local function updateTime(self)
    self.seconds = self.seconds + love.timer.getDelta()
end

local function checkPlayerDeath()
    if game.player.dead then gamestateList.gameOverGamestate:new() end
end

function infiniteGamestate:update()
    updateBackground(self)
    trySpawnBigBrother(self)
    trySpeedUp(self)
    updateEntities(self)
    updateUI(self)
    checkKeyboardInput(self)
    updateMaxScore(self)
    updateTime(self)
    checkPlayerDeath()
end

return infiniteGamestate