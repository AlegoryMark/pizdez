-- ModuleScript: Sweat
-- Path: ReplicatedStorage/Emotes/Defs/Sweat

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        HideWeapon = true,
        Animation = 15488553333,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15502557516",
                Volume = 1.5,
                Looped = false
            }, {
                SoundId = "rbxassetid://15502591598",
                Volume = 0.5,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 19, Name: Startup
            -- upvalues: u2 (copy), script (copy)
            local Attachment = Instance.new("Attachment");
            table.insert(p8, Attachment);
            Attachment.Parent = u2.Head;
            Attachment.Position = Vector3.new(-0.189, -0.007, 0.457);
            local v11 = script.Sweating:Clone();
            p10.Crying = v11;
            table.insert(p8, v11);
            v11.Parent = Attachment;
            v11.Destroying:Once(function() -- Line: 27
                -- upvalues: Attachment (copy)
                Attachment:Destroy();
            end);
            local Attachment2 = Instance.new("Attachment");
            table.insert(p8, Attachment2);
            Attachment2.Parent = u2.Head;
            Attachment2.Position = Vector3.new(0.19, 0.5, -0.464);
            local v12 = script.Sweated:Clone();
            p10.Crying2 = v12;
            table.insert(p8, v12);
            v12.Parent = Attachment2;
            v12.Destroying:Once(function() -- Line: 36
                -- upvalues: Attachment2 (copy)
                Attachment2:Destroy();
            end);
        end,

        Keyframes = {
            sweat = function(p13) -- Line: 40
                p13.Crying.Enabled = false;
                p13.Crying2:Emit(10);
            end
        }
    };
end;