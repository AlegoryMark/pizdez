-- ModuleScript: KJ Wall
-- Path: ReplicatedStorage/Info/Walls/KJ Wall

-- Decompiled with Potassium's decompiler.

return {
    userAnimation = 18447913645,
    victimAnimation = 18447915110,
    sounds = {
        char = { {
                SoundId = "rbxassetid://18443048724",
                Volume = 10
            } },
        hit = { {
                SoundId = "rbxassetid://18443049348",
                Volume = 10
            } }
    },
    markers = {
        hit1 = {
            materialDependent = 2,
            normal = true,
            damage = 6
        },
        hit2 = {
            normal = true,
            damage = 6
        },
        hit3 = {
            damage = 10,
            final = {
                offset = -6,
                force = {
                    sideways = -120,
                    pushback = 0,
                    up = Vector3.new(0, 25, 0)
                }
            }
        }
    }
};