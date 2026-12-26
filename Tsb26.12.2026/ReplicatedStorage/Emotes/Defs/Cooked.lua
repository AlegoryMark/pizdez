-- ModuleScript: Cooked
-- Path: ReplicatedStorage/Emotes/Defs/Cooked

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 18897548874,
        Looped = true,
        Stun = "Freeze",
        Keyframes = {},
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.PanTwo:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Pan = v11.Pan;
            Pan:SetAttribute("EmoteProperty", true);
            table.insert(p8, Pan);
            p10.md = Pan;
            Pan.Part0 = u2["Right Arm"];
            Pan.Part1 = v11;
            Pan.Parent = u2["Right Arm"];
            v11.Name = "Pan";
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://18829100753",
                Volume = 1,
                Looped = true,
                Parent = v11
            }):Play();
            local v12 = props.Pancake:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local v13 = v11["Meshes/Pancake"];
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.md = v13;
            v13.Part0 = v11;
            v13.Part1 = v12;
            v13.Parent = v11;
            v12.Parent = u2;
        end
    };
end;