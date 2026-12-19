local entities = {}
local entitiesList = {}

function entities.load()
    entities.type = { "drop", "obstacle" }
    entities.radius = 10
    entities.speed = 200
    
    entities.can_collide = false
    entities.timer = 0
    entities.freq = 2
end

function entities.createEntities()
    local type = love.math.random(#entities.type)
    local newEntity = {
        type = entities.type[type],
        speed = entities.speed,
        canCollide = entities.can_collide,
        x = love.math.random(0 + entities.radius, SCREEN_WIDTH - entities.radius),
        y = 0 - entities.radius,
    }
    if newEntity.type == "obstacle" then
        newEntity.can_collide = true
        newEntity.shape = "fill"
        newEntity.damage = 100
    end
    table.insert(entitiesList, newEntity)
end

function entities.update(dt)
    entities.createEntities()
end

function entities.draw()

end

return entities
