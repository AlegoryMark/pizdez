-- ModuleScript: Assault
-- Path: ReplicatedStorage/Emotes/Defs/Assault

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cmshk = p1.cmshk;
    local cs = p1.cs;
    local emitAll = p1.emitAll;

    return {
        Infinite = true,
        Animation = 88354179157575,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 1.5,
        HideWeapon = true,
        DontDisconnectMarkers = true,
        Sounds = { {
                SoundId = "rbxassetid://1845843249",
                Volume = 0.3,
                Looped = true
            } },
        Keyframes = {
            clap = function(p8, u9, p10) -- Line: 23
                -- upvalues: u2 (copy), cs (copy), u4 (copy), u3 (copy), script (copy), cmshk (copy), emitAll (copy)
                local v11 = u2["Right Arm"];
                local ClashEmit = v11:FindFirstChild("ClashEmit");

                if not ClashEmit then
                    local function _(p12) -- Line: 32
                        -- upvalues: u9 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                        p12:SetAttribute("EmoteProperty", true);
                        table.insert(u9, p12);
                        cs:AddTag(p12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    end;

                    ClashEmit = script.ClashEmit.ClashEmit:Clone();
                    ClashEmit:SetAttribute("EmoteProperty", true);
                    table.insert(u9, ClashEmit);
                    cs:AddTag(ClashEmit, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    ClashEmit.Parent = v11;
                end;

                cmshk({ u2 }, math.random(1, 2));
                emitAll(ClashEmit);
            end
        },

        Startup = function(p13, p14, p15) -- Line: 48, Name: Startup
            -- upvalues: script (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v16 = script.PowerfulFist:Clone();
            v16:SetAttribute("EmoteProperty", true);
            table.insert(p13, v16);
            cs:AddTag(v16, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local FistM = v16.FistM;
            FistM:SetAttribute("EmoteProperty", true);
            table.insert(p13, FistM);
            cs:AddTag(FistM, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            FistM.Part0 = u2["Left Arm"];
            FistM.Part1 = v16.Fist;
            FistM.Parent = u2["Left Arm"];
            FistM.Name = "Fist";
            v16.Parent = u2;
        end
    };
end;