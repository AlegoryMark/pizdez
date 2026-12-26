-- ModuleScript: Flying Broom
-- Path: ReplicatedStorage/Emotes/Defs/Flying Broom

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 78909551958410,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        CanWalk = true,

        Startup = function(p8, p9, p10) -- Line: 5, Name: Startup
            -- upvalues: script (copy), u2 (copy), props (copy), cs (copy), u4 (copy), u3 (copy), ogsfx (copy)
            local hideWeapons = require(script.EmoteHelpers).hideWeapons;
            table.insert(p8, hideWeapons(u2));

            if typeof(p9) == "Instance" and p9:IsA("AnimationTrack") then
                p9.Priority = Enum.AnimationPriority.Action4;
            end;

            local v11 = u2:FindFirstChild("Torso") or u2.PrimaryPart;
            local v12 = props.FlyingBroom:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            p10.Handle = v12;
            local m6d = v12.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            cs:AddTag(m6d, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            p10.md = m6d;
            m6d.Name = "Handle";
            m6d.Part0 = v11;
            m6d.Part1 = v12.PrimaryPart;
            m6d.Parent = v11;
            v12.Parent = u2;
            local v13 = ogsfx({
                SoundId = "rbxassetid://81391466465899",
                Volume = 1,
                Looped = true,
                Parent = u2.PrimaryPart
            });
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            v13:Play();
        end
    };
end;