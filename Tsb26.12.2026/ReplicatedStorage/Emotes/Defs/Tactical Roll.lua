-- ModuleScript: Tactical Roll
-- Path: ReplicatedStorage/Emotes/Defs/Tactical Roll

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Infinite = true,
        Animation = 95582164547526,
        Idle = 129959128025296,
        Looped = false,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://136421083782203",
                Volume = 0.75,
                ParentTorso = true
            },
            [0.667] = {
                SoundId = "rbxassetid://109487141252928",
                Volume = 0.25,
                ParentTorso = true,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: u2 (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 0.6);
            table.insert(p8, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            task.delay(0, function() -- Line: 27
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
        end,

        Keyframes = {},
        End = { 97763083185838, 1.167, {
                SoundId = "rbxassetid://101300402631347",
                Volume = 1
            } }
    };
end;