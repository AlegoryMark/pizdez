-- ModuleScript: Party
-- Path: ReplicatedStorage/Emotes/Defs/Party

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        Animation = 15100081900,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15100051516",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script.Popper:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v11.Name = "Handle";
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            pop = function(p12, p13, p14) -- Line: 24
                -- upvalues: u2 (copy)
                local Attachment = p12.Handle.Attachment;
                Attachment:SetAttribute("EmoteProperty", true);
                Attachment.Parent = u2.PrimaryPart;
                table.insert(p13, Attachment);

                for _, child in pairs(Attachment:GetChildren()) do
                    shared.resizeparticle(child, 1.25);
                    child:Emit(25 / #Attachment:GetChildren());
                end;
            end,

            ["end"] = function(p15) -- Line: 35
                p15.Handle:Destroy();
            end
        }
    };
end;