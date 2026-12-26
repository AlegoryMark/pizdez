-- ModuleScript: Munch
-- Path: ReplicatedStorage/Emotes/Defs/Munch

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 15018688063,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15018666363",
                Volume = 1.5,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script.Steak:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Name = "Handle";
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Left Arm"];
            local Attachment = v11.Attachment;
            Attachment:SetAttribute("EmoteProperty", true);
            table.insert(p8, Attachment);
            p10.att = Attachment;
            v11.Parent = u2;
        end,

        Keyframes = {
            ["end"] = function(p12) -- Line: 28
                -- upvalues: ogsfx (copy), u2 (copy)
                p12.Handle["Meshes/steak2_Cube"].Transparency = 1;
                p12.att.Popcorn.Enabled = false;
                task.delay(0.3, function() -- Line: 32
                    -- upvalues: ogsfx (ref), u2 (ref)
                    ogsfx({
                        SoundId = "rbxassetid://9113414870",
                        Volume = 1,
                        Parent = u2.Head
                    }):Play();
                end);
            end,

            start = function(p13) -- Line: 41
                p13.att.Popcorn.Enabled = true;
            end
        }
    };
end;