-- ModuleScript: Locked In
-- Path: ReplicatedStorage/Emotes/Defs/Locked In

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 132769857103497,
        Looped = true,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://131221493098961",
                Volume = 2,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: script (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy), props (copy)
            local v11 = script.SumWater:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local SumWater = v11.SumWater;
            SumWater:SetAttribute("EmoteProperty", true);
            table.insert(p8, SumWater);
            cs:AddTag(SumWater, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            SumWater.Part0 = u2.Head;
            SumWater.Part1 = v11;
            SumWater.Parent = u2.Head;
            v11.Parent = u2;
            local v12 = script.AuraRen:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Motor6D = v12.Motor6D;
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            cs:AddTag(Motor6D, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Motor6D.Part0 = u2.PrimaryPart;
            Motor6D.Part1 = v12;
            Motor6D.Parent = v12;
            v12.Parent = u2;
            local v13 = props.tounge:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local tounge = v13.tounge;
            tounge:SetAttribute("EmoteProperty", true);
            table.insert(p8, tounge);
            cs:AddTag(tounge, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            tounge.Part0 = u2.Head;
            tounge.Part1 = v13;
            tounge.Parent = u2.Head;
            v13.Parent = u2;
        end
    };
end;