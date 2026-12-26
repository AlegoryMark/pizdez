-- ModuleScript: Mic Drop
-- Path: ReplicatedStorage/Emotes/Defs/Mic Drop

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17106365733,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.MIC:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "MIC";
            Handle.Part0 = u2.PrimaryPart;
            Handle.Part1 = v11;
            Handle.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17106346778",
                Volume = 1,
                Parent = v11
            }):Play();
        end
    };
end;