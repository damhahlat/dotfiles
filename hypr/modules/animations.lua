-- Fast, understated motion with no spring or bounce.
hl.curve("quick", {
    type = "bezier",
    points = { { 0.2, 0.0 }, { 0.0, 1.0 } },
})

hl.animation({ leaf = "global", enabled = true, speed = 2, bezier = "quick" })
hl.animation({ leaf = "border", enabled = true, speed = 2, bezier = "quick" })
hl.animation({ leaf = "windows", enabled = true, speed = 2, bezier = "quick" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 2, bezier = "quick", style = "popin 97%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2, bezier = "quick", style = "popin 97%" })
hl.animation({ leaf = "fade", enabled = true, speed = 2, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "quick" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 2, bezier = "quick", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 2, bezier = "quick", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2, bezier = "quick", style = "slidefade 4%" })
