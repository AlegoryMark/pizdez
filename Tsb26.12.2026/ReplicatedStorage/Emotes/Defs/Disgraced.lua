-- ModuleScript: Disgraced
-- Path: ReplicatedStorage/Emotes/Defs/Disgraced

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Idle = 15507138928,
        Animation = 15507137974,
        Fix = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15503840444",
                Volume = 1.2,
                Looped = false,
                ParentTorso = true
            }, {
                SoundId = "rbxassetid://1836253240",
                Volume = 0.35,
                Looped = true,
                ParentTorso = true
            } },

        Startup = function(p8) -- Line: 20, Name: Startup
            -- upvalues: u2 (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "Freeze"
            }, 1.856);
            table.insert(p8, shared_cfolder_ret);
            shared_cfolder_ret:SetAttribute("DontInterrupt", true);
            shared_cfolder_ret:SetAttribute("NoStop", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            task.delay(0, function() -- Line: 28
                -- upvalues: shared_cfolder_ret (copy), u2 (ref)
                shared_cfolder_ret.Parent = u2;
            end);
        end
    };
end;