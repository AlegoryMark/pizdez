-- ModuleScript: Huh?
-- Path: ReplicatedStorage/Emotes/Defs/Huh_

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 16523856701,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://16524017206",
                Volume = 0.75,
                ParentTorso = true,
                Looped = false
            } },
        Keyframes = {
            question = function(p8, p9, p10) -- Line: 16
                -- upvalues: u2 (copy), script (copy), ogsfx (copy)
                local Attachment = Instance.new("Attachment");
                Attachment:SetAttribute("EmoteProperty", true);
                table.insert(p9, Attachment);
                Attachment.Parent = u2.PrimaryPart;
                Attachment.CFrame = CFrame.new(
                    0.635131836,
                    1.59469604,
                    -1.50006104,
                    0.873728812,
                    0.4864133,
                    -0,
                    -0.4864133,
                    0.873728812,
                    0,
                    0,
                    0,
                    0.99999994
                );
                local v11 = script.Question:Clone();
                v11.Parent = Attachment;
                v11:Emit(1);
                ogsfx({
                    SoundId = "rbxassetid://16524026100",
                    Volume = 0.75,
                    Looped = false,
                    Parent = Attachment
                }):Play();
            end
        },

        Startup = function(p12, p13, p14) -- Line: 33, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v15 = props.teacup:Clone();
            v15:SetAttribute("EmoteProperty", true);
            table.insert(p12, v15);
            p14.Handle = v15;
            local v16 = v15.LeftHandle:Clone();
            v16:SetAttribute("EmoteProperty", true);
            table.insert(p12, v16);
            v16["Meshes/teacup_Circle"].Part0 = v16;
            v16["Meshes/teacup_Circle"].Part1 = v15["Meshes/teacup_Circle"];
            v16.Parent = u2;
            local m6d = v15.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p12, m6d);
            p14.md = m6d;
            m6d.Part0 = u2["Left Arm"];
            m6d.Name = "LeftHandle";
            m6d.Part1 = v16;
            m6d.Parent = u2["Left Arm"];
            v15.Parent = u2;
        end
    };
end;