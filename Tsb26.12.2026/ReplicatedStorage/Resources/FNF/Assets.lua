-- ModuleScript: Assets
-- Path: ReplicatedStorage/Resources/FNF/Assets

-- Decompiled with Potassium's decompiler.

return {
    Atlas = "rbxassetid://117371758106632",
    AtlasScale = 0.68,
    Sprites = {
        go = { 1, 1, 307, 237 },
        ready = { 310, 1, 417, 201 },
        set = { 1, 240, 387, 178 },
        confirmBLeft = { 390, 240, 158, 161 },
        confirmRight = { 550, 240, 159, 161 },
        staticRight = { 711, 240, 159, 161 },
        confirmLeft = { 1, 420, 158, 161 },
        staticLeft = { 161, 420, 158, 161 },
        confirmBRight = { 321, 420, 159, 161 },
        staticUp = { 482, 420, 162, 160 },
        confirmUp = { 646, 420, 162, 160 },
        confirmBUp = { 810, 420, 162, 160 },
        staticDown = { 1, 583, 160, 157 },
        confirmBDown = { 163, 583, 160, 157 },
        confirmDown = { 325, 583, 160, 157 },
        noteLeft = { 487, 583, 105, 107 },
        noteRight = { 594, 583, 105, 107 },
        noteDown = { 701, 583, 107, 105 },
        noteUp = { 810, 583, 107, 105 },
        iconBf = { 919, 583, 103, 103 },
        iconBfLose = { 1, 742, 103, 103 },
        iconPico = { 106, 742, 103, 103 },
        iconPicoLose = { 211, 742, 103, 103 },
        pressUp = { 316, 742, 105, 103 },
        pressRight = { 423, 742, 101, 103 },
        pressLeft = { 526, 742, 100, 101 },
        pressDown = { 628, 742, 102, 100 },
        sick = { 1, 847, 242, 92 },
        combo = { 245, 847, 206, 83 },
        bad = { 453, 847, 157, 79 },
        good = { 612, 847, 191, 76 },
        num5 = { 805, 847, 62, 75 },
        num6 = { 869, 847, 60, 74 },
        num3 = { 931, 847, 57, 74 },
        num4 = { 1, 941, 54, 72 },
        num2 = { 57, 941, 58, 71 },
        num9 = { 117, 941, 51, 69 },
        num0 = { 170, 941, 52, 66 },
        num1 = { 224, 941, 54, 66 },
        num8 = { 280, 941, 50, 64 },
        num7 = { 332, 941, 51, 62 },
        endLeft = { 385, 941, 33, 60 },
        holdDown = { 420, 941, 33, 60 },
        holdUp = { 455, 941, 33, 60 },
        holdLeft = { 490, 941, 33, 60 },
        holdRight = { 525, 941, 33, 60 },
        endRight = { 560, 941, 33, 60 },
        endDown = { 595, 941, 33, 60 },
        endUp = { 630, 941, 33, 60 }
    },
    Miss = { "rbxassetid://78403222916206", "rbxassetid://79003478775292", "rbxassetid://101101703194882" },
    Countdown = { "rbxassetid://73942318019992", "rbxassetid://93938496668580", "rbxassetid://111638116047599", "rbxassetid://107273079592270" },
    Result = {
        Delay = 2.5,
        Release = 2
    },
    Intro = {
        HoldOut = "rbxassetid://89086711725068",
        JoinSound = "rbxassetid://97465973373587",
        StepBack = "rbxassetid://113551423441299",
        Grab = "rbxassetid://125536803736044",
        Handoff = 0.9,
        Length = 3.1833,
        Reach = 4.9,
        Approach = 0.2,
        BfSteps = { { 2.4, 0.133 }, { 2.5, 0.359 }, { 2.6, 0.599 }, { 2.7, 0.866 }, { 2.8, 1.088 }, { 2.9, 1.386 }, { 3, 1.626 }, { 3.1, 1.903 }, { 3.1833, 2.13 } },
        PicoSteps = { { 1.9, 0.076 }, { 2, 0.305 }, { 2.1, 0.46 }, { 2.2, 0.717 }, { 2.3, 0.928 }, { 2.4, 1.021 }, { 3, 1.158 }, { 3.1833, 1.339 } }
    },
    Crowd = {
        Gf = {
            Anim = "rbxassetid://88367884740694",
            Beats = 2,
            Speaker = "FNF Speaker Big",
            Seat = "Big",
            Range = 25,
            Prompt = "JOIN CROWD",
            Offset = CFrame.new(0, -1.3897, -1.231),
            Exit = CFrame.new(0, -1.3897, -2.6)
        }
    },
    Characters = {
        bf = {
            Idle = "rbxassetid://101549866944441",
            Icon = "iconBf",
            IconLose = "iconBfLose",
            Win = "rbxassetid://110438201586401",
            Lose = "rbxassetid://117848132476824",
            WinSound = "rbxassetid://129023504045590",
            Sing = { "rbxassetid://106085665576241", "rbxassetid://72004582892698", "rbxassetid://71359529113609", "rbxassetid://75768827388476" },
            Color = Color3.fromRGB(49, 176, 209)
        },
        pico = {
            Idle = "rbxassetid://85500256398342",
            Icon = "iconPico",
            IconLose = "iconPicoLose",
            Lose = "rbxassetid://102962118334191",
            Win = "rbxassetid://80078812535713",
            WinSound = "rbxassetid://134062860146865",
            Sing = { "rbxassetid://112630747960782", "rbxassetid://137399432996070", "rbxassetid://99590902137063", "rbxassetid://124240840536959" },
            Color = Color3.fromRGB(183, 216, 85)
        }
    }
};