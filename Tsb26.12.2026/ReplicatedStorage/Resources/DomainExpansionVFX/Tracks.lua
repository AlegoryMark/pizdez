-- ModuleScript: Tracks
-- Path: ReplicatedStorage/Resources/DomainExpansionVFX/Tracks

-- Decompiled with Potassium's decompiler.

return {
    length = 900,
    tracks = {
        {
            prop = "Enabled",
            path = { "white part", "ParticleEmitter" },
            keys = { { 0, false, "Constant", "In" }, { 65, true, "Constant", "In" }, { 155, false, "Constant", "In" } }
        },
        {
            prop = "Enabled",
            path = { "white part", "white part ground", "ParticleEmitter" },
            keys = { { 0, false, "Constant", "In" }, { 65, true, "Constant", "In" }, { 155, false, "Constant", "In" } }
        },
        {
            prop = "Enabled",
            path = { "white part", "Attachment", "ParticleEmitter" },
            keys = { { 0, false, "Constant", "In" }, { 65, true, "Constant", "In" }, { 155, false, "Constant", "In" } }
        },
        {
            prop = "Enabled",
            path = { "white part", "white part ground", "Attachment", "ParticleEmitter" },
            keys = { { 0, false, "Constant", "In" }, { 65, true, "Constant", "In" }, { 155, false, "Constant", "In" } }
        },
        {
            prop = "Width0",
            path = { "white part", "white beams after ground circle", "Beam1" },
            keys = { { 0, 0 }, { 105, 0, "Sine", "In" }, { 150, 90 }, { 155, 0, "Sine", "In" } }
        },
        {
            prop = "Width1",
            path = { "white part", "white beams after ground circle", "Beam1" },
            keys = { { 0, 0 }, { 105, 0, "Sine", "In" }, { 150, 90 }, { 155, 0, "Sine", "In" } }
        },
        {
            prop = "Width0",
            path = { "white part", "white beams after ground circle", "Beam" },
            keys = { { 0, 0 }, { 105, 0, "Sine", "In" }, { 150, 90 }, { 155, 0, "Sine", "In" } }
        },
        {
            prop = "Width1",
            path = { "white part", "white beams after ground circle", "Beam" },
            keys = { { 0, 0 }, { 105, 0, "Sine", "In" }, { 150, 90 }, { 155, 0, "Sine", "In" } }
        },
        {
            prop = "FillTransparency",
            path = { "@caster", "Highlight" },
            keys = { { 0, 1 }, { 5, 0 }, { 25, 1 } }
        },
        {
            prop = "Enabled",
            path = { "white part", "white part ground", "circle up", "ParticleEmitter" },
            keys = { { 0, false, "Constant", "In" }, { 100, true, "Constant", "In" }, { 155, false, "Constant", "In" } }
        },
        {
            prop = "Brightness",
            path = { "@lighting", "ColorCorrection" },
            keys = { { 0, 0 }, { 140, 0 }, { 155, -2 }, { 160, -1, "Sine", "Out" }, { 190, 0 }, { 260, 0, "Sine", "In" }, { 270, 1 }, { 271, 0 }, { 609, 0 }, { 670, 2 } }
        },
        {
            prop = "CFrame",
            path = { "white part" },
            keys = {
                { 0, CFrame.new(0.7224, -0.186, 0.1761, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 160, CFrame.new(0.7224, -0.186, 0.1761, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 161, CFrame.new(0.7223, -100.1857, 450.1758, 1, 0, 0, 0, 1, 0, 0, 0, 1) }
            }
        },
        {
            prop = "CFrame",
            path = { "white part", "white part ground" },
            keys = {
                { 0, CFrame.new(0.7224, -2.9998, 0.1765, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 160, CFrame.new(0.7224, -2.9998, 0.1765, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 161, CFrame.new(0.7224, -102.9995, 450.1761, 1, 0, 0, 0, 1, 0, 0, 0, 1) }
            }
        },
        {
            prop = "Haze",
            path = { "@lighting", "Atmosphere" },
            keys = { { 0, 0 } }
        },
        {
            prop = "Glare",
            path = { "@lighting", "Atmosphere" },
            keys = { { 0, 0 } }
        },
        {
            prop = "Emit",
            path = { "second part", "eyes emit", "eyesemit1" },
            keys = { { 210, 1, "Constant", "In" } }
        },
        {
            prop = "Emit",
            path = { "second part", "eyes emit a", "eyesemit1" },
            keys = { { 210, 1, "Constant", "In" } }
        },
        {
            prop = "Emit",
            path = { "second part", "eyes emit a", "eyesemit1a" },
            keys = { { 210, 1, "Constant", "In" } }
        },
        {
            prop = "Emit",
            path = { "second part", "eyes emit", "eyesemit1a" },
            keys = { { 210, 1, "Constant", "In" } }
        },
        {
            prop = "Emit",
            path = { "second part", "eyes emit", "eyesemit1b" },
            keys = { { 211, 1, "Constant", "In" } }
        },
        {
            prop = "Emit",
            path = { "second part", "eyes emit a", "eyesemit1b" },
            keys = { { 211, 1, "Constant", "In" } }
        },
        {
            prop = "Size",
            path = { "@lighting", "Blur" },
            keys = { { 0, 0 }, { 5, 20 }, { 25, 0 }, { 36, 0 }, { 120, 0 }, { 144, 20 }, { 152, 0 }, { 211, 0 }, { 216, 20 }, { 233, 0 }, { 300, 0 }, { 320, 10 }, { 340, 0 }, { 359, 0 }, { 379, 20 }, { 380, 10 }, { 427, 10 }, { 428, 20 }, { 462, 10 }, { 482, 20 }, { 483, 5 }, { 548, 5 }, { 549, 20 }, { 570, 0 }, { 585, 15 }, { 600, 0 }, { 640, 30 } }
        },
        {
            prop = "CFrame",
            path = { "travel parteffects" },
            keys = {
                { 0, CFrame.new(0.6843, -93.2551, 0.1761, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 193, CFrame.new(0.6843, -93.2551, 0.1761, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 194, CFrame.new(0.6843, -0.186, 0.1761, 1, 0, 0, 0, 1, 0, 0, 0, 1) }
            }
        },
        {
            prop = "CFrame",
            path = { "asd", "lines" },
            keys = {
                { 0, CFrame.new(-2.3347, -185.4691, -75.2269, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 265, CFrame.new(-2.3347, -185.4691, -75.2269, 1, 0, 0, 0, 1, 0, 0, 0, 1) },
                { 270, CFrame.new(-2.3347, -2.5, -75.2269, 1, 0, 0, 0, 1, 0, 0, 0, 1) }
            }
        },
        {
            prop = "Transparency",
            path = { "asd" },
            keys = { { 0, 1 }, { 265, 1 }, { 267, 0 } }
        },
        {
            prop = "ImageColor3",
            path = { "@vignette" },
            keys = {
                { 0, Color3.new(0, 0, 0) },
                { 267, Color3.new(0, 0, 0) },
                { 271, Color3.new(1, 0.4039, 0.7128) },
                { 379, Color3.new(1, 0.4039, 0.7128) },
                { 380, Color3.new(0.5294, 1, 0.8152) },
                { 427, Color3.new(0.5294, 1, 0.8152) },
                { 428, Color3.new(1, 0.4039, 0.7128) },
                { 482, Color3.new(1, 0.4039, 0.7128) },
                { 483, Color3.new(0.5451, 0.6921, 1) },
                { 548, Color3.new(0.5451, 0.6921, 1) },
                { 549, Color3.new(1, 0.4039, 0.7128) },
                { 609, Color3.new(1, 0.4039, 0.7128) },
                { 670, Color3.new(1, 1, 1) }
            }
        },
        {
            prop = "ImageTransparency",
            path = { "@vignette" },
            keys = { { 20, 1, "Sine", "Out" }, { 50, 0 }, { 158, 0 }, { 159, 1 }, { 270, 1 }, { 271, 0.5 } }
        }
    }
};