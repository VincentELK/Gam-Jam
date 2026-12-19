require "const"
local player = require("player")
local entities = require("entities")

function love.load()
    player.load()
    entities.load()
end

function love.update(dt)
    player.update(dt)
    entities.update(dt)
end

function love.draw()
    player.draw()
    entities.draw()
end
