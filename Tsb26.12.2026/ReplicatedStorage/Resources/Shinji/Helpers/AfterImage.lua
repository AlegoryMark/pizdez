-- ModuleScript: AfterImage
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/AfterImage

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
game:GetService("Players");
local HighQualityAccessories = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("HighQualityAccessories"));
local Thrown = workspace:WaitForChild("Thrown");
local Parts = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Caches")).Parts;
local u1 = {
    Rate = 0.05,
    FadeTime = 0.4,
    Color = nil,
    Transparency = 0.4,
    Highlight = false,
    HighlightOutlineTransparency = 0,
    HighlightFillTransparency = 1,
    DistortionStyle = nil,
    DistortionReflectance = 0.3,
    Distortion = false,
    DistortionTransparency = 2.5,
    DistortionHighlightFillTransparency = 0.98,
    DistortionHighlightOutlineTransparency = 1,
    Jitter = false,
    JitterDuration = 0.15,
    JitterAmplitude = 0.25,
    JitterFrequency = 45,
    JitterRotation = 6,
    HighlightColor = Color3.fromRGB(255, 255, 255),
    HighlightOutlineColor = Color3.fromRGB(255, 255, 255),
    DistortionHighlightFill = Color3.fromRGB(255, 255, 255),
    DistortionHighlightDepthMode = Enum.HighlightDepthMode.Occluded
};
local u2 = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers").PartCache).new(600);
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = {};

local function cloneCharacterSnapshot(p7: userdata, p8: userdata) -- Line: 45
    -- upvalues: u2 (copy), HighQualityAccessories (copy), Thrown (copy), TweenService (copy)
    if not (p7 and (p7.Parent and p7:FindFirstChild("HumanoidRootPart"))) then
        return;
    end;

    local Model = Instance.new("Model");
    local v9 = p8.DistortionStyle == "glass";
    local Part = u2:GetPart();
    Part.Size = Vector3.new(0, 0, 0);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.EnableFluidForces = false;
    Part.CFrame = p7.HumanoidRootPart.CFrame;
    Part.Parent = Model;
    Model.PrimaryPart = Part;

    for _, child in ipairs(p7:GetChildren()) do
        if child:IsA("BasePart") and (child.Name == "Right Arm" or (child.Name == "Left Arm" or (child.Name == "Right Leg" or (child.Name == "Left Leg" or (child.Name == "Torso" or child.Name == "Head"))))) then
            local Part2 = u2:GetPart();
            local v10 = child:FindFirstChildOfClass("SpecialMesh");

            if v10 and v10.Parent then
                v10:Clone().Parent = Part2;
            end;

            Part2.Size = child.Size;
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.EnableFluidForces = false;
            Part2.CFrame = child.CFrame;

            if child.Name == "Head" then
                Part2.Name = "Head";
            end;

            if v9 then
                Part2.Material = Enum.Material.Glass;
                Part2.Reflectance = p8.DistortionReflectance;
                Part2.Color = p8.Color or child.Color;
                Part2.Transparency = 0;
            elseif p8.DistortionStyle == "forcefield" then
                Part2.Material = Enum.Material.ForceField;
                Part2.Color = p8.Color or child.Color;
                Part2.Transparency = p8.Transparency;
            else
                Part2.Material = Enum.Material.Neon;
                Part2.Color = p8.Color or child.Color;
                Part2.Transparency = p8.Transparency;
            end;

            Part2.Parent = Model;
        end;
    end;

    local v11 = p7:FindFirstChild("FakeHead") or HighQualityAccessories.Snapshot(p7);

    if v11 and (v11:FindFirstChild("HeadClone") and Model:FindFirstChild("Head")) then
        local Head = Model.Head;
        local v12 = v11:Clone();

        for _, child in v12:GetChildren() do
            local AccessoryWeld = child:FindFirstChild("AccessoryWeld");

            if AccessoryWeld and AccessoryWeld.Parent then
                AccessoryWeld.Part1 = Head;
            end;
        end;

        v12.HeadClone.Part0 = Head;
        Head.Name = "Part";
        v12.Parent = Model;
    end;

    if next(Model:GetChildren()) then
        if p8.Highlight then
            local Highlight = Instance.new("Highlight");
            Highlight.FillColor = p8.HighlightColor;
            Highlight.OutlineColor = p8.HighlightOutlineColor;
            Highlight.OutlineTransparency = p8.HighlightOutlineTransparency;
            Highlight.FillTransparency = p8.HighlightFillTransparency;
            Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
            Highlight.Parent = Model;
        end;

        if p8.Distortion and v9 then
            local Highlight = Instance.new("Highlight");
            Highlight.FillColor = p8.DistortionHighlightFill;
            Highlight.FillTransparency = p8.DistortionHighlightFillTransparency;
            Highlight.OutlineTransparency = p8.DistortionHighlightOutlineTransparency;
            Highlight.DepthMode = p8.DistortionHighlightDepthMode;
            Highlight.Parent = Model;
        end;

        Model.Parent = Thrown;

        if v9 then
            local DistortionTransparency = p8.DistortionTransparency;

            for _, descendant in ipairs(Model:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Transparency ~= 1 then
                    TweenService:Create(descendant, TweenInfo.new(0.01), {
                        Transparency = DistortionTransparency
                    }):Play();
                end;
            end;
        end;

        return Model;
    end;

    Model:Destroy();
end;

local u13 = nil;

local function StartMasterLoop() -- Line: 162
    -- upvalues: u13 (ref), RunService (copy), u3 (copy), u5 (copy), u4 (copy), Parts (copy), u2 (copy), u6 (copy)
    if u13 then
        return;
    end;

    u13 = true;
    RunService:BindToRenderStep("AfterImages", Enum.RenderPriority.Character.Value + 1, function(p14) -- Line: 165
        -- upvalues: u3 (ref), u5 (ref), u4 (ref), Parts (ref), u2 (ref), u6 (ref), u13 (ref), RunService (ref)
        for i = #u3, 1, -1 do
            local v15 = u3[i];
            v15[1] = v15[1] + p14;
            local v16;

            if v15[1] >= v15[3] then
                table.remove(u3, i);
                v16 = i;
            else
                local v17 = v15[2];

                if v17 and v17.Parent then
                    v15[7] = v15[7] + p14;
                    local CFrame_identity = CFrame.identity;

                    if v15[7] >= v15[6] then
                        v15[7] = 0;
                        local v18 = 1 - v15[1] / v15[3];
                        local v19 = v15[4];
                        local v20 = v15[5];
                        local v21 = (math.random() - 0.5) * 2 * v19 * v18;
                        local v22 = (math.random() - 0.5) * 2 * v19 * v18;
                        local v23 = (math.random() - 0.5) * 2 * v19 * v18;
                        local v24 = (math.random() - 0.5) * 2 * v20 * v18;
                        local math_rad_ret = math.rad(v24);
                        local v25 = (math.random() - 0.5) * 2 * v20 * v18;
                        local math_rad_ret2 = math.rad(v25);
                        local v26 = (math.random() - 0.5) * 2 * v20 * v18;
                        local math_rad_ret3 = math.rad(v26);
                        CFrame_identity = CFrame.new(v21, v22, v23) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
                    end;

                    v17:PivotTo(v15[8] * CFrame_identity);
                    v16 = i;
                else
                    table.remove(u3, i);
                    v16 = i;
                end;
            end;
        end;

        for i = #u5, 1, -1 do
            local v27 = u5[i];
            local v28 = v27[1];
            local v29;

            if v28.Destroyed or v27[3] >= v27[2] then
                table.remove(u5, i);
                v29 = i;
            else
                v27[5] = v27[5] + p14;

                if v27[5] >= v27[4] then
                    v27[5] = 0;
                    v27[3] = v27[3] + 1;
                    v28:Emit();
                    v29 = i;
                else
                    v29 = i;
                end;
            end;
        end;

        for i = #u4, 1, -1 do
            local v30 = u4[i];
            local v31 = v30[1];
            local v32;

            if v31 and v31.Parent then
                if v30[2] >= v30[3] then
                    table.remove(u4, i);
                    v32 = i;

                    for _, child in v31:GetChildren() do
                        if child:IsA("BasePart") and child.Name ~= "FakeHead" then
                            local v33 = child;

                            for _, child2 in child:GetChildren() do
                                child2:Destroy();
                            end;

                            v33.Parent = Parts;
                            u2:ReturnPart(v33);
                        end;
                    end;

                    v31:Destroy();
                else
                    v30[2] = v30[2] + p14;
                    v32 = i;
                end;
            else
                table.remove(u4, i);
                v32 = i;
            end;
        end;

        for i = #u6, 1, -1 do
            local v34 = u6[i];
            local v35 = v34[1];
            local v36;

            if v35.Destroyed then
                table.remove(u6, i);
                v36 = i;
            else
                v34[3] = v34[3] + p14;

                if v34[3] >= v34[2] then
                    v35:Destroy();
                    table.remove(u6, i);
                    v36 = i;
                else
                    v36 = i;
                end;
            end;
        end;

        if #u3 == 0 and (#u4 == 0 and (#u5 == 0 and (#u6 == 0 and u13))) then
            RunService:UnbindFromRenderStep("AfterImages");
            u13 = nil;
        end;
    end);
end;

local function runJitter(p37: userdata, p38: userdata, p39: any) -- Line: 260
    -- upvalues: u3 (copy), u13 (ref), RunService (copy), u5 (copy), u4 (copy), Parts (copy), u2 (copy), u6 (copy)
    local math_max_ret = math.max(0, p38.JitterDuration or 0.15);
    local v40 = p38.JitterAmplitude or 0.25;
    local math_max_ret2 = math.max(1, p38.JitterFrequency or 45);
    table.insert(u3, {
        0,
        p37,
        math_max_ret,
        v40,
        p38.JitterRotation or 6,
        1 / math_max_ret2,
        (1 / 0),
        p37.PrimaryPart.CFrame
    });

    if u13 then
        return;
    end;

    u13 = true;
    RunService:BindToRenderStep("AfterImages", Enum.RenderPriority.Character.Value + 1, function(p41) -- Line: 165
        -- upvalues: u3 (ref), u5 (ref), u4 (ref), Parts (ref), u2 (ref), u6 (ref), u13 (ref), RunService (ref)
        for i = #u3, 1, -1 do
            local v42 = u3[i];
            v42[1] = v42[1] + p41;
            local v43;

            if v42[1] >= v42[3] then
                table.remove(u3, i);
                v43 = i;
            else
                local v44 = v42[2];

                if v44 and v44.Parent then
                    v42[7] = v42[7] + p41;
                    local CFrame_identity = CFrame.identity;

                    if v42[7] >= v42[6] then
                        v42[7] = 0;
                        local v45 = 1 - v42[1] / v42[3];
                        local v46 = v42[4];
                        local v47 = v42[5];
                        local v48 = (math.random() - 0.5) * 2 * v46 * v45;
                        local v49 = (math.random() - 0.5) * 2 * v46 * v45;
                        local v50 = (math.random() - 0.5) * 2 * v46 * v45;
                        local v51 = (math.random() - 0.5) * 2 * v47 * v45;
                        local math_rad_ret = math.rad(v51);
                        local v52 = (math.random() - 0.5) * 2 * v47 * v45;
                        local math_rad_ret2 = math.rad(v52);
                        local v53 = (math.random() - 0.5) * 2 * v47 * v45;
                        local math_rad_ret3 = math.rad(v53);
                        CFrame_identity = CFrame.new(v48, v49, v50) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
                    end;

                    v44:PivotTo(v42[8] * CFrame_identity);
                    v43 = i;
                else
                    table.remove(u3, i);
                    v43 = i;
                end;
            end;
        end;

        for i = #u5, 1, -1 do
            local v54 = u5[i];
            local v55 = v54[1];
            local v56;

            if v55.Destroyed or v54[3] >= v54[2] then
                table.remove(u5, i);
                v56 = i;
            else
                v54[5] = v54[5] + p41;

                if v54[5] >= v54[4] then
                    v54[5] = 0;
                    v54[3] = v54[3] + 1;
                    v55:Emit();
                    v56 = i;
                else
                    v56 = i;
                end;
            end;
        end;

        for i = #u4, 1, -1 do
            local v57 = u4[i];
            local v58 = v57[1];
            local v59;

            if v58 and v58.Parent then
                if v57[2] >= v57[3] then
                    table.remove(u4, i);
                    v59 = i;

                    for _, child in v58:GetChildren() do
                        if child:IsA("BasePart") and child.Name ~= "FakeHead" then
                            local v60 = child;

                            for _, child2 in child:GetChildren() do
                                child2:Destroy();
                            end;

                            v60.Parent = Parts;
                            u2:ReturnPart(v60);
                        end;
                    end;

                    v58:Destroy();
                else
                    v57[2] = v57[2] + p41;
                    v59 = i;
                end;
            else
                table.remove(u4, i);
                v59 = i;
            end;
        end;

        for i = #u6, 1, -1 do
            local v61 = u6[i];
            local v62 = v61[1];
            local v63;

            if v62.Destroyed then
                table.remove(u6, i);
                v63 = i;
            else
                v61[3] = v61[3] + p41;

                if v61[3] >= v61[2] then
                    v62:Destroy();
                    table.remove(u6, i);
                    v63 = i;
                else
                    v63 = i;
                end;
            end;
        end;

        if #u3 == 0 and (#u4 == 0 and (#u5 == 0 and (#u6 == 0 and u13))) then
            RunService:UnbindFromRenderStep("AfterImages");
            u13 = nil;
        end;
    end);
end;

local function fadeOutGhost(p64: userdata, p65: number, p66: string) -- Line: 283
    -- upvalues: TweenService (copy), u4 (copy)
    if not (p64 and p64.Parent) then
        return;
    end;

    local TweenInfo_new_ret = TweenInfo.new(p65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v67 = p66 == "glass";

    for _, descendant in ipairs(p64:GetDescendants()) do
        if descendant:IsA("BasePart") then
            if v67 then
                TweenService:Create(descendant, TweenInfo_new_ret, {
                    Reflectance = 0
                }):Play();
            else
                TweenService:Create(descendant, TweenInfo_new_ret, {
                    Transparency = 1
                }):Play();
            end;
        elseif descendant:IsA("Highlight") then
            TweenService:Create(descendant, TweenInfo_new_ret, {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
        end;
    end;

    table.insert(u4, { p64, 0, p65 });
end;

local u68 = {};
u68.__index = u68;

function u68.new(p69: userdata, p70: userdata?) -- Line: 317
    -- upvalues: u1 (copy), u68 (copy)
    if typeof(p69) == "Instance" and p69.Parent then
        local v71 = {};

        for i, v in pairs(u1) do
            v71[i] = v;
        end;

        if p70 then
            for i, v in pairs(p70) do
                v71[i] = v;
            end;
        end;

        local v72 = setmetatable({}, u68);
        v72._character = p69;
        v72._cfg = v71;
        v72._running = false;
        v72._conn = nil;
        v72._elapsed = 0;

        return v72;
    end;
end;

function u68.Configure(p73: table, p74: userdata) -- Line: 335
    for i, v in pairs(p74) do
        p73._cfg[i] = v;
    end;
end;

function u68.Emit(p75) -- Line: 341
    -- upvalues: cloneCharacterSnapshot (copy), runJitter (copy), fadeOutGhost (copy)
    if p75.Destroyed then
        return;
    end;

    local _cfg = p75._cfg;
    local v76 = cloneCharacterSnapshot(p75._character, _cfg);

    if v76 and v76.Parent then
        if _cfg.Jitter then
            runJitter(v76, _cfg);
        end;

        fadeOutGhost(v76, _cfg.FadeTime, _cfg.DistortionStyle);
    end;
end;

function u68.Burst(p77: table, p78: number, p79: number?) -- Line: 353
    -- upvalues: u5 (copy), u13 (ref), RunService (copy), u3 (copy), u4 (copy), Parts (copy), u2 (copy), u6 (copy)
    if p77.Destroyed then
        return;
    end;

    if p79 == nil or not p79 then
        p79 = p78 * p77._cfg.Rate;
    end;

    table.insert(u5, {
        p77,
        p78,
        0,
        p79 > 0 and (p79 / p78 or 0) or 0,
        (1 / 0)
    });

    if u13 then
        return;
    end;

    u13 = true;
    RunService:BindToRenderStep("AfterImages", Enum.RenderPriority.Character.Value + 1, function(p80) -- Line: 165
        -- upvalues: u3 (ref), u5 (ref), u4 (ref), Parts (ref), u2 (ref), u6 (ref), u13 (ref), RunService (ref)
        for i = #u3, 1, -1 do
            local v81 = u3[i];
            v81[1] = v81[1] + p80;
            local v82;

            if v81[1] >= v81[3] then
                table.remove(u3, i);
                v82 = i;
            else
                local v83 = v81[2];

                if v83 and v83.Parent then
                    v81[7] = v81[7] + p80;
                    local CFrame_identity = CFrame.identity;

                    if v81[7] >= v81[6] then
                        v81[7] = 0;
                        local v84 = 1 - v81[1] / v81[3];
                        local v85 = v81[4];
                        local v86 = v81[5];
                        local v87 = (math.random() - 0.5) * 2 * v85 * v84;
                        local v88 = (math.random() - 0.5) * 2 * v85 * v84;
                        local v89 = (math.random() - 0.5) * 2 * v85 * v84;
                        local v90 = (math.random() - 0.5) * 2 * v86 * v84;
                        local math_rad_ret = math.rad(v90);
                        local v91 = (math.random() - 0.5) * 2 * v86 * v84;
                        local math_rad_ret2 = math.rad(v91);
                        local v92 = (math.random() - 0.5) * 2 * v86 * v84;
                        local math_rad_ret3 = math.rad(v92);
                        CFrame_identity = CFrame.new(v87, v88, v89) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
                    end;

                    v83:PivotTo(v81[8] * CFrame_identity);
                    v82 = i;
                else
                    table.remove(u3, i);
                    v82 = i;
                end;
            end;
        end;

        for i = #u5, 1, -1 do
            local v93 = u5[i];
            local v94 = v93[1];
            local v95;

            if v94.Destroyed or v93[3] >= v93[2] then
                table.remove(u5, i);
                v95 = i;
            else
                v93[5] = v93[5] + p80;

                if v93[5] >= v93[4] then
                    v93[5] = 0;
                    v93[3] = v93[3] + 1;
                    v94:Emit();
                    v95 = i;
                else
                    v95 = i;
                end;
            end;
        end;

        for i = #u4, 1, -1 do
            local v96 = u4[i];
            local v97 = v96[1];
            local v98;

            if v97 and v97.Parent then
                if v96[2] >= v96[3] then
                    table.remove(u4, i);
                    v98 = i;

                    for _, child in v97:GetChildren() do
                        if child:IsA("BasePart") and child.Name ~= "FakeHead" then
                            local v99 = child;

                            for _, child2 in child:GetChildren() do
                                child2:Destroy();
                            end;

                            v99.Parent = Parts;
                            u2:ReturnPart(v99);
                        end;
                    end;

                    v97:Destroy();
                else
                    v96[2] = v96[2] + p80;
                    v98 = i;
                end;
            else
                table.remove(u4, i);
                v98 = i;
            end;
        end;

        for i = #u6, 1, -1 do
            local v100 = u6[i];
            local v101 = v100[1];
            local v102;

            if v101.Destroyed then
                table.remove(u6, i);
                v102 = i;
            else
                v100[3] = v100[3] + p80;

                if v100[3] >= v100[2] then
                    v101:Destroy();
                    table.remove(u6, i);
                    v102 = i;
                else
                    v102 = i;
                end;
            end;
        end;

        if #u3 == 0 and (#u4 == 0 and (#u5 == 0 and (#u6 == 0 and u13))) then
            RunService:UnbindFromRenderStep("AfterImages");
            u13 = nil;
        end;
    end);
end;

function u68.Destroy(p103: table, p104: number) -- Line: 364
    -- upvalues: u6 (copy), u13 (ref), RunService (copy), u3 (copy), u5 (copy), u4 (copy), Parts (copy), u2 (copy)
    if p103.Destroyed then
        return;
    end;

    if typeof(p104) ~= "number" then
        table.clear(p103);
        p103.Destroyed = true;

        return;
    end;

    table.insert(u6, { p103, p104, 0 });

    if u13 then
        return;
    end;

    u13 = true;
    RunService:BindToRenderStep("AfterImages", Enum.RenderPriority.Character.Value + 1, function(p105) -- Line: 165
        -- upvalues: u3 (ref), u5 (ref), u4 (ref), Parts (ref), u2 (ref), u6 (ref), u13 (ref), RunService (ref)
        for i = #u3, 1, -1 do
            local v106 = u3[i];
            v106[1] = v106[1] + p105;
            local v107;

            if v106[1] >= v106[3] then
                table.remove(u3, i);
                v107 = i;
            else
                local v108 = v106[2];

                if v108 and v108.Parent then
                    v106[7] = v106[7] + p105;
                    local CFrame_identity = CFrame.identity;

                    if v106[7] >= v106[6] then
                        v106[7] = 0;
                        local v109 = 1 - v106[1] / v106[3];
                        local v110 = v106[4];
                        local v111 = v106[5];
                        local v112 = (math.random() - 0.5) * 2 * v110 * v109;
                        local v113 = (math.random() - 0.5) * 2 * v110 * v109;
                        local v114 = (math.random() - 0.5) * 2 * v110 * v109;
                        local v115 = (math.random() - 0.5) * 2 * v111 * v109;
                        local math_rad_ret = math.rad(v115);
                        local v116 = (math.random() - 0.5) * 2 * v111 * v109;
                        local math_rad_ret2 = math.rad(v116);
                        local v117 = (math.random() - 0.5) * 2 * v111 * v109;
                        local math_rad_ret3 = math.rad(v117);
                        CFrame_identity = CFrame.new(v112, v113, v114) * CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
                    end;

                    v108:PivotTo(v106[8] * CFrame_identity);
                    v107 = i;
                else
                    table.remove(u3, i);
                    v107 = i;
                end;
            end;
        end;

        for i = #u5, 1, -1 do
            local v118 = u5[i];
            local v119 = v118[1];
            local v120;

            if v119.Destroyed or v118[3] >= v118[2] then
                table.remove(u5, i);
                v120 = i;
            else
                v118[5] = v118[5] + p105;

                if v118[5] >= v118[4] then
                    v118[5] = 0;
                    v118[3] = v118[3] + 1;
                    v119:Emit();
                    v120 = i;
                else
                    v120 = i;
                end;
            end;
        end;

        for i = #u4, 1, -1 do
            local v121 = u4[i];
            local v122 = v121[1];
            local v123;

            if v122 and v122.Parent then
                if v121[2] >= v121[3] then
                    table.remove(u4, i);
                    v123 = i;

                    for _, child in v122:GetChildren() do
                        if child:IsA("BasePart") and child.Name ~= "FakeHead" then
                            local v124 = child;

                            for _, child2 in child:GetChildren() do
                                child2:Destroy();
                            end;

                            v124.Parent = Parts;
                            u2:ReturnPart(v124);
                        end;
                    end;

                    v122:Destroy();
                else
                    v121[2] = v121[2] + p105;
                    v123 = i;
                end;
            else
                table.remove(u4, i);
                v123 = i;
            end;
        end;

        for i = #u6, 1, -1 do
            local v125 = u6[i];
            local v126 = v125[1];
            local v127;

            if v126.Destroyed then
                table.remove(u6, i);
                v127 = i;
            else
                v125[3] = v125[3] + p105;

                if v125[3] >= v125[2] then
                    v126:Destroy();
                    table.remove(u6, i);
                    v127 = i;
                else
                    v127 = i;
                end;
            end;
        end;

        if #u3 == 0 and (#u4 == 0 and (#u5 == 0 and (#u6 == 0 and u13))) then
            RunService:UnbindFromRenderStep("AfterImages");
            u13 = nil;
        end;
    end);
end;

return u68;