-- ModuleScript: KillHandoff
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KillHandoff

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");

local function launchVelocity(p1, p2, p3) -- Line: 3
    if p1 == "Frame Shatter" then
        return (p2.LookVector * Vector3.new(1, 0, 1)).Unit * 165 + Vector3.new(0, 120, 0);
    end;

    local v4 = p3 and Vector3.new(p3.X, 0, p3.Z) or Vector3.new(0, 0, 0);

    if v4.Magnitude < 10 then
        v4 = p2.LookVector * Vector3.new(1, 0, 1);
    end;

    return v4.Unit * (p1 == "Sky High Kick" and 130 or 150) + Vector3.new(0, p1 == "Sky High Kick" and 90 or 110, 0);
end;

return function(u5, u6, u7, p8, u9, u10) -- Line: 13, Name: prepareHandoff
    -- upvalues: Players (copy), launchVelocity (copy)
    local Model = Instance.new("Model");
    Model.Name = "ImportedKillHandoff";
    local u11 = {};
    local u12 = {};

    for _, descendant in ipairs(u5:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v13 = descendant:Clone();
            local v14 = descendant;

            for _, descendant2 in ipairs(v13:GetDescendants()) do
                if descendant2:IsA("LuaSourceContainer") or (descendant2:IsA("JointInstance") or (descendant2:IsA("Constraint") or (descendant2:IsA("Sound") or (descendant2:IsA("ParticleEmitter") or (descendant2:IsA("Beam") or descendant2:IsA("Trail")))))) then
                    descendant2:Destroy();
                end;
            end;

            for _, v in ipairs(game:GetService("CollectionService"):GetTags(v13)) do
                game:GetService("CollectionService"):RemoveTag(v13, v);
            end;

            v13.Anchored = true;
            v13.CanCollide = false;
            v13.CanTouch = false;
            v13.CanQuery = false;
            v13.CollisionGroup = "untouchable";
            v13.LocalTransparencyModifier = 0;

            if v14.Parent ~= u5 then
                v13.Name = "Piece";
            end;

            v13.Parent = Model;
            table.insert(u11, {
                source = v14,
                copy = v13
            });
        end;
    end;

    for _, child in ipairs(u5:GetChildren()) do
        if child:IsA("Shirt") or (child:IsA("Pants") or (child:IsA("BodyColors") or child:IsA("ShirtGraphic"))) then
            child:Clone().Parent = Model;
        end;
    end;

    local Humanoid = Instance.new("Humanoid");
    Humanoid.EvaluateStateMachine = false;
    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    Humanoid.RequiresNeck = false;
    Humanoid.BreakJointsOnDeath = false;
    local v15 = u5:FindFirstChildOfClass("Humanoid");

    if v15 then
        Humanoid.RigType = v15.RigType;
    end;

    Humanoid.Parent = Model;
    local Torso = u5:FindFirstChild("Torso");
    local u16 = 0;
    local u17 = 0;
    local u18 = 0;
    local u19 = nil;
    local u20 = nil;
    local u21 = false;
    local u22 = false;
    local u23 = nil;
    local u24 = nil;
    local u25 = nil;
    local u26 = false;
    local u27 = 0;
    local u28 = not u9 and Players.LocalPlayer.Character == p8;

    return function(p29, p30) -- Line: 63, Name: start
        -- upvalues: u22 (ref), u21 (ref), Torso (copy), u7 (ref), u23 (ref), u24 (ref), u9 (copy), launchVelocity (ref), u6 (copy), u25 (ref), u10 (copy), u11 (copy), u12 (copy), u19 (ref), Model (copy)
        if u22 or (u21 or not (Torso and Torso.Parent)) then
            return;
        end;

        u7 = p30 or u7;
        u21 = true;
        u23 = Torso.CFrame;
        u24 = u9 or launchVelocity(u6, u7, p29);
        u25 = u10 or u7:VectorToWorldSpace(Vector3.new(-16, 4, 2));

        for _, v in ipairs(u11) do
            v.relative = u23:ToObjectSpace(v.source.CFrame);
            v.copy.CFrame = v.source.CFrame;
            u12[v.source] = v.source.LocalTransparencyModifier;
            v.source.LocalTransparencyModifier = 1;
        end;

        u19 = Torso.Position;
        Model.Parent = workspace:FindFirstChild("Thrown") or workspace;
    end, function(p31) -- Line: 79, Name: update
        -- upvalues: u22 (ref), u21 (ref), u5 (copy), Torso (copy), u12 (copy), Model (copy), u16 (ref), u19 (ref), u17 (ref), u20 (ref), u28 (copy), u26 (ref), u9 (copy), u24 (ref), u23 (ref), u27 (ref), u18 (ref), u25 (ref), u11 (copy)
        if u22 then
            return true;
        end;

        if not u21 then
            return false;
        end;

        if u5.Parent and Torso.Parent then
            u16 = u16 + p31;

            if (Torso.Position - u19).Magnitude > 0.05 and (not u5.HumanoidRootPart.Anchored and u5:FindFirstChild("Ragdoll")) then
                u17 = u17 + 1;
                u20 = u16;
            end;

            u19 = Torso.Position;
            local v32;

            if u16 >= 0.06 and u17 >= 3 then
                v32 = u20;

                if v32 then
                    if u16 - u20 < 0.1 then
                        v32 = not u28 or u26;
                    else
                        v32 = false;
                    end;
                end;
            else
                v32 = false;
            end;

            local v33 = u16;
            local v34;

            if u9 then
                local Vector3_new_ret = Vector3.new(u24.X, 0, u24.Z);
                local v35 = Vector3_new_ret.Magnitude > 1 and (Torso.Position - u23.Position):Dot(Vector3_new_ret.Unit) / Vector3_new_ret.Magnitude or 0;

                if v35 > 0.02 then
                    u27 = u27 + p31 * math.clamp(1 - (u27 - v35) * 4, 0.25, 2);
                else
                    u27 = u27 + p31;
                end;

                v33 = u27;
                v34 = 1.2;

                if v35 > 0.02 then
                    v32 = math.abs(u27 - v35) < 0.015;
                else
                    v32 = false;
                end;
            else
                v34 = 0.8;
            end;

            if u18 > 0 or (v32 or v34 <= u16) then
                u18 = math.min(1, u18 + p31 / 0.12);
            end;

            local v36 = u25.Magnitude > 0 and CFrame.fromAxisAngle(u25.Unit, u25.Magnitude * v33) or CFrame.identity;
            local v37 = u23.Position + u24 * v33 - Vector3.new(0, workspace.Gravity * v33 * v33 / 2, 0);
            local v38 = CFrame.new(v37) * v36 * u23.Rotation;
            local v39 = u18 * u18 * (3 - u18 * 2);

            for _, v in ipairs(u11) do
                if v.source.Parent then
                    v.copy.CanCollide = false;
                    v.copy.CFrame = (v38 * v.relative):Lerp(v.source.CFrame, v39);
                    v.source.LocalTransparencyModifier = 1;
                end;
            end;

            local HumanoidRootPart = u5:FindFirstChild("HumanoidRootPart");
            local v40;

            if HumanoidRootPart then
                v40 = HumanoidRootPart:FindFirstChild("RootJoint");
            else
                v40 = HumanoidRootPart;
            end;

            local v41 = u28 and not u26;

            if v41 then
                if u18 == 0 then
                    local v42 = HumanoidRootPart and not HumanoidRootPart.Anchored;

                    if v42 then
                        if Torso.ReceiveAge == 0 then
                            local v43 = not u5:FindFirstChild("RootAnchor") and (HumanoidRootPart:FindFirstChild("RagdollRootWeld") and u5:FindFirstChild("Ragdoll"));

                            if v43 then
                                if v40 then
                                    v40 = not (v40.Enabled and v40.Part0);
                                end;
                            else
                                v40 = v43;
                            end;
                        else
                            v40 = false;
                        end;
                    else
                        v40 = v42;
                    end;
                else
                    v40 = false;
                end;
            else
                v40 = v41;
            end;

            if v40 then
                for _, child in ipairs(Torso:GetChildren()) do
                    if child:IsA("Motor6D") and (child.Enabled and child.Part0) then
                        v40 = false;
                    end;
                end;
            end;

            if v40 then
                u26 = true;
                local v44 = {};

                for _, v in ipairs(u11) do
                    v44[v.source] = v.copy.CFrame;
                end;

                local v45 = {};

                for _, v in ipairs({ "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do
                    local v46 = u5:FindFirstChild(v);
                    local v47 = v46 and v44[v46] and v46.AssemblyRootPart;

                    if v47 and not v45[v47] then
                        v45[v47] = true;
                        v46.CFrame = v44[v46];
                    end;
                end;

                for i in pairs(v45) do
                    i.AssemblyLinearVelocity = u24 - Vector3.new(0, workspace.Gravity * u16, 0);
                    i.AssemblyAngularVelocity = u25;
                end;

                u17 = 0;
                u20 = nil;
                u19 = Torso.Position;
            end;

            if u18 >= 1 and not u22 then
                u22 = true;

                for i, v in pairs(u12) do
                    if i.Parent then
                        i.LocalTransparencyModifier = v;
                    end;
                end;

                Model:Destroy();
            end;

            return u22;
        end;

        if u22 then
            return;
        end;

        u22 = true;

        for i, v in pairs(u12) do
            if i.Parent then
                i.LocalTransparencyModifier = v;
            end;
        end;

        Model:Destroy();
    end, function() -- Line: 57, Name: clear
        -- upvalues: u22 (ref), u12 (copy), Model (copy)
        if u22 then
            return;
        end;

        u22 = true;

        for i, v in pairs(u12) do
            if i.Parent then
                i.LocalTransparencyModifier = v;
            end;
        end;

        Model:Destroy();
    end;
end;