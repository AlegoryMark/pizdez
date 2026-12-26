-- ModuleScript: Config
-- Path: ReplicatedStorage/RaceGame/ConfettiBurst/Config

-- Decompiled with Potassium's decompiler.

return {
    ParticleTemplate = "confetti",
    ParticleMultiplier = 1,
    Trails = {
        Templates = "Auto",
        Count = 10,
        SpeedMin = 26,
        SpeedMax = 42,
        UpBias = 1.1,
        Gravity = 75,
        Drag = 0.35,
        Curl = 0.8,
        MaxLife = 3
    },
    Pieces = {
        Count = 14,
        SpeedMin = 18,
        SpeedMax = 30,
        UpBias = 0.9,
        Gravity = 60,
        AirDrag = 1.8,
        FallMin = 5,
        FallMax = 9,
        SwayMin = 2,
        SwayMax = 4,
        Spin = 10,
        SizeMin = Vector3.new(0.4, 0.04, 0.25),
        SizeMax = Vector3.new(0.65, 0.04, 0.4),
        StayTime = 8,
        ShrinkTime = 0.6,
        MaxOnGround = 150
    },
    Colors = {
        Color3.fromRGB(255, 70, 70),
        Color3.fromRGB(255, 211, 79),
        Color3.fromRGB(87, 255, 84),
        Color3.fromRGB(89, 202, 255),
        Color3.fromRGB(255, 108, 240)
    }
};