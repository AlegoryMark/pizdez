-- ModuleScript: Lets Larp
-- Path: ReplicatedStorage/Emotes/Defs/Lets Larp

-- Decompiled with Potassium's decompiler.

local CFrame_new_ret = CFrame.new(0, -1.25, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1);

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 3
    -- upvalues: CFrame_new_ret (copy)
    local script = p1.script;

    return {
        Animation = 130934682369015,
        Idle = 100672462739237,
        IdleLooped = true,
        IdleEase = 0.05,
        Looped = false,
        Ease = 0,
        HideWeapon = true,
        Stun = "Freeze",

        Startup = function(p8, p9) -- Line: 7, Name: Startup
            -- upvalues: script (copy), u2 (copy), CFrame_new_ret (ref)
            p9.Priority = Enum.AnimationPriority.Action;
            local v10 = script.VFX.RealAssets["Lets Larp"];

            for _, v in { { "Right Arm", "RightHand" }, { "Left Arm", "LeftHand" } } do
                local v11 = u2:FindFirstChild(v[1]);

                if v11 then
                    local v12 = v10[v[2]]:Clone();
                    v12:SetAttribute("EmoteProperty", true);

                    for _, child in v12:GetChildren() do
                        if child:IsA("MeshPart") then
                            require(game.ReplicatedStorage.Emotes.EmoteHelpers).paintLikeArm(child, v11);
                        end;
                    end;

                    local Motor6D = Instance.new("Motor6D");
                    Motor6D.Name = "RootPart";
                    Motor6D.Part0 = v11;
                    Motor6D.Part1 = v12.PrimaryPart;
                    Motor6D.C0 = CFrame_new_ret;
                    Motor6D:SetAttribute("EmoteProperty", true);
                    table.insert(p8, v12);
                    table.insert(p8, Motor6D);
                    v12.Parent = u2;
                    Motor6D.Parent = v11;
                end;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p8, Accessory);
            Accessory.Parent = u2;
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Lets Larp",
                AnimSent = 130934682369015,
                Character = u2,
                RealBind = Accessory
            });
        end,

        IdleStarted = function(p13) -- Line: 48, Name: IdleStarted
            p13.Priority = Enum.AnimationPriority.Action;
        end,

        Sounds = { {
                SoundId = "rbxassetid://100292401202795",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } }
    };
end;