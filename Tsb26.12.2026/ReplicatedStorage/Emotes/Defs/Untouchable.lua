-- ModuleScript: Untouchable
-- Path: ReplicatedStorage/Emotes/Defs/Untouchable

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;

    return {
        Animation = 15020965094,
        Looped = false,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15019328411",
                Volume = 3,
                Looped = false
            },
            [0.01] = {
                SoundId = "rbxassetid://3750949270",
                Volume = 0.2,
                Looped = true
            }
        },

        Startup = function(p8) -- Line: 19, Name: Startup
            -- upvalues: u2 (copy), cs (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "InfinityDebris",
                Parent = u2
            });
            cs:AddTag(shared_cfolder_ret, "InfinityDebris");
            table.insert(p8, shared_cfolder_ret);
        end,

        Keyframes = {
            freeze = function(p9, p10, p11) -- Line: 29
                p11:AdjustSpeed(0);
            end
        }
    };
end;