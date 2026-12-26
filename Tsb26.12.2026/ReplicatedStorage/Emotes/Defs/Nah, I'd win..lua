-- ModuleScript: Nah, I'd win.
-- Path: ReplicatedStorage/Emotes/Defs/Nah, I'd win.

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 16746843881,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://16746854243",
                Volume = 1.5,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.dialogue:Clone();
            table.insert(p8, v11);
            v11:SetAttribute("EmoteProperty", true);
            p10.rock = v11;
            v11.Name = "Handle";
            table.insert(p8, v11);
            local m6d = v11.m6d;
            table.insert(p8, m6d);
            m6d:SetAttribute("EmoteProperty", true);
            m6d.Name = "Handle";
            m6d.Part0 = u2.HumanoidRootPart;
            m6d.Part1 = v11;
            m6d.Parent = u2.HumanoidRootPart;

            for _, descendant in pairs(v11:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = 1;
                end;
            end;

            v11.Parent = u2;
        end,

        Keyframes = {
            visible = function(p12, p13, p14) -- Line: 32
                if p12.rock then
                    for _, descendant in pairs(p12.rock:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.Transparency = 0;
                        end;
                    end;
                end;
            end
        }
    };
end;