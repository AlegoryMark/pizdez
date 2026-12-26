-- ModuleScript: First Rule
-- Path: ReplicatedStorage/Emotes/Defs/First Rule

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Infinite = true,
        Idle = 15503546989,
        IdleKeyframes = true,
        Animation = 15503532950,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15503520699",
                Volume = 1.85,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: u2 (copy), ogsfx (copy), script (copy), u3 (copy)
            local shared_cfolder_ret = shared.cfolder({
                Name = "SBind",
                Parent = u2
            });
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
            local v11, _ = ogsfx({
                SoundId = "rbxassetid://1837904676",
                Volume = 0.25,
                Looped = true,
                Parent = root
            });
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = u2.PrimaryPart;
            v11.Parent = Attachment;
            Attachment.ChildRemoved:Connect(function() -- Line: 32
                -- upvalues: Attachment (copy)
                if #Attachment:GetChildren() == 0 then
                    Attachment:Destroy();
                end;
            end);
            table.insert(p8, v11);
            v11:Play();
            local v12 = script.ColaFight:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local Handle = v12.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            p10.md = Handle;
            v12.Name = "Handle";
            Handle.Part0 = u2["Right Arm"];
            Handle.Part1 = v12;
            Handle.Parent = u2["Right Arm"];
            v12.Parent = u2;

            if u3 then
                game.ReplicatedStorage.Replication:FireClient(u3, {
                    Effect = "FightC",
                    Character = u2,
                    Bind = shared_cfolder_ret,
                    Music = Attachment
                });
            end;
        end,

        Keyframes = {
            claploop = function() -- Line: 59
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://15503520430",
                    Volume = 1.5,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;