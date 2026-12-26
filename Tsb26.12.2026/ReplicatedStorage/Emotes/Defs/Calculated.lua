-- ModuleScript: Calculated
-- Path: ReplicatedStorage/Emotes/Defs/Calculated

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Animation = 16002681909,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://16002706827",
                Volume = 1,
                ParentTorso = true,
                Looped = false
            } },
        Keyframes = {
            start = function(p8, p9, p10) -- Line: 16
                -- upvalues: u2 (copy), script (copy), ogsfx (copy)
                local Attachment = Instance.new("Attachment");
                Attachment:SetAttribute("EmoteProperty", true);
                table.insert(p9, Attachment);
                Attachment.Parent = u2.PrimaryPart;
                Attachment.Position = Vector3.new(0.554, 3.069, -0.744);
                local v11 = script.Iq:Clone();
                v11.Parent = Attachment;
                v11:Emit(1);
                ogsfx({
                    SoundId = "rbxassetid://16002767572",
                    Volume = 0.25,
                    Looped = false,
                    Parent = Attachment
                }):Play();
            end
        }
    };
end;