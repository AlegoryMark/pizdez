-- ModuleScript: Coffee
-- Path: ReplicatedStorage/Emotes/Defs/Coffee

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 15487200157,
        Looped = true,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script.Coffee:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            v11.Name = "Handle";
            m6d.Part0 = u2["Left Arm"];
            m6d.Part1 = v11;
            m6d.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            claploop = function() -- Line: 20, Name: claploop
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://15487197007",
                    Volume = 1,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;