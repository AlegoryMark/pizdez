-- ModuleScript: Cook
-- Path: ReplicatedStorage/Emotes/Defs/Cook

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 15283329867,
        Looped = true,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: script (copy), u2 (copy), ogsfx (copy)
            local v11 = script.Pan:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Left Arm"];
            v11.Parent = u2;
            ogsfx({
                SoundId = "rbxassetid://15283317649",
                Looped = true,
                Parent = v11
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://160247625",
                Volume = 0.5,
                Parent = u2.PrimaryPart
            }):Play();
        end,

        Keyframes = {
            clap = function() -- Line: 32, Name: clap
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://15283317709",
                    Volume = 2,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;