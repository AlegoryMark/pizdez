-- ModuleScript: Honored
-- Path: ReplicatedStorage/Emotes/Defs/Honored

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Idle = 15503060948,
        Animation = 15503060232,
        Fix = true,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15503052959",
                Volume = 1.2,
                Looped = false,
                ParentTorso = true
            },
            [0.1] = {
                SoundId = "rbxassetid://1839209784",
                Volume = 0.5,
                Looped = false,
                ParentTorso = true
            },
            [4.627] = {
                SoundId = "rbxassetid://1836640331",
                Volume = 0.5,
                Looped = true,
                TimePosition = 33,
                Smooth = true
            }
        },

        Startup = function(p8) -- Line: 28, Name: Startup
            -- upvalues: u2 (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 3.922);
            table.insert(p8, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            task.delay(0, function() -- Line: 36
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
        end
    };
end;