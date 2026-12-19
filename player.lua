require "const"

local player = {
    width = PLAYER_WIDTH,
    height = PLAYER_HEIGHT,
    speed = PLAYER_SPEED,
    x = SCREEN_WIDTH / 2 - PLAYER_WIDTH / 2,
    y = SCREEN_HEIGHT - PLAYER_HEIGHT,

}

function player.load()

end

function player.update(dt)
    if love.keyboard.isDown("up") then
        player.y = player.y - player.speed * dt
    elseif love.keyboard.isDown("down") then
        player.y = player.y + player.speed * dt
    end
    if love.keyboard.isDown("right") then
        player.x = player.x + player.speed * dt
    elseif love.keyboard.isDown("left") then
        player.x = player.x - player.speed * dt
    end
end

function player.draw()
    love.graphics.circle("line", player.x, player.y, player.width, player.height)
end

return player
