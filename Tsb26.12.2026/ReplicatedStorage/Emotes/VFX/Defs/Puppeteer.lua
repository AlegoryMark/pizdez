-- ModuleScript: Puppeteer
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Puppeteer

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local CollectionService = game:GetService("CollectionService");
    local SoundService = game:GetService("SoundService");
    local Puppeteer = script.RealAssets.Puppeteer;

    local function ease(p2, p3) -- Line: 36
        -- upvalues: TweenService (copy)
        return TweenService:GetValue(math.clamp(p2, 0, 1), p3, Enum.EasingDirection.Out);
    end;

    local function yawOf(p4) -- Line: 40
        local LookVector = p4.LookVector;

        return math.atan2(-LookVector.X, -LookVector.Z);
    end;

    local function wrap(p5) -- Line: 45
        return (p5 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
    end;

    local u6 = setmetatable({}, {
        __mode = "k"
    });
    local u7 = setmetatable({}, {
        __mode = "k"
    });

    local function draw(u8) -- Line: 52
        -- upvalues: u6 (copy), Puppeteer (copy), SoundService (copy), RunService (copy), TweenService (copy), ease (copy)
        local Parent = u8.Parent;
        local u9;

        if Parent then
            u9 = Parent:FindFirstChildOfClass("Humanoid");
        else
            u9 = Parent;
        end;

        local u10;

        if Parent then
            u10 = Parent:FindFirstChild("HumanoidRootPart");
        else
            u10 = Parent;
        end;

        if u6[u8] or not (u9 and (u10 and (u8:GetAttribute("EmoteAura") and u9.Health > 0))) then
            return;
        end;

        u6[u8] = true;
        local Control = Puppeteer.Control;
        local u11 = Control:GetAttribute("Offset") or CFrame.new(0, 4, 0);
        local _, u12 = u11:ToOrientation();
        local u13 = Control:Clone();
        u13.Name = "Puppeteer_" .. Parent.Name;
        local u14 = {};

        for _, descendant in u13:GetDescendants() do
            if descendant:IsA("BasePart") then
                u14[descendant] = descendant.Transparency;
                descendant.Transparency = 1;
            end;
        end;

        local u15 = {};
        local u16 = {};

        for _, descendant in u13:GetDescendants() do
            local v17 = descendant:IsA("Attachment") and Parent:FindFirstChild(descendant:GetAttribute("Limb") or "");

            if v17 then
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "PuppeteerString";
                Attachment.Position = descendant:GetAttribute("LimbOffset") or Vector3.new(0, -0.8, 0.5);
                Attachment.Parent = v17;
                table.insert(u15, Attachment);
                local v18 = Puppeteer.String:Clone();
                v18.Attachment0 = descendant;
                v18.Attachment1 = Attachment;
                u16[v18] = v18.Transparency.Keypoints[1].Value;
                v18.Transparency = NumberSequence.new(1);
                v18.Parent = descendant.Parent;
            end;
        end;

        local u19 = 0;

        local function opacity(p20) -- Line: 90
            -- upvalues: u19 (ref), u14 (copy), u16 (copy)
            if p20 == u19 then
                return;
            end;

            u19 = p20;

            for i, v in u14 do
                i.Transparency = 1 - p20 * (1 - v);
            end;

            for i, v in u16 do
                i.Transparency = NumberSequence.new(1 - p20 * (1 - v));
            end;
        end;

        local u21 = Puppeteer.Sound:Clone();
        local Volume = u21.Volume;
        local u22 = 0;
        u21.Volume = 0;
        u21.SoundGroup = SoundService:FindFirstChild("Sounds");
        u21.Parent = u13:FindFirstChildWhichIsA("BasePart");
        local u23 = u9:FindFirstChildOfClass("Animator");
        local u24 = { tostring(93567750175564), (tostring(140409327160261)) };

        local function puppetTracks() -- Line: 110
            -- upvalues: u23 (copy), u24 (copy)
            local v25 = nil;
            local v26 = nil;

            for _, v in u23 and u23:GetPlayingAnimationTracks() or {} do
                local v27 = v.Animation and (v.Animation.AnimationId or "") or "";

                if v.WeightTarget > 0.05 then
                    if string.find(v27, u24[1], 1, true) then
                        v25 = v;
                    elseif string.find(v27, u24[2], 1, true) then
                        v26 = v;
                    end;
                end;
            end;

            return v25, v26;
        end;

        local function fadeSound(p28) -- Line: 124
            -- upvalues: puppetTracks (copy), Volume (copy), u22 (ref), Parent (copy), u21 (copy)
            local v29, v30 = puppetTracks();
            local v31 = (v29 or v30) and (Volume or 0) or 0;

            if u22 < v31 then
                local v32 = Parent:FindFirstChild("DoingEmote") and 0.6 or 3;
                u22 = math.min(v31, u22 + Volume / v32 * p28);
            else
                u22 = math.max(v31, u22 - Volume / 0.4 * p28);
            end;

            u21.Volume = u22;

            if u22 > 0 and not u21.IsPlaying then
                if u21.TimePosition > 0 then
                    u21:Resume();
                else
                    u21:Play();
                end;
            elseif u22 <= 0 and u21.IsPlaying then
                u21:Pause();
            end;

            if u22 > 0 and u21.TimeLength > 0 then
                local v33 = nil;

                if v29 and v29.Length > 0 then
                    v33 = v29.TimePosition / v29.Length * u21.TimeLength;
                elseif v30 and v30.Length > 0 then
                    v33 = u21.TimeLength - (v30.Length - v30.TimePosition);
                end;

                if v33 then
                    local v34 = v33 % u21.TimeLength;
                    local math_abs_ret = math.abs(u21.TimePosition - v34);

                    if math.min(math_abs_ret, u21.TimeLength - math_abs_ret) > 0.12 then
                        u21.TimePosition = v34;
                    end;
                end;
            end;
        end;

        local u35 = u8:GetAttribute("StartedAt") or workspace:GetServerTimeNow();

        local function spot() -- Line: 161
            -- upvalues: u10 (copy), u11 (copy), u12 (copy)
            local LookVector = u10.CFrame.LookVector;
            local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);

            return (CFrame.new(u10.Position) * CFrame.Angles(0, math_atan2_ret, 0) * u11).Position, math_atan2_ret + u12;
        end;

        local LookVector = u10.CFrame.LookVector;
        local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
        local Position = (CFrame.new(u10.Position) * CFrame.Angles(0, math_atan2_ret, 0) * u11).Position;
        local u36 = math_atan2_ret + u12;
        local u37 = Vector3.new(0, 0, 0);
        local u38 = 0;
        local u39 = nil;
        local u40 = 0;
        local u41 = 0;
        u13:PivotTo(CFrame.new(Position) * CFrame.Angles(0, u36, 0));
        u13.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local u42 = nil;
        u42 = RunService.RenderStepped:Connect(function(p43) -- Line: 172
            -- upvalues: u38 (ref), u39 (ref), u8 (copy), Parent (copy), u9 (copy), u10 (copy), u40 (ref), u19 (ref), u41 (ref), u22 (ref), u42 (ref), u13 (copy), u15 (copy), opacity (copy), u21 (copy), fadeSound (copy), u11 (copy), u12 (copy), Position (ref), u37 (ref), u36 (ref), u35 (copy), TweenService (ref), ease (ref)
            u38 = u38 + p43;

            if not (u39 or u8.Parent == Parent and (u8:GetAttribute("EmoteAura") and (u9.Health > 0 and (u10.Parent == Parent and Parent:IsDescendantOf(workspace))))) then
                u39 = u38;
                u40 = u19;
                u41 = u22;
            end;

            if u39 then
                local v44 = (u38 - u39) / 0.5;

                if v44 >= 1 then
                    u42:Disconnect();
                    u13:Destroy();

                    for _, v in u15 do
                        v:Destroy();
                    end;

                    return;
                end;

                opacity(u40 * (1 - v44));
                u21.Volume = u41 * (1 - v44);
                u13:PivotTo(u13:GetPivot() - Vector3.new(0, 2, 0) * p43);

                return;
            end;

            fadeSound(p43);
            local LookVector2 = u10.CFrame.LookVector;
            local math_atan2_ret2 = math.atan2(-LookVector2.X, -LookVector2.Z);
            local Position2 = (CFrame.new(u10.Position) * CFrame.Angles(0, math_atan2_ret2, 0) * u11).Position;
            local v45 = Position;
            local v46 = (Position2 - Position) * Vector3.new(1, 0, 1) * (1 - math.exp(-5 * p43));
            local v47 = Position.Y + (Position2.Y - Position.Y) * (1 - math.exp(-12 * p43));
            local v48 = Position.X + v46.X;
            local math_max_ret = math.max(v47, Position2.Y - 1);
            Position = Vector3.new(v48, math_max_ret, Position.Z + v46.Z);
            local v49 = Position - Position2;

            if v49.Magnitude > 40 then
                Position = Position2;
                u37 = Vector3.new(0, 0, 0);
            elseif v49.Magnitude > 6 then
                Position = Position2 + v49.Unit * 6;
                Position2 = v45;
            else
                Position2 = v45;
            end;

            if p43 > 0 then
                u37 = u37:Lerp((Position - Position2) / p43, 1 - math.exp(-10 * p43));
            end;

            u36 = u36 + ((math_atan2_ret2 + u12 - u36 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (1 - math.exp(-6 * p43));
            local v50 = workspace:GetServerTimeNow() - u35;
            local Back = Enum.EasingStyle.Back;
            local v51 = 2.6 * (1 - TweenService:GetValue(math.clamp(v50 / 1, 0, 1), Back, Enum.EasingDirection.Out));
            opacity(ease(v50 / 0.6, Enum.EasingStyle.Sine));
            local v52 = u37 * Vector3.new(1, 0, 1);
            local CFrame_identity = CFrame.identity;

            if v52.Magnitude > 0.05 then
                local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
                local v53 = (Vector3.new(0, 1, 0)):Cross(v52.Unit);
                local math_min_ret = math.min(v52.Magnitude * 1.2, 20);
                CFrame_identity = CFrame_fromAxisAngle(v53, -math.rad(math_min_ret));
            end;

            local v54 = math.sin(u38 * 2.2) * 0.15;
            local v55 = math.sin(u38 * 0.9) * 4;
            local math_rad_ret = math.rad(v55);
            u13:PivotTo(CFrame.new(Position + Vector3.new(0, v54 - v51, 0)) * CFrame_identity * CFrame.Angles(0, u36 + math_rad_ret, 0));
        end);
    end;

    local function standing(p56, p57, p58) -- Line: 226
        local v59;

        if p57.Health > 0 then
            v59 = not p57.Sit;

            if v59 then
                if p57.FloorMaterial == Enum.Material.Air or (p57.MoveDirection.Magnitude >= 0.05 or (p58.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude >= 2) then
                    v59 = false;
                else
                    v59 = not (p56:FindFirstChild("DoingEmote") or p56:FindFirstChild("Ragdoll")) and not p56:GetAttribute("InMech");
                end;
            end;
        else
            v59 = false;
        end;

        return v59;
    end;

    local function holdIdle(u60) -- Line: 232
        -- upvalues: u7 (copy), Players (copy), RunService (copy), standing (copy)
        local Parent = u60.Parent;

        if u7[u60] or not (Parent and (Parent == Players.LocalPlayer.Character and u60:GetAttribute("EmoteAura"))) then
            return;
        end;

        local u61 = Parent:FindFirstChildOfClass("Humanoid");
        local HumanoidRootPart = Parent:FindFirstChild("HumanoidRootPart");
        local v62;

        if u61 then
            v62 = u61:FindFirstChildOfClass("Animator");
        else
            v62 = u61;
        end;

        if not (v62 and HumanoidRootPart) then
            return;
        end;

        u7[u60] = true;
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. 93567750175564;
        local u63 = v62:LoadAnimation(Animation);
        u63.Looped = true;
        u63.Priority = Enum.AnimationPriority.Idle;
        local u64 = false;
        local u65 = nil;
        u65 = RunService.Heartbeat:Connect(function() -- Line: 252
            -- upvalues: u60 (copy), Parent (copy), u65 (ref), u63 (copy), standing (ref), u61 (copy), HumanoidRootPart (copy), u64 (ref)
            if u60.Parent == Parent and (u60:GetAttribute("EmoteAura") and Parent:IsDescendantOf(workspace)) then
                local v66 = standing(Parent, u61, HumanoidRootPart);

                if v66 and (u64 and not u63.IsPlaying) then
                    u64 = false;
                end;

                if v66 ~= u64 then
                    u64 = v66;

                    if v66 then
                        u63:Play(0.25);

                        return;
                    end;

                    u63:Stop(0.15);
                end;

                return;
            end;

            u65:Disconnect();
            u63:Stop(0.15);
            task.delay(0.15, function() -- Line: 256
                -- upvalues: u63 (ref)
                u63:Destroy();
            end);
        end);
    end;

    local u67 = false;

    local function watch() -- Line: 277
        -- upvalues: u67 (ref), RunService (copy), draw (copy), holdIdle (copy), CollectionService (copy)
        if u67 or not RunService:IsClient() then
            return;
        end;

        u67 = true;

        local function bind(p68) -- Line: 282
            -- upvalues: draw (ref), holdIdle (ref)
            task.spawn(draw, p68);
            task.spawn(holdIdle, p68);
        end;

        CollectionService:GetInstanceAddedSignal("PuppeteerControl"):Connect(bind);

        for _, v in CollectionService:GetTagged("PuppeteerControl") do
            task.spawn(draw, v);
            task.spawn(holdIdle, v);
        end;
    end;

    return {
        CanRotate = true,
        Watch = watch,

        StartupFunction = function(p69) -- Line: 295, Name: StartupFunction
            -- upvalues: watch (copy), Players (copy), RunService (copy)
            watch();
            local Char = p69.Char;
            local Bind = p69.Bind;

            if not (Char and (Bind and Char == Players.LocalPlayer.Character)) then
                return;
            end;

            local u70 = Char:FindFirstChildOfClass("Humanoid");

            if not u70 then
                return;
            end;

            local u71 = nil;
            u71 = RunService.Heartbeat:Connect(function() -- Line: 306
                -- upvalues: Bind (copy), u70 (copy), u71 (ref), Char (copy)
                if Bind:IsDescendantOf(game) and u70.Health > 0 then
                    if Bind:GetAttribute("IdleAt") and (u70.MoveDirection.Magnitude > 0.1 or u70.Jump) then
                        u71:Disconnect();
                        local Communicate = Char:FindFirstChild("Communicate");

                        if Communicate then
                            Communicate:FireServer({
                                Goal = "CancelEmote"
                            });
                        end;
                    end;

                    return;
                end;

                u71:Disconnect();
            end);
        end
    };
end;