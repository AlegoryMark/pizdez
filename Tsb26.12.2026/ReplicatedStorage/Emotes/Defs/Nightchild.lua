-- ModuleScript: Nightchild
-- Path: ReplicatedStorage/Emotes/Defs/Nightchild

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;
    local emitAll = p1.emitAll;

    return {
        Animation = 73949048256257,
        HideWeapon = true,
        Stun = "Slowed",
        StunAttribute = 1.5,
        Looped = true,
        Infinite = true,
        DontDisconnectMarkers = true,
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://89198363635558",
                Volume = 1,
                Looped = true
            },
            [0.01] = {
                SoundId = "rbxassetid://107426550092076",
                Volume = 1,
                Looped = true
            }
        },

        Startup = function(u8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), script (copy)
            local function _(p11) -- Line: 21
                -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p11:SetAttribute("EmoteProperty", true);
                table.insert(u8, p11);
                cs:AddTag(p11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                p11.Parent = workspace.Thrown;
            end;

            local v12 = script.GlitcherModel:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(u8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v12.Parent = workspace.Thrown;
            v12.Parent = u2;
            local Primary1 = v12.Primary1;
            Primary1:SetAttribute("EmoteProperty", true);
            table.insert(u8, Primary1);
            cs:AddTag(Primary1, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Primary1.Parent = workspace.Thrown;
            Primary1.Part0 = u2.Torso;
            Primary1.Part1 = v12.PrimaryPart;
            Primary1.Parent = u2.Torso;
            Primary1.Name = "Primary";
            local v13 = script.AuraBox:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(u8, v13);
            cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v13.Parent = workspace.Thrown;
            v13.Anchored = false;
            local Weld = Instance.new("Weld");
            Weld.C0 = CFrame.new(-0.0500144958, 3.30000019, 0.250011444, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v13;
            Weld.Parent = v13;
        end,

        Keyframes = {
            burst = function() -- Line: 52
                -- upvalues: script (copy), u2 (copy), emitAll (copy)
                local v14 = script.BurstEffect:Clone();
                game.Debris:AddItem(v14, 3);
                v14.Parent = workspace.Thrown;
                v14.CFrame = u2.PrimaryPart.CFrame * CFrame.new(-0.0000133514404, 2.79999971, -0.199993134, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                emitAll(v14);
            end
        }
    };
end;