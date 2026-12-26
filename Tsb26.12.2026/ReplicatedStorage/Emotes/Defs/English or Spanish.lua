-- ModuleScript: English or Spanish
-- Path: ReplicatedStorage/Emotes/Defs/English or Spanish

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 18897604359,
        Idle = 18897610765,
        Stun = "Freeze",
        Keyframes = {},
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            for _, v in pairs({ "English", "Spanish", "TextHandle" }) do
                local v11 = props[v]:Clone();
                v11:SetAttribute("EmoteProperty", true);
                table.insert(p8, v11);
                p10.Handle = v11;
                local v12 = v11[v];
                v12:SetAttribute("EmoteProperty", true);
                table.insert(p8, v12);
                p10.md = v12;
                v12.Part0 = u2.PrimaryPart;
                v12.Part1 = v11;
                v12.Parent = u2.PrimaryPart;
                v11.Parent = u2;
            end;

            ogsfx({
                SoundId = "rbxassetid://18835721216",
                Volume = 1,
                Parent = u2.PrimaryPart
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://9045031823",
                Looped = true,
                Volume = 0.3,
                Parent = u2.PrimaryPart
            }):Play();
        end
    };
end;