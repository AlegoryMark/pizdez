-- ModuleScript: The Shadow
-- Path: ReplicatedStorage/Emotes/Defs/The Shadow

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;

    return {
        Animation = 100667788888119,
        Idle = 84711944358577,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://140523806098392",
                Volume = 2
            },
            [1.25] = {
                SoundId = "rbxassetid://72724090837907",
                Volume = 2,
                Looped = true
            }
        },

        Startup = function(u8, p9, p10, p11, u12) -- Line: 23, Name: Startup
            -- upvalues: script (copy), u2 (copy), cs (copy), u4 (copy), u3 (copy)
            task.delay(0.65, function() -- Line: 24
                -- upvalues: u12 (copy), script (ref), u2 (ref), u8 (copy), cs (ref), u4 (ref), u3 (ref)
                if not u12.interrupted then
                    local v13 = script.AllParticles.FaceShade:Clone();
                    v13.Parent = u2.Head;
                    v13:SetAttribute("EmoteProperty", true);
                    table.insert(u8, v13);
                    cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    local v14 = script.AllParticles.Star:Clone();
                    v14.Parent = u2.Torso;
                    v14:SetAttribute("EmoteProperty", true);
                    table.insert(u8, v14);
                    cs:AddTag(v14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                end;
            end);
        end
    };
end;