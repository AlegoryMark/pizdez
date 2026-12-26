-- ModuleScript: 8 Bit
-- Path: ReplicatedStorage/Emotes/Defs/8 Bit

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Animation = 15684759074,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://1839918500",
                Volume = 0.75,
                TimePosition = 1,
                ParentTorso = true,
                Looped = false
            } },
        Keyframes = {
            shoot = function(p8, p9, p10) -- Line: 17
                -- upvalues: u2 (copy), script (copy), ogsfx (copy)
                local Attachment = Instance.new("Attachment");
                Attachment:SetAttribute("EmoteProperty", true);
                table.insert(p9, Attachment);
                Attachment.Parent = u2.PrimaryPart;
                Attachment.Position = Vector3.new(1.75, 0.25, -3.75);
                local v11 = script.Shoot:Clone();
                v11.Parent = Attachment;
                v11:Emit(1);
                ogsfx({
                    SoundId = "rbxassetid://15684595588",
                    Volume = 1.85,
                    Looped = false,
                    Parent = u2["Right Arm"]
                }):Play();
            end,

            heart = function(p12, p13, p14) -- Line: 33
                -- upvalues: u2 (copy), script (copy), ogsfx (copy)
                local Attachment = Instance.new("Attachment");
                Attachment:SetAttribute("EmoteProperty", true);
                table.insert(p13, Attachment);
                Attachment.Parent = u2.PrimaryPart;
                Attachment.Position = Vector3.new(1.75, 0, -1.75);
                local v15 = script.Heart:Clone();
                v15.Parent = Attachment;
                v15:Emit(1);
                ogsfx({
                    SoundId = "rbxassetid://15684812583",
                    Volume = 0.75,
                    Looped = false,
                    Parent = Attachment
                }):Play();
            end
        }
    };
end;