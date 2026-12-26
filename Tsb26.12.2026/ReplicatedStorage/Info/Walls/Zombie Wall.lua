-- ModuleScript: Zombie Wall
-- Path: ReplicatedStorage/Info/Walls/Zombie Wall

-- Decompiled with Potassium's decompiler.

return {
    userAnimation = 100031317105569,
    victimAnimation = 140341014938926,
    sounds = {
        char = { {
                SoundId = "rbxassetid://102189884260445",
                Volume = 3
            } },
        hit = { {
                SoundId = "rbxassetid://16310489560",
                Volume = 0
            } }
    },
    markers = {
        s1 = {
            materialDependent = 1,
            normal = true,
            damage = 1
        },
        s2 = {
            materialDependent = 1,
            normal = true,
            damage = 1
        },
        s3 = {
            materialDependent = 1,
            normal = true,
            damage = 1
        },
        s4 = {
            materialDependent = 1,
            normal = true,
            damage = 1
        },
        s5 = {
            materialDependent = 1,
            normal = true,
            damage = 1
        },
        whip = {
            materialDependent = 1,
            normal = true,
            damage = 3
        },
        knockback = {
            damage = 4,
            final = {
                offset = -3,
                force = {
                    sideways = -55,
                    pushback = -0,
                    up = Vector3.new(0, 5, 0)
                }
            }
        }
    }
};