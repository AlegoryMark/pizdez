-- ModuleScript: Snake
-- Path: ReplicatedStorage/Emotes/Defs/Snake

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 15271677861,
        Looped = false,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://15271610757",
                Volume = 1.85,
                Looped = false
            },
            [0.01] = {
                SoundId = "rbxassetid://1842190005",
                Volume = 0.6,
                Looped = false
            }
        },

        Startup = function(p8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            for _, child in pairs(script.Revolvers:GetChildren()) do
                local v11 = child.Name == "Handle2" and "Right Arm" or "Left Arm";
                local v12 = child:Clone();
                v12:SetAttribute("EmoteProperty", true);
                table.insert(p8, v12);
                p10[v12.Name] = v12;
                local Handle = v12.Handle;
                Handle:SetAttribute("EmoteProperty", true);
                table.insert(p8, Handle);
                p10.md = Handle;
                v12.Name = "Handle";
                Handle.Part0 = u2[v11];
                Handle.Part1 = v12;
                Handle.Parent = u2[v11];
                v12.Parent = u2;
            end;
        end,

        Keyframes = {
            ["end"] = function(p13) -- Line: 37
                p13.Handle:Destroy();
                p13.Handle2:Destroy();
            end,

            slow = function(p14, p15, p16) -- Line: 42
                p16:AdjustSpeed(0.4);
            end,

            away = function(p17, p18, p19) -- Line: 46
                -- upvalues: ogsfx (copy), u2 (copy)
                p19:AdjustSpeed(1);
                ogsfx({
                    SoundId = "rbxassetid://15271610473",
                    Volume = 1.85,
                    Looped = false,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;