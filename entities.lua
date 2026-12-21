local entities = {}
local entitiesList = {}

function entities.load()
    entities.type = { "drop", "obstacle" }
    entities.radius = 15
    entities.speed = 200
    entities.move = true
    entities.can_collide = false
    entities.timer = 0
    entities.freq = 3
    entities.sprite_sheet = love.graphics.newImage("assets/sprite_sheet.png")
end

function entities.createEntities()
    local type = love.math.random(#entities.type)
    local newEntity = {
        type = entities.type[type],
        canCollide = entities.can_collide,
        x = love.math.random(0 + entities.radius, SCREEN_WIDTH - entities.radius),
        y = 0 - entities.radius,
        shape = "line",
        radius = entities.radius,

    }
    if newEntity.type == "obstacle" then
        newEntity.can_collide = true
        newEntity.shape = "fill"
        newEntity.damage = 100
    end

    table.insert(entitiesList, newEntity)
end

function entities.update(dt)
    entities.timer = entities.timer + dt

    if entities.timer >= entities.freq then
        entities.createEntities()
        entities.timer = 0
    end

    for i = #entitiesList, 1, -1 do
        local newEntity = entitiesList[i]
        newEntity.y = newEntity.y + entities.speed * dt

        if newEntity.y - entities.radius > SCREEN_HEIGHT then
            table.remove(entitiesList, i)
        end
    end
end

function entities.draw()
    for i = #entitiesList, 1, -1 do
        local draw_entity = entitiesList[i]

        if draw_entity.type == "drop" then
            love.graphics.circle(draw_entity.shape, draw_entity.x, draw_entity.y, draw_entity.radius)
        end
        if draw_entity.type == "obstacle" then
            love.graphics.circle(draw_entity.shape, draw_entity.x, draw_entity.y, draw_entity.radius)
        end
    end
end

return entities
