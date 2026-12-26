-- ModuleScript: Card
-- Path: ReplicatedStorage/Emotes/Defs/Card

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17120966975,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props["Meshes/cARD"]:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local v12 = v11["Meshes/cARD"];
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.md = v12;
            v12.Part0 = u2["Right Arm"];
            v12.Part1 = v11;
            v12.Parent = u2["Right Arm"];
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://17120974824",
                Volume = 1,
                Parent = v11
            }):Play();
        end
    };
end;