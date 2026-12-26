-- ModuleScript: Spare Change
-- Path: ReplicatedStorage/Emotes/Defs/Spare Change

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17861773600,
        Looped = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17862020768",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.SpareChangeCup:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            v11.Name = "Handle";
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Right Arm"];
            v11.Parent = u2;
            local v12 = props.Box:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            v12.Name = "RBX";
            local v13 = v12["Cube.002"]["Cube.002"];
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.md = v13;
            v13.Part0 = u2.HumanoidRootPart;
            v13.Part1 = v12["Cube.002"];
            v13.Parent = u2.HumanoidRootPart;
            v12.Parent = u2;
        end
    };
end;