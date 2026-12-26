-- ModuleScript: Popcorn
-- Path: ReplicatedStorage/Emotes/Defs/Popcorn

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        HideWeapon = true,
        Animation = 15018466007,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15018377297",
                Volume = 3,
                TimePosition = 0,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script.Popcorn:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Name = "Handle";
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Left Arm"];
            local Attachment = v11.Attachment;
            Attachment.Popcorn.Enabled = true;
            Attachment:SetAttribute("EmoteProperty", true);
            table.insert(p8, Attachment);
            p10.att = Attachment;
            Attachment.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;