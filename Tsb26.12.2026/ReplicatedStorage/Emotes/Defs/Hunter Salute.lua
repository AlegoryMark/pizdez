-- ModuleScript: Hunter Salute
-- Path: ReplicatedStorage/Emotes/Defs/Hunter Salute

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 15673641958,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15673640988",
                Volume = 1.5
            },
            [0.1] = {
                Volume = 0.75,
                SoundId = math.random(1, 3) == 1 and "rbxassetid://9114013375" or "rbxassetid://9120974708"
            }
        }
    };
end;