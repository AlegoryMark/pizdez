-- ModuleScript: Crowbar
-- Path: ReplicatedStorage/Emotes/Defs/Crowbar

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 14697228259,
        Looped = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://14697227297",
                Volume = 1.5,
                TimePosition = 0,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.crowbar:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local M6D = v11.M6D;
            M6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, M6D);
            p10.md = M6D;
            M6D.Part0 = u2["Left Arm"];
            M6D.Part1 = v11.Handle;
            M6D.Name = "Handle";
            M6D.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end
    };
end;