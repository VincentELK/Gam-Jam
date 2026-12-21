local player = {}

function player.load()
    player.width = PLAYER_WIDTH
    player.height = PLAYER_HEIGHT
    player.hit_box_radius = 20
    player.speed = PLAYER_SPEED
    player.x = SCREEN_WIDTH / 2 - PLAYER_WIDTH / 2
    player.y = SCREEN_HEIGHT - PLAYER_HEIGHT
    player.ox = PLAYER_WIDTH / 2
    player.oy = PLAYER_HEIGHT / 2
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

    if player.y + player.hit_box_radius >= SCREEN_HEIGHT then
        player.y = SCREEN_HEIGHT - player.hit_box_radius
    end
end

function player.draw()
    love.graphics.circle("line", player.x, player.y, player.hit_box_radius)
end

return player
