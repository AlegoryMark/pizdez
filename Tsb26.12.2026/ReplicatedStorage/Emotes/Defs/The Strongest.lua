-- ModuleScript: The Strongest
-- Path: ReplicatedStorage/Emotes/Defs/The Strongest

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local u8 = nil;
    u8 = {
        Idle = 122796282584425,
        Preview = 122083813038650,
        Animation = 86505219150915,
        HideWeapon = true,
        Stun = "Freeze",
        Limited = true,
        MeleeEffects = true,
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://117787451950766",
                Volume = 2
            },
            [0.01] = {
                SoundId = "rbxassetid://97998065677521",
                Volume = 1.85
            },
            [2.29] = {
                SoundId = "rbxassetid://99535007576182",
                Looped = true,
                Volume = 2
            }
        },

        Startup = function(p9, p10, p11, p12, p13) -- Line: 30, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u8 (ref), script (copy)
            clean(u2);
            local shared_cfolder_ret = shared.cfolder({
                Name = "PrideBind",
                Parent = u2
            });
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p9, shared_cfolder_ret);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Boss Raid",
                CanRotate = true,
                Character = u2,
                EmoteBind = shared_cfolder_ret,
                AnimSent = u8.Animation
            });
            shared_cfolder_ret.Destroying:Once(function() -- Line: 47
                -- upvalues: u2 (ref), script (ref)
                local u14 = {};

                for _, v in pairs({ u2["Right Arm"], u2["Left Arm"] }) do
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://85969902040488",
                        Volume = 0.1,
                        Looped = true,
                        Parent = v,
                        PlaybackSpeed = Random.new():NextNumber(0.9, 1.1)
                    });
                    shared_sfx_ret:Play("");
                    table.insert(u14, shared_sfx_ret);
                end;

                for _, child in pairs(script.TheStrongestEmote:GetChildren()) do
                    local v15 = u2[tostring(child)];
                    local v16 = child;
                    local v17 = 0;
                    local v18 = false;

                    for _, child2 in pairs(child:GetChildren()) do
                        local v19 = child2:Clone();
                        v19.Parent = v15;

                        if v17 < 2 then
                            v17 = v17 + 1;
                            v19:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 75
                                -- upvalues: u14 (copy)
                                for _, v in pairs(u14) do
                                    v:Destroy("");
                                end;
                            end);
                        end;

                        if not (v18 or (not v19:IsA("Attachment") or tostring(v16) ~= "Left Arm")) or tostring(v16) == "Right Arm" then
                            v18 = true;
                        end;
                    end;
                end;

                local DismantleEffect = u2:FindFirstChild("DismantleEffect");

                if DismantleEffect then
                    DismantleEffect:Destroy();
                end;

                local Accessory = Instance.new("Accessory");
                Accessory.Name = "DismantleEffect";
                Accessory.Parent = u2;
                Accessory:SetAttribute("EmoteEffect", true);
                Accessory:SetAttribute("Custom", "Divergence");
            end);
        end
    };

    return u8;
end;