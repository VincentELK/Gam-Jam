local entities = {}
local entitiesList = {}

function entities.load()
    entities.type = { "drop", "obstacle" }
    entities.radius = 25
    entities.speed = 200
    entities.move = true
    entities.can_collide = false
    entities.timer = 0
    entities.freq = 2
    entities.sprite_sheet = love.graphics.newImage("assets/sprite_sheet2.png")
    entities.green_quads = {}
    entities.red_quads = {}
    local sprite_sheet_width, sprite_sheet_height =
        entities.sprite_sheet:getDimensions()
    ----- sprite sheet complete ----


    local w, h = 64, 64

    for ligne = 0, 3 do
        entities.green_quads[ligne] = {}
        entities.red_quads[ligne] = {}
        for col = 0, 4 do
            local x = col * w
            local y = ligne * h

            if ligne <= 1 then
                entities.green_quads[ligne][col] = love.graphics.newQuad(
                    x, y,
                    w, h + 5,
                    sprite_sheet_width,
                    sprite_sheet_height
                )
            else
                entities.red_quads[ligne][col] = love.graphics.newQuad(x, y, w, h, sprite_sheet_width,
                    sprite_sheet_height)
            end
        end
    end
end

function entities.createEntities()
    local type = love.math.random(#entities.type)
    local newEntity = {
        type = entities.type[type],
        canCollide = entities.can_collide,
        width = 64,
        height = 64,
        x = love.math.random(0 + entities.radius, SCREEN_WIDTH - entities.radius),
        y = 0,
        shape = "line",
        radius = entities.radius,


    }
    if newEntity.type == "drop" then
        local ligne = love.math.random(0, 1)
        local col = love.math.random(0, 4)

        newEntity.quad = entities.green_quads[ligne][col]
    end
    if newEntity.type == "obstacle" then
        local ligne = love.math.random(2, 3)
        local col = love.math.random(0, 4)
        newEntity.quad = entities.red_quads[ligne][col]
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
        local drawEntity = entitiesList[i]

        love.graphics.draw(entities.sprite_sheet, drawEntity.quad, drawEntity.x, drawEntity.y, 0, 1, 1,
            drawEntity.width / 2,
            drawEntity.height / 2
        )

        if drawEntity.type == "drop" then
            love.graphics.circle("line", drawEntity.x, drawEntity.y, drawEntity.radius)
        else
            love.graphics.circle("fill", drawEntity.x, drawEntity.y, drawEntity.radius)
        end
    end

    -- print --
    love.graphics.print("sheet width: " .. sheet_width, 10, 20)
    love.graphics.print("sheet eight: " .. sheet_height, 10, 40)
end

return entities
