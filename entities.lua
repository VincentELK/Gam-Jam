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

    local sprite_sheet_with, sprite_sheet_height =
        entities.sprite_sheet:getDimensions()

    entities.quads = {}

    local w, h = 64, 64

    for ligne = 0, 3 do
        entities.quads[ligne] = {}

        for col = 0, 4 do
            local x = col * w
            local y = ligne * h

            entities.quads[ligne][col] = love.graphics.newQuad(
                x, y,
                w, h,
                sprite_sheet_with,
                sprite_sheet_height
            )
        end
    end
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
    local sheet_width, sheet_height = entities.sprite_sheet:getDimensions()
    for i = #entitiesList, 1, -1 do
        local draw_entity = entitiesList[i]

        if draw_entity.type == "drop" then
            love.graphics.circle(draw_entity.shape, draw_entity.x, draw_entity.y, draw_entity.radius)
        end
        if draw_entity.type == "obstacle" then
            love.graphics.circle(draw_entity.shape, draw_entity.x, draw_entity.y, draw_entity.radius)
        end

        for ligne = 0, 3 do
            for col = 0, 4 do
                local w, h = 64, 64
                love.graphics.draw(
                    entities.sprite_sheet,
                    entities.quads[ligne][col],
                    col * w,
                    ligne * h
                )
            end
        end
    end
    -- print --
    love.graphics.print("sheet width: " .. sheet_width, 10, 20)
    love.graphics.print("sheet eight: " .. sheet_height, 10, 40)
end

return entities
