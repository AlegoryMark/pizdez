-- ModuleScript: STILL FUNNY?
-- Path: ReplicatedStorage/Emotes/VFX/Defs/STILL FUNNY_

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local markerBind = p1.markerBind;
    local parent = p1.parent;
    local shake = p1.shake;

    return {
        CutsceneData = {
            Anim = 124958014257711,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            Offset = CFrame.new(),
            SpecificRig = script.Assets.CameraFunny
        },

        StartupFunction = function(u2) -- Line: 14, Name: StartupFunction
            -- upvalues: script (copy), parent (copy), shake (copy), markerBind (copy)
            local Char = u2.Char;
            local _ = u2.Char.PrimaryPart;
            local targChar = u2.targChar;
            local cleanup = u2.cleanup;
            local RealAnim = u2.RealAnim;
            local u3 = script.RealAssets["Still Funny?"];
            local Character = game.Players.LocalPlayer.Character;
            local u4 = Char == Character and true or u2.CutsceneBind == Character;
            local u5 = 0;
            local u6 = nil;
            local u7 = nil;

            for _, v in pairs({ "rbxassetid://118296832032427", "rbxassetid://118821266175755", "rbxassetid://98012468694360" }) do
                local v8 = 6;
                local v9 = v == "rbxassetid://98012468694360" and targChar.PrimaryPart;

                if not v9 then
                    if v == "rbxassetid://118821266175755" then
                        v9 = Char.PrimaryPart;
                    else
                        v9 = false;
                    end;
                end;

                if u4 then
                    v8 = v8 / 2;
                    v9 = game.Players.LocalPlayer.PlayerGui;
                end;

                local v10 = v9 or Char.Torso;
                local shared_sfx = shared.sfx;
                local v11 = {
                    SoundId = v,
                    Volume = v8
                };

                if u4 then
                    v10 = game.Players.LocalPlayer.PlayerGui or v10;
                end;

                v11.Parent = v10;
                local v12 = shared_sfx(v11);
                v12:Play();
                table.insert(cleanup, v12);
            end;

            local u13 = 0;
            markerBind({
                DontDisconnectMarkers = true,
                anim = RealAnim,
                markers = {
                    punch = function() -- Line: 65
                        -- upvalues: parent (ref), targChar (copy), u3 (copy), cleanup (copy)
                        local v14 = parent(targChar, u3.Start);
                        table.insert(cleanup, v14);
                        game.Debris:AddItem(v14, 10);

                        for _, descendant in v14:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 73
                                    -- upvalues: descendant (copy)
                                    if descendant:GetAttribute("EmitDelay") then
                                        task.wait(descendant:GetAttribute("EmitDelay"));
                                    end;

                                    shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end);
                            end;
                        end;
                    end,

                    emit = function() -- Line: 83
                        -- upvalues: u5 (ref), u6 (ref), parent (ref), targChar (copy), u3 (copy), cleanup (copy), Char (copy)
                        u5 = u5 + 1;

                        if not u6 then
                            u6 = parent(targChar, u3.BasicHit);
                            table.insert(cleanup, u6);
                            game.Debris:AddItem(u6, 10);
                        end;

                        for _, descendant in u6:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        if u5 == 3 then
                            local TweenService = game:GetService("TweenService");
                            local v15 = parent(targChar, u3.SphereBlocked);
                            v15.Transparency = 0.125;
                            table.insert(cleanup, v15);
                            game.Debris:AddItem(v15, 10);
                            local v16 = parent(targChar, u3.AP);
                            table.insert(cleanup, v16);
                            game.Debris:AddItem(v16, 10);
                            local Motor6D = Instance.new("Motor6D");
                            table.insert(cleanup, Motor6D);
                            Motor6D.C1 = CFrame.new(0, -0.217, 0);
                            Motor6D.Part0 = Char["Left Arm"];
                            Motor6D.Part1 = v16;
                            Motor6D.Parent = Char["Left Arm"];

                            for _, descendant in v16:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    task.spawn(function() -- Line: 118
                                        -- upvalues: descendant (copy)
                                        shared.smartEmit(descendant, descendant:GetAttribute("EmitCount") * 2);
                                        descendant.Enabled = true;
                                        task.wait(descendant:GetAttribute("EmitDuration"));
                                        descendant.Enabled = false;
                                    end);
                                end;
                            end;

                            local v17 = parent(targChar, u3.Blocked);
                            table.insert(cleanup, v17);
                            game.Debris:AddItem(v17, 10);

                            for _, descendant in v17:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    task.spawn(function() -- Line: 132
                                        -- upvalues: descendant (copy)
                                        if descendant:GetAttribute("EmitDelay") then
                                            task.wait(descendant:GetAttribute("EmitDelay"));
                                        end;

                                        shared.smartEmit(descendant, descendant:GetAttribute("EmitCount") * 2);
                                    end);
                                end;
                            end;

                            local TweenInfo_new_ret = TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                            task.wait(0.25);

                            if not (v17 and v17.Parent) then
                                return;
                            end;

                            TweenService:Create(v15, TweenInfo_new_ret, {
                                Transparency = 1
                            }):Play();
                        end;
                    end,

                    headbutt = function() -- Line: 152
                        -- upvalues: u7 (ref), parent (ref), targChar (copy), u3 (copy), cleanup (copy), u13 (ref), u4 (copy), u2 (copy), Character (copy), shake (ref), Char (copy)
                        if not u7 then
                            u7 = parent(targChar, u3.HeadHit);
                            table.insert(cleanup, u7);
                            game.Debris:AddItem(u7, 10);
                        end;

                        for _, descendant in u7:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        u13 = u13 + 1;

                        if u13 == 6 and (u4 or u2.targChar == Character) then
                            local Accessory = Instance.new("Accessory");
                            Accessory.Name = "CancelCutscene";
                            Accessory.Parent = workspace;
                            game.Debris:AddItem(Accessory, 0.25);
                            shake({ Char }, 3, 0.25);
                        end;
                    end,

                    last = function() -- Line: 179
                        -- upvalues: u3 (copy), Char (copy), cleanup (copy)
                        local v18 = u3.Part.Attachment:Clone();
                        v18.Parent = Char.Head;
                        table.insert(cleanup, v18);
                        game.Debris:AddItem(v18, 10);

                        for _, child in v18:GetChildren() do
                            if child:IsA("ParticleEmitter") then
                                task.spawn(function() -- Line: 187
                                    -- upvalues: child (copy)
                                    shared.smartEmit(child, child:GetAttribute("EmitCount"));
                                    child.Enabled = true;
                                    task.wait(child:GetAttribute("EmitDuration"));
                                    child.Enabled = false;
                                end);
                            end;
                        end;
                    end
                },
                sendingdata = u2,
                cleanup = cleanup
            });
        end
    };
end;