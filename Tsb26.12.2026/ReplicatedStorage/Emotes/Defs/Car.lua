-- ModuleScript: Car
-- Path: ReplicatedStorage/Emotes/Defs/Car

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 15684890301,
        Idle = 15684902941,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15684912289",
                Volume = 1,
                Looped = false
            }, {
                SoundId = "rbxassetid://15684912898",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8) -- Line: 18, Name: Startup
            -- upvalues: u2 (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 3.5);
            table.insert(p8, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            task.delay(0, function() -- Line: 26
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
        end,

        IdleSound = {
            SoundId = "rbxassetid://15684953841",
            Volume = 1,
            Looped = true
        }
    };
end;