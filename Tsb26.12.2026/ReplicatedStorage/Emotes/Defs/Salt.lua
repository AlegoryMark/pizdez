-- ModuleScript: Salt
-- Path: ReplicatedStorage/Emotes/Defs/Salt

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        HideWeapon = true,
        Animation = 17086225519,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17086202883",
                Volume = 0.85,
                TimePosition = 0.2,
                Looped = false
            }, {
                SoundId = "rbxassetid://14065053293",
                Volume = 0.4
            } },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: u2 (copy), script (copy)
            local Attachment = Instance.new("Attachment");
            table.insert(p8, Attachment);
            Attachment:SetAttribute("EmoteProperty", true);
            Attachment.Parent = u2["Right Arm"];
            Attachment.Position = Vector3.new(-0.407, -0.9, 0);
            local v11 = script.Salt:Clone();
            v11.Enabled = false;
            v11.Parent = Attachment;
            p10.salt = v11;
        end,

        Keyframes = {
            ["end"] = function(p12) -- Line: 31
                p12.salt.Enabled = false;
            end,

            start = function(p13) -- Line: 35
                p13.salt.Enabled = true;
            end
        }
    };
end;