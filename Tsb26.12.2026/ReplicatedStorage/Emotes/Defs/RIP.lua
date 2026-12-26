-- ModuleScript: RIP
-- Path: ReplicatedStorage/Emotes/Defs/RIP

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Fix = true,
        Animation = 14399170033,
        Looped = false,
        Stun = "Freeze",

        Startup = function(p8, p9, p10) -- Line: 7, Name: Startup
            -- upvalues: script (copy), u2 (copy), ogsfx (copy)
            local v11 = script.Grave.Grave:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            local v12 = script.Grave.M6D:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            v12.Name = "Handle";
            v12.Part0 = u2.HumanoidRootPart;
            v12.Part1 = v11;
            v12.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
            p10.handle = v11;
            ogsfx({
                SoundId = "rbxassetid://14399156027",
                Volume = 1,
                TimePosition = 0.12,
                Parent = u2.PrimaryPart
            }):Resume();
        end,

        Keyframes = {
            freeze = function(p13, p14, p15) -- Line: 26
                p15:AdjustSpeed(0);
            end,

            smash = function(p16) -- Line: 30
                -- upvalues: ogsfx (copy)
                p16.handle.Attachment.Dust:Emit(10);
                ogsfx({
                    SoundId = "rbxassetid://14399155774",
                    Volume = 1.25,
                    TimePosition = 0.047,
                    Parent = p16.handle
                }):Resume();
            end
        }
    };
end;