-- ModuleScript: Controller Rage
-- Path: ReplicatedStorage/Emotes/Defs/Controller Rage

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17861843594,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17837716532",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Controller:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            v11.Name = "Retopo_Cube.001";
            local v12 = v11["Retopo_Cube.001"];
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.md = v12;
            v12.Part0 = u2.HumanoidRootPart;
            v12.Part1 = v11;
            v12.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end
    };
end;