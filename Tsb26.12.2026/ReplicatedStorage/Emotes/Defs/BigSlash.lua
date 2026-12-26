-- ModuleScript: BigSlash
-- Path: ReplicatedStorage/Emotes/Defs/BigSlash

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ray = p1.ray;
    local rnum = p1.rnum;
    local u8 = nil;
    u8 = {
        Animation = 120001337057214,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://103835306879590",
                Volume = 3,
                Looped = true
            } },

        Startup = function(p9) -- Line: 13, Name: Startup
            -- upvalues: u2 (copy), u8 (ref), rnum (copy), ray (copy)
            shared.cfolder({
                Name = "SlashCd",
                Parent = u2
            }, 15);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p9, Accessory);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "HugeSlash",
                CanRotate = true,
                Character = u2,
                EmoteBind = Accessory,
                AnimSent = u8.Animation
            });
            local u24 = u8.RealAnimation:GetMarkerReachedSignal("fifth"):Once(function() -- Line: 33
                -- upvalues: Accessory (copy), u2 (ref), rnum (ref), ray (ref)
                if not (Accessory and Accessory.Parent) then
                    return;
                end;

                local CFrame2 = u2.PrimaryPart.CFrame;
                u2:SetAttribute("ForcedCFrame", CFrame2);
                local Part = Instance.new("Part");
                game.Debris:AddItem(Part, 1);
                Part.Size = Vector3.new(55, 35, 10);
                Part.Transparency = 1;
                Part.BrickColor = BrickColor.new("Really red");
                Part.Parent = workspace.Thrown;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CFrame = CFrame2 * CFrame.new(0, -10, -4);
                game:GetService("TweenService"):Create(Part, TweenInfo.new(0.19, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                    CFrame = CFrame2 * CFrame.new(0, -10, -114)
                }):Play();
                local u10 = {};
                local u11 = {};

                local function v16(p12) -- Line: 59
                    -- upvalues: Part (copy), u11 (copy), u2 (ref), u10 (copy)
                    local PartsInPart = workspace:GetPartsInPart(Part, OverlapParams.new());
                    local v13 = {};

                    for _, v in pairs(PartsInPart) do
                        if v.Parent.Name == "Bench" or (v.Parent.Name == "Trashcan" or v:GetAttribute("Destructible")) then
                            shared.BreakModel({
                                Effect = "Break Model",
                                Original = v,
                                Velocity = math.random(12, 22) * 1.25
                            });
                        end;

                        if not (not v:GetAttribute("IsTree") and v.Name ~= "TreeRoot" or table.find(u11, v.Parent.Parent)) then
                            shared.BreakModel({
                                Effect = "Break Model",
                                Original = v.Parent.Parent,
                                Velocity = math.random(50, 70)
                            });
                            table.insert(u11, v.Parent.Parent);
                        end;

                        local v14 = v.Parent:FindFirstChildOfClass("Humanoid");
                        local v15 = v.Parent:FindFirstChildOfClass("ForceField");

                        if v14 and (v14.Name ~= "FakeHumanoid" and not (v15 or (table.find(v13, v14.Parent) or (v14 == u2.Humanoid or table.find(u10, v14.Parent))))) then
                            table.insert(v13, v14.Parent);
                            table.insert(u10, v14.Parent);
                        end;
                    end;

                    return v13;
                end;

                local v17 = tick();

                while task.wait() and (Part and (Part.Parent and (Accessory and (Accessory.Parent and tick() - v17 <= 1)))) do
                    local v18 = v16();

                    if v18 then
                        for _, v in pairs(v18) do
                            local Humanoid = v:FindFirstChild("Humanoid");
                            local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

                            if Humanoid.Health <= 0 then
                                v:SetAttribute("LimbsExploded", true);
                                local v19 = v;
                                local v20 = {};

                                for _, descendant in pairs(v:GetDescendants()) do
                                    if descendant:IsA("Accessory") and descendant.Parent:IsA("Part") then
                                        local Handle = descendant:FindFirstChild("Handle");

                                        if Handle then
                                            v20[Handle] = v19.Head.CFrame:toObjectSpace(Handle.CFrame);
                                        end;
                                    end;
                                end;

                                shared.sfx({
                                    SoundId = "rbxassetid://74053599625174",
                                    Volume = 5,
                                    CFrame = HumanoidRootPart.CFrame
                                }):Play();

                                if shared.p(v19) then
                                    game.ReplicatedStorage.Replication:FireClient(shared.p(v19), {
                                        Effect = "Camshake",
                                        Intensity = 5,
                                        Last = 0.15
                                    });
                                end;

                                for _, descendant in pairs(v19:GetDescendants()) do
                                    if descendant:IsA("BallSocketConstraint") or descendant:IsA("Weld") then
                                        descendant:Destroy();
                                    end;
                                end;

                                for i, v2 in pairs(v20) do
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = v19.Head;
                                    Weld.Part1 = i;
                                    Weld.C0 = v2;
                                    Weld.Parent = i;
                                end;

                                for _, child in pairs(v19:GetChildren()) do
                                    if child:IsA("Part") then
                                        local BodyVelocity = Instance.new("BodyVelocity");
                                        BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                        local v21 = rnum(-25, 25);
                                        local v22 = rnum(3, 10) * 5;
                                        BodyVelocity.Velocity = Vector3.new(v21, v22, rnum(-25, 25));
                                        BodyVelocity.Parent = child;
                                        game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                                        task.delay(0.25, function() -- Line: 159
                                            -- upvalues: child (copy), ray (ref)
                                            if child.Name:find("Head") or (child.Name:find("Leg") or (child.Name:find("Arm") or child.Name == "Torso")) then
                                                local v23 = tick();

                                                repeat
                                                    task.wait();
                                                until tick() - v23 > 5 or ray({
                                                    dir = Vector3.new(0, -2, 0),
                                                    orig = child.Position
                                                });

                                                if tick() - v23 > 5 then
                                                    return;
                                                end;

                                                child.Velocity = Vector3.new();
                                                shared.sfx({
                                                    Volume = 0.9,
                                                    SoundId = ({ "rbxassetid://11714811219", "rbxassetid://11714811286", "rbxassetid://11714811320" })[math.random(1, 3)],
                                                    Parent = child
                                                }):Play();
                                            end;
                                        end);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end);
            table.insert(p9, u24);
            task.delay(4, function() -- Line: 190
                -- upvalues: u24 (ref)
                if u24 then
                    return u24:Disconnect();
                end;
            end);
        end
    };

    return u8;
end;