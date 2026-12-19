function love.conf(t)
    t.identity = "mon_jeu"        -- Nom du dossier de sauvegarde
    t.version = "11.5"           -- Version visée de LÖVE

    t.window.title = "Forward"   -- Titre de la fenêtre
    t.window.width = 1280        -- Largeur par défaut
    t.window.height = 720        -- Hauteur par défaut
    t.window.resizable = true    -- Fenêtre redimensionnable

    t.modules.joystick = false   -- Désactive un module inutile pour gagner un peu de temps au démarrage
    t.modules.physics = false
end