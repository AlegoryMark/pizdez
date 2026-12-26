-- ModuleScript: Pretty Please
-- Path: ReplicatedStorage/Emotes/Defs/Pretty Please

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 16584277208,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1839643165",
                Volume = 0.3
            } },

        Startup = function(p8, p9, p10, p11, p12) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            for i = 1, 2 do
                local Attachment = Instance.new("Attachment");
                table.insert(p8, Attachment);
                Attachment:SetAttribute("EmoteProperty", true);
                local v13 = props.eye:Clone();
                v13.Parent = Attachment;
                Attachment.Parent = u2.Head;
                v13.Enabled = true;
                Attachment.Position = Vector3.new((i == 2 and -1 or 1) * 0.23, 0.164, -0.75);
                local _ = i;
            end;
        end
    };
end;