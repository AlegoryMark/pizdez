-- ModuleScript: Stick Poke
-- Path: ReplicatedStorage/Emotes/Defs/Stick Poke

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, u4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 114449648048489,
        AnimationTwo = 107359467955510,
        Looped = true,
        Stun = "Freeze",
        HideWeapon = true,
        Infinite = true,
        Tag = "StickPokePair",
        Dual = {
            DoBoth = false,
            AllowDead = false,
            SeparateAnimations = true,
            NoRotate = (1 / 0),

            Callback = function(u8, u9, p10) -- Line: 17, Name: Callback
                -- upvalues: props (copy)
                if p10.done then
                    return;
                end;

                p10.done = true;

                local function track(p11, p12) -- Line: 23
                    local v13 = p11:FindFirstChildOfClass("Humanoid");

                    for _, v in ipairs(v13 and v13:GetPlayingAnimationTracks() or {}) do
                        if v.Animation.AnimationId == "rbxassetid://" .. p12 then
                            return v;
                        end;
                    end;
                end;

                local u14 = track(u9, 114449648048489);
                local v15 = track(u8, 107359467955510);
                local DoingEmote = u9:FindFirstChild("DoingEmote");

                if not (u14 and (v15 and (DoingEmote and not DoingEmote:GetAttribute("StickPokePaired")))) then
                    return;
                end;

                DoingEmote:SetAttribute("StickPokePaired", true);
                local StickPoke = props.StickPoke;
                local u16 = {};
                local u17 = {};
                local u18 = {};
                local CFrame = u8.HumanoidRootPart.CFrame;
                local u19 = false;
                local u20 = nil;
                u14:AdjustSpeed(0);
                v15:AdjustSpeed(0);

                local function finish() -- Line: 46
                    -- upvalues: u19 (ref), u16 (copy), u20 (ref), u9 (copy), u8 (copy), u17 (copy), CFrame (copy), u18 (copy)
                    if u19 then
                        return;
                    end;

                    u19 = true;

                    for _, v in ipairs(u16) do
                        v:Disconnect();
                    end;

                    if u20 then
                        u20:Destroy();
                    end;

                    for _, v in ipairs({ u9, u8 }) do
                        if v.Parent then
                            shared.cfolder({
                                Name = "CancelEmote",
                                Parent = v
                            }, 0.1);
                        end;
                    end;

                    for _, v in ipairs(u17) do
                        v:Destroy();
                    end;

                    local HumanoidRootPart = u8:FindFirstChild("HumanoidRootPart");

                    if HumanoidRootPart and u8.Parent then
                        HumanoidRootPart.CFrame = CFrame;
                    end;

                    for i, v in pairs(u18) do
                        if i.Parent then
                            i.CollisionGroup = v.group;

                            if v.anchored ~= nil then
                                i.Anchored = v.anchored;
                            end;
                        end;
                    end;
                end;

                for _, v in ipairs({ u9, u8 }) do
                    local HumanoidRootPart = v.HumanoidRootPart;
                    local DoingEmote2 = v:FindFirstChild("DoingEmote");

                    if not DoingEmote2 then
                        finish();

                        return;
                    end;

                    local u21 = v;

                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            u18[descendant] = {
                                group = descendant.CollisionGroup
                            };

                            if descendant == HumanoidRootPart then
                                u18[descendant].anchored = descendant.Anchored;
                            end;

                            descendant.CollisionGroup = "nocol";
                        end;
                    end;

                    table.insert(u17, shared.cfolder({
                        Name = "RootAnchor",
                        Parent = u21
                    }));
                    HumanoidRootPart.Anchored = true;
                    table.insert(u16, DoingEmote2.AncestryChanged:Connect(function() -- Line: 97
                        -- upvalues: DoingEmote2 (copy), u21 (copy), finish (copy)
                        if DoingEmote2.Parent ~= u21 then
                            finish();
                        end;
                    end));
                    table.insert(u16, u21.AncestryChanged:Connect(function() -- Line: 102
                        -- upvalues: u21 (copy), finish (copy)
                        if not u21:IsDescendantOf(workspace) then
                            finish();
                        end;
                    end));
                    table.insert(u16, u21.Humanoid.Died:Connect(finish));
                end;

                u8.HumanoidRootPart.CFrame = u9.HumanoidRootPart.CFrame * StickPoke:GetAttribute("PartnerOffset");
                u20 = StickPoke.LoopSound:Clone();
                u20:SetAttribute("EmoteProperty", true);
                u20.Parent = u9:FindFirstChild("Torso") or u9.HumanoidRootPart;
                table.insert(u16, u14.DidLoop:Connect(function() -- Line: 114
                    -- upvalues: u19 (ref), u20 (ref), u14 (copy)
                    if not u19 and u20.IsLoaded then
                        u20.TimePosition = u14.TimePosition;
                    end;
                end));
                u14.TimePosition = 0;
                v15.TimePosition = 0;
                u14:AdjustSpeed(1);
                v15:AdjustSpeed(1);
                u20:Play();
            end
        },

        Startup = function(p22, p23) -- Line: 125, Name: Startup
            -- upvalues: u4 (copy), props (copy), u2 (copy)
            p23.Priority = Enum.AnimationPriority.Action4;
            p23.Looped = true;

            if u4 then
                return;
            end;

            local StickPoke = props.StickPoke;
            local HumanoidRootPart = u2.HumanoidRootPart;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "StickPokeProps";
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory.Parent = u2;
            table.insert(p22, Accessory);
            local v24 = StickPoke.Prop:Clone();
            v24.Name = StickPoke:GetAttribute("PropName");
            v24.CFrame = HumanoidRootPart.CFrame * StickPoke:GetAttribute("PropOffset");
            v24.Anchored = false;
            v24.Massless = true;
            v24.CanCollide = false;
            v24.CanTouch = false;
            v24.CanQuery = false;
            v24.Parent = Accessory;
            local v25 = StickPoke.Joint:Clone();
            v25.Name = StickPoke.Joint:GetAttribute("MotorName");
            v25.Part0 = HumanoidRootPart;
            v25.Part1 = v24;
            v25:SetAttribute("EmoteProperty", true);
            v25.Parent = HumanoidRootPart;
            table.insert(p22, v25);
        end
    };
end;