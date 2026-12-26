-- ModuleScript: The Fastest
-- Path: ReplicatedStorage/Emotes/VFX/Defs/The Fastest

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local Debris = game:GetService("Debris");
    local u2 = {
        SlowMo = 2.2,
        Resume = 3.783
    };
    local u3 = {
        Wallywest4 = {
            From = "SlowMo",
            To = "Resume"
        }
    };

    local function play(p4, p5) -- Line: 12
        -- upvalues: TweenService (copy)
        for _, descendant in p4:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local v6 = descendant:GetAttribute("EmitDuration") or 0;

                if v6 > 0 and p5 then
                    if shared.vfxrate then
                        shared.vfxrate(descendant);
                    end;

                    local Rate = descendant.Rate;
                    descendant.Enabled = true;
                    local v7 = TweenService:Create(descendant, TweenInfo.new(p5, Enum.EasingStyle.Linear), {
                        Rate = 0
                    });
                    v7.Completed:Once(function() -- Line: 23
                        -- upvalues: descendant (copy), Rate (copy)
                        if descendant.Parent then
                            descendant.Enabled = false;
                            descendant.Rate = Rate;
                        end;
                    end);
                    v7:Play();
                elseif v6 > 0 then
                    if shared.vfxrate then
                        shared.vfxrate(descendant);
                    end;

                    descendant.Enabled = true;
                    task.delay(v6, function() -- Line: 35
                        -- upvalues: descendant (copy)
                        if descendant.Parent then
                            descendant.Enabled = false;
                        end;
                    end);
                else
                    local v8 = descendant:GetAttribute("EmitCount") or 1;

                    if shared.smartEmit then
                        shared.smartEmit(descendant, v8);
                    else
                        descendant:Emit(v8);
                    end;
                end;
            end;
        end;
    end;

    local function lightWindow(u9, u10, p11) -- Line: 52
        -- upvalues: TweenService (copy)
        u9.Brightness = u10;
        u9.Enabled = true;
        local v12 = TweenService:Create(u9, TweenInfo.new(p11, Enum.EasingStyle.Linear), {
            Brightness = 0
        });
        v12.Completed:Once(function() -- Line: 56
            -- upvalues: u9 (copy), u10 (copy)
            u9.Enabled = false;
            u9.Brightness = u10;
        end);
        v12:Play();
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p13) -- Line: 65, Name: StartupFunction
            -- upvalues: script (copy), u3 (copy), u2 (copy), play (copy), lightWindow (copy), Debris (copy), RunService (copy)
            local Char = p13.Char;
            local Bind = p13.Bind;
            local RealAnim = p13.RealAnim;
            local u14;

            if Char then
                u14 = Char:FindFirstChild("HumanoidRootPart");
            else
                u14 = Char;
            end;

            if not (u14 and (Bind and (RealAnim and Bind:IsDescendantOf(game)))) then
                return;
            end;

            local v15 = script.RealAssets["The Fastest"];
            local Model = Instance.new("Model");
            Model.Name = "TheFastest_" .. Char.Name;
            local u16 = {};

            local function place(p17) -- Line: 77
                -- upvalues: u14 (copy), Model (copy), u16 (copy)
                local v18 = p17:GetAttribute("Offset") or CFrame.identity;
                local v19 = p17:Clone();
                v19.Anchored = false;
                v19.CFrame = u14.CFrame * v18;
                local Weld = Instance.new("Weld");
                Weld.Part0 = u14;
                Weld.Part1 = v19;
                Weld.C0 = v18;
                Weld.Parent = v19;
                v19.Parent = Model;

                for _, descendant in v19:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        table.insert(u16, descendant);
                    end;
                end;

                return v19;
            end;

            place(v15.Wallywest1);
            local u20 = {};
            local u21 = {};

            for _, child in v15.Wa2:GetChildren() do
                if child:IsA("BasePart") then
                    local u22 = place(child);
                    local v23 = u3[child.Name];
                    local v24 = tonumber(string.match(child.Name, "^Wallywest([%d%.]+)"));

                    if v23 then
                        local u25 = u2[v23.From];
                        local u26 = u2[v23.To];
                        table.insert(u20, { u25, function() -- Line: 103
                                -- upvalues: play (ref), u22 (copy), u26 (copy), u25 (copy)
                                play(u22, u26 - u25);
                            end });
                    elseif v24 then
                        table.insert(u20, { v24, function() -- Line: 107
                                -- upvalues: play (ref), u22 (copy)
                                play(u22);
                            end });
                    end;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.Name = "TheFastestLights";

            for _, child in v15.Lights:GetChildren() do
                child:Clone().Parent = Attachment;
            end;

            Attachment.Parent = Char:FindFirstChild("Torso") or u14;
            table.insert(u21, Attachment);
            local SlowMo = Attachment:FindFirstChild("SlowMo");

            if SlowMo then
                local Brightness = SlowMo.Brightness;
                SlowMo.Enabled = false;
                table.insert(u20, { 2.2, function() -- Line: 126
                        -- upvalues: lightWindow (ref), SlowMo (copy), Brightness (copy)
                        lightWindow(SlowMo, Brightness, 1.5829999999999997);
                    end });
            end;

            for _, child in v15.Aura:GetChildren() do
                local v27 = child:IsA("Folder") and Char:FindFirstChild(child.Name);

                if v27 then
                    for _, child2 in child:GetChildren() do
                        local v28 = child2:Clone();
                        v28.Parent = v27;
                        table.insert(u21, v28);

                        if v28:IsA("ParticleEmitter") then
                            table.insert(u16, v28);
                        end;

                        for _, descendant in v28:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                table.insert(u16, descendant);
                            end;
                        end;
                    end;
                end;
            end;

            local v29 = v15.Aura:FindFirstChildOfClass("Highlight");

            if v29 then
                local v30 = v29:Clone();
                v30.Parent = Char;
                table.insert(u21, v30);
            end;

            Model.Parent = workspace.Thrown;
            local u31 = nil;
            local u32 = nil;

            local function stop() -- Line: 157
                -- upvalues: u31 (ref), u16 (copy), Model (copy), u21 (copy), Debris (ref)
                u31:Disconnect();
                local v33 = 0;

                for _, v in u16 do
                    if v.Parent then
                        v.Enabled = false;
                        v33 = math.max(v33, v.Lifetime.Max);
                    end;
                end;

                local math_min_ret = math.min(v33, 3);

                for _, v in { Model, table.unpack(u21) } do
                    local v34 = v;

                    for _, descendant in v:GetDescendants() do
                        if descendant:IsA("Light") then
                            descendant.Enabled = false;
                        end;
                    end;

                    if v34:IsA("Light") or v34:IsA("Highlight") then
                        v34:Destroy();
                    else
                        Debris:AddItem(v34, math_min_ret);
                    end;
                end;
            end;

            u31 = RunService.RenderStepped:Connect(function() -- Line: 181
                -- upvalues: Bind (copy), Char (copy), stop (copy), RealAnim (copy), u20 (copy), u32 (ref)
                if not (Bind:IsDescendantOf(game) and Char.Parent) then
                    return stop();
                end;

                if not RealAnim.IsPlaying then
                    return;
                end;

                local TimePosition = RealAnim.TimePosition;

                for _, v in u20 do
                    local v35 = v[1];
                    local v36;

                    if u32 then
                        if u32 <= TimePosition then
                            if u32 < v35 then
                                v36 = v35 <= TimePosition;
                            else
                                v36 = false;
                            end;
                        else
                            v36 = u32 < v35 and true or v35 <= TimePosition;
                        end;
                    elseif v35 <= TimePosition then
                        v36 = TimePosition - 0.25 < v35;
                    else
                        v36 = false;
                    end;

                    if v36 then
                        v[2]();
                    end;
                end;

                u32 = TimePosition;
            end);
        end
    };
end;