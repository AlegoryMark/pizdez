-- ModuleScript: Air Horn
-- Path: ReplicatedStorage/Emotes/Defs/Air Horn

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17292579443,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://17292689498",
                ParentTorso = true,
                Volume = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Airhorn:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local handle = v11.handle;
            handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, handle);
            p10.md = handle;
            handle.Part0 = u2["Right Arm"];
            handle.Part1 = v11.Airhorn;
            handle.Name = "Airhorn";
            handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;