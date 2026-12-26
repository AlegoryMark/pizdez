-- ModuleScript: Salt Shaker
-- Path: ReplicatedStorage/Emotes/Defs/Salt Shaker

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        Infinite = true,
        Animation = 15453855128,
        Looped = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15453864958",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script["Salt shaker"]:Clone();
            p10.bb = v11;
            table.insert(p8, v11);
            v11:SetAttribute("EmoteProperty", true);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            table.insert(p8, v12);
            v12:SetAttribute("EmoteProperty", true);
            v12.Part0 = u2["Left Arm"];
            v12.Part1 = v11.Handle;
            v12.Name = "Handle";
            v12.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            claploop = function(p13) -- Line: 28
                p13.bb.Salt.Attachment.ParticleEmitter:Emit(5);
            end
        }
    };
end;