-- ModuleScript: MeshEmit
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/MeshEmit

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Debris"));
local Thrown = workspace:WaitForChild("Thrown");
local CFrame_new = CFrame.new;
local CFrame_Angles = CFrame.Angles;
local math_rad = math.rad;
local math_random = math.random;
local TweenInfo_new = TweenInfo.new;
local Enum_EasingStyle = Enum.EasingStyle;
local Enum_EasingDirection = Enum.EasingDirection;
require(script.Types);

local function GetType(p2) -- Line: 21
    local Attribute = p2:GetAttribute("Type");

    return typeof(Attribute) ~= "string" and (p2.Start:IsA("Part") and p2.Start:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") or Attribute;
end;

local function GetPartType(p3: userdata) -- Line: 31
    return p3:IsA("Part") and p3:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh";
end;

local function RetrieveSettings(p4) -- Line: 39
    return p4:GetAttributes();
end;

local function GenerateInRange(p5) -- Line: 43
    -- upvalues: math_random (copy)
    return not p5 and 0 or math_random(p5.Min, p5.Max);
end;

local function RetrieveProperities(p6: userdata, p7: userdata) -- Line: 48
    local v8 = {};

    if (p7:IsA("Part") and p7:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") == "SpecialMesh" then
        local v9 = p7:FindFirstChildOfClass("SpecialMesh");

        if v9 then
            v8.Scale = v9.Scale;

            return v8;
        end;

        if p6.Size ~= p7.Size then
            v8.Size = p7.Size;
        end;

        if p6.Color ~= p7.Color then
            v8.Color = p7.Color;

            return v8;
        end;
    else
        if p6.Size ~= p7.Size then
            v8.Size = p7.Size;
        end;

        if p6.Color ~= p7.Color then
            v8.Color = p7.Color;
        end;
    end;

    return v8;
end;

local u10 = {};
local u11 = {};
local u12 = {};
local u13 = nil;

local function StartMasterLoop() -- Line: 79
    -- upvalues: u13 (ref), RunService (copy), u10 (copy), u11 (copy), CFrame_Angles (copy), math_rad (copy), u12 (copy)
    if u13 then
        return;
    end;

    u13 = true;
    RunService:BindToRenderStep("MeshEmit", Enum.RenderPriority.Character.Value + 1, function(p14) -- Line: 82
        -- upvalues: u10 (ref), u11 (ref), CFrame_Angles (ref), math_rad (ref), u12 (ref), u13 (ref), RunService (ref)
        for i = #u10, 1, -1 do
            local v15 = u10[i];
            local v16;

            if v15.Removed then
                table.remove(u10, i);
                v16 = i;
            else
                v15.Passed = v15.Passed + p14;

                if v15.Passed >= v15.Rate then
                    v15.Passed = 0;
                    v15.Emitter:Emit(v15.CFrame);
                end;

                v15.TimeLeft = v15.TimeLeft - p14;

                if v15.TimeLeft <= 0 then
                    v15.Emitter.RateAdd = nil;
                    table.remove(u10, i);
                    v16 = i;
                else
                    v16 = i;
                end;
            end;
        end;

        for i = #u11, 1, -1 do
            local v17 = u11[i];
            local v18;

            if v17.Part.Parent == nil then
                table.remove(u11, i);
                v18 = i;
            else
                local Part = v17.Part;
                Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v17.Speed), 0);
                v17.TimeLeft = v17.TimeLeft - p14;

                if v17.TimeLeft <= 0 then
                    table.remove(u11, i);
                    v18 = i;
                else
                    v18 = i;
                end;
            end;
        end;

        for i = #u12, 1, -1 do
            local v19 = u12[i];
            local math_round_ret = math.round(v19.Frame.Value);
            local v20;

            if #v19.Frames <= math_round_ret or v19.Decal.Parent == nil then
                table.remove(u12, i);
                v19.Frame:Destroy();
                v20 = i;
            else
                v19.Decal.ColorMap = v19.Frames[math_round_ret];
                v20 = i;
            end;
        end;

        if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and u13)) then
            RunService:UnbindFromRenderStep("MeshEmit");
            u13 = nil;
        end;
    end);
end;

function u1.new(p21) -- Line: 133
    -- upvalues: RetrieveProperities (copy), u1 (copy)
    local v22 = {
        Model = p21
    };
    local Attribute = p21:GetAttribute("Type");
    v22.Type = typeof(Attribute) ~= "string" and (p21.Start:IsA("Part") and p21.Start:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") or Attribute;
    v22.EndProperities = RetrieveProperities(p21.Start, p21.End);
    v22.Settings = p21:GetAttributes();

    return setmetatable(v22, u1);
end;

function u1.RandomizeSize(p23: table, p24: vector, p25: vector) -- Line: 142
    -- upvalues: CFrame_new (copy), math_random (copy)
    if p23.Type == "SpecialMesh" then
        p23.EndProperities.Scale = CFrame_new(math_random(p24.X, p25.X), math_random(p24.Y, p25.Y), math_random(p24.Z, p25.Z));

        return;
    end;

    p23.EndProperities.Size = CFrame_new(math_random(p24.X, p25.X), math_random(p24.Y, p25.Y), math_random(p24.Z, p25.Z));
end;

function u1.RotateMesh(p26: table, p27: userdata, p28: number, p29: number) -- Line: 150
    -- upvalues: u11 (copy), u13 (ref), RunService (copy), u10 (copy), CFrame_Angles (copy), math_rad (copy), u12 (copy)
    if p28 <= 0 then
        return;
    end;

    table.insert(u11, {
        Part = p27,
        Speed = p28,
        TimeLeft = p29
    });

    if u13 then
        return;
    end;

    u13 = true;
    RunService:BindToRenderStep("MeshEmit", Enum.RenderPriority.Character.Value + 1, function(p30) -- Line: 82
        -- upvalues: u10 (ref), u11 (ref), CFrame_Angles (ref), math_rad (ref), u12 (ref), u13 (ref), RunService (ref)
        for i = #u10, 1, -1 do
            local v31 = u10[i];
            local v32;

            if v31.Removed then
                table.remove(u10, i);
                v32 = i;
            else
                v31.Passed = v31.Passed + p30;

                if v31.Passed >= v31.Rate then
                    v31.Passed = 0;
                    v31.Emitter:Emit(v31.CFrame);
                end;

                v31.TimeLeft = v31.TimeLeft - p30;

                if v31.TimeLeft <= 0 then
                    v31.Emitter.RateAdd = nil;
                    table.remove(u10, i);
                    v32 = i;
                else
                    v32 = i;
                end;
            end;
        end;

        for i = #u11, 1, -1 do
            local v33 = u11[i];
            local v34;

            if v33.Part.Parent == nil then
                table.remove(u11, i);
                v34 = i;
            else
                local Part = v33.Part;
                Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v33.Speed), 0);
                v33.TimeLeft = v33.TimeLeft - p30;

                if v33.TimeLeft <= 0 then
                    table.remove(u11, i);
                    v34 = i;
                else
                    v34 = i;
                end;
            end;
        end;

        for i = #u12, 1, -1 do
            local v35 = u12[i];
            local math_round_ret = math.round(v35.Frame.Value);
            local v36;

            if #v35.Frames <= math_round_ret or v35.Decal.Parent == nil then
                table.remove(u12, i);
                v35.Frame:Destroy();
                v36 = i;
            else
                v35.Decal.ColorMap = v35.Frames[math_round_ret];
                v36 = i;
            end;
        end;

        if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and u13)) then
            RunService:UnbindFromRenderStep("MeshEmit");
            u13 = nil;
        end;
    end);
end;

function u1.PlayFlipbook(p37: table, p38: userdata) -- Line: 156
    -- upvalues: u12 (copy), TweenService (copy), TweenInfo_new (copy), u13 (ref), RunService (copy), u10 (copy), u11 (copy), CFrame_Angles (copy), math_rad (copy)
    local __Flipbook = p37.__Flipbook;

    if not __Flipbook then
        return;
    end;

    local v39 = p38:FindFirstChildOfClass("Decal") or p38:FindFirstChildOfClass("SurfaceAppearance");
    local v40 = Enum.EasingStyle[p37.Settings.EasingStyle];
    local v41 = Enum.EasingDirection[p37.Settings.EasingDirection];
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    table.insert(u12, {
        Decal = v39,
        Frame = NumberValue,
        Frames = __Flipbook
    });

    if p37.Settings.FlipbookRate then
        TweenService:Create(NumberValue, TweenInfo_new(1 / p37.Settings.FlipbookRate * #__Flipbook, 0, v41), {
            Value = #__Flipbook
        }):Play();
    else
        TweenService:Create(NumberValue, TweenInfo_new(p37.Settings.Lifetime, v40, v41), {
            Value = #__Flipbook
        }):Play();
    end;

    if u13 then
        return;
    end;

    u13 = true;
    RunService:BindToRenderStep("MeshEmit", Enum.RenderPriority.Character.Value + 1, function(p42) -- Line: 82
        -- upvalues: u10 (ref), u11 (ref), CFrame_Angles (ref), math_rad (ref), u12 (ref), u13 (ref), RunService (ref)
        for i = #u10, 1, -1 do
            local v43 = u10[i];
            local v44;

            if v43.Removed then
                table.remove(u10, i);
                v44 = i;
            else
                v43.Passed = v43.Passed + p42;

                if v43.Passed >= v43.Rate then
                    v43.Passed = 0;
                    v43.Emitter:Emit(v43.CFrame);
                end;

                v43.TimeLeft = v43.TimeLeft - p42;

                if v43.TimeLeft <= 0 then
                    v43.Emitter.RateAdd = nil;
                    table.remove(u10, i);
                    v44 = i;
                else
                    v44 = i;
                end;
            end;
        end;

        for i = #u11, 1, -1 do
            local v45 = u11[i];
            local v46;

            if v45.Part.Parent == nil then
                table.remove(u11, i);
                v46 = i;
            else
                local Part = v45.Part;
                Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v45.Speed), 0);
                v45.TimeLeft = v45.TimeLeft - p42;

                if v45.TimeLeft <= 0 then
                    table.remove(u11, i);
                    v46 = i;
                else
                    v46 = i;
                end;
            end;
        end;

        for i = #u12, 1, -1 do
            local v47 = u12[i];
            local math_round_ret = math.round(v47.Frame.Value);
            local v48;

            if #v47.Frames <= math_round_ret or v47.Decal.Parent == nil then
                table.remove(u12, i);
                v47.Frame:Destroy();
                v48 = i;
            else
                v47.Decal.ColorMap = v47.Frames[math_round_ret];
                v48 = i;
            end;
        end;

        if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and u13)) then
            RunService:UnbindFromRenderStep("MeshEmit");
            u13 = nil;
        end;
    end);
end;

function u1.Emit(p49, p50) -- Line: 178
    -- upvalues: Enum_EasingStyle (copy), Enum_EasingDirection (copy), math_random (copy), TweenInfo_new (copy), CFrame_new (copy), CFrame_Angles (copy), math_rad (copy), Thrown (copy), Debris (copy), TweenService (copy)
    local v51 = nil;

    if typeof(p50) ~= "CFrame" then
        if p50 == nil or p50.Parent == nil then
            p49:Destroy();

            return;
        end;

        if p49.Model:GetAttribute("FollowPart") then
            v51 = true;
        else
            p50 = p50.CFrame;
        end;
    end;

    local Lifetime = p49.Settings.Lifetime;
    local v52 = Enum_EasingStyle[p49.Settings.EasingStyle];
    local v53 = Enum_EasingDirection[p49.Settings.EasingDirection];
    local v54 = p49.Settings.Transparency or 1;
    local v55 = p49.Settings.StartTransparency or 1;
    local RotationX = p49.Settings.RotationX;
    local v56 = not RotationX and 0 or math_random(RotationX.Min, RotationX.Max);
    local RotationY = p49.Settings.RotationY;
    local v57 = not RotationY and 0 or math_random(RotationY.Min, RotationY.Max);
    local RotationZ = p49.Settings.RotationZ;
    local v58 = not RotationZ and 0 or math_random(RotationZ.Min, RotationZ.Max);
    local v59 = TweenInfo_new(Lifetime, v52, v53);
    local u60 = p49.Model.Start:Clone();
    local v61 = p49.Model:FindFirstChildOfClass("ModuleScript");

    if v61 then
        p49.__Flipbook = require(v61);
        p49:PlayFlipbook(u60);
    end;

    if v51 then
        u60.Anchored = false;
        u60.Massless = true;
        local Motor6D = Instance.new("Motor6D");
        Motor6D.C0 = CFrame_new(p49.Model:GetAttribute("Offset") or Vector3.new(0, 0, 0)) * CFrame_Angles(math_rad(v56), math_rad(v57), (math_rad(v58)));
        Motor6D.Part0 = p50;
        Motor6D.Part1 = u60;
        Motor6D.Parent = u60;
    else
        u60.CFrame = p50 * CFrame_new(p49.Model:GetAttribute("Offset") or Vector3.new(0, 0, 0)) * CFrame_Angles(math_rad(v56), math_rad(v57), (math_rad(v58)));
    end;

    u60.Parent = Thrown;
    Debris.AddItem(u60, Lifetime);
    local v62 = p49.Model.Start.CFrame:ToObjectSpace(p49.Model.End.CFrame);

    if p49.Settings.RotationSpeed then
        p49:RotateMesh(u60, p49.Settings.RotationSpeed, Lifetime);
    end;

    if p49.Type == "SpecialMesh" then
        local v63 = u60:FindFirstChildOfClass("SpecialMesh");
        local v64 = u60:FindFirstChildOfClass("Decal");

        if v64 then
            v64.Transparency = v55;
            TweenService:Create(v64, TweenInfo_new(Lifetime, Enum_EasingStyle[p49.Settings.TransparencyEasingStyle], Enum_EasingDirection[p49.Settings.TransparencyEasingDirection]), {
                Transparency = v54,
                Color3 = p49.Model.End:FindFirstChildOfClass("Decal").Color3
            }):Play();

            if v63 then
                TweenService:Create(v63, v59, p49.EndProperities):Play();
                TweenService:Create(u60, v59, {
                    CFrame = u60.CFrame * v62
                }):Play();

                return;
            end;

            if p49.Settings.Movement and not v51 then
                p49.EndProperities.CFrame = u60.CFrame * v62;
            end;

            TweenService:Create(u60, v59, p49.EndProperities):Play();

            if v51 then
                local Motor6D = u60.Motor6D;
                TweenService:Create(Motor6D, v59, {
                    C0 = Motor6D.C0 * v62
                }):Play();
                local u65 = nil;
                u65 = p50.AncestryChanged:Connect(function(p66, p67) -- Line: 247
                    -- upvalues: u65 (ref), u60 (copy), Motor6D (copy)
                    if p67 == nil then
                        if u65 ~= nil then
                            u65:Disconnect();
                        end;

                        u65 = nil;

                        if u60 ~= nil and u60.Parent ~= nil then
                            Motor6D:Destroy();
                            u60.Anchored = true;
                        end;
                    end;
                end);
                u60.Destroying:Once(function() -- Line: 259
                    -- upvalues: u65 (ref)
                    if u65 ~= nil then
                        u65:Disconnect();
                        u65 = nil;
                    end;
                end);
            end;
        end;
    else
        u60.Transparency = v55;
        local v68 = TweenInfo_new(Lifetime, Enum_EasingStyle[p49.Settings.TransparencyEasingStyle], Enum_EasingDirection[p49.Settings.TransparencyEasingDirection]);

        if p49.Settings.Movement then
            p49.EndProperities.CFrame = u60.CFrame * v62;
        end;

        TweenService:Create(u60, v68, {
            Transparency = v54
        }):Play();
        TweenService:Create(u60, v59, p49.EndProperities):Play();
    end;
end;

function u1.EmitRate(p69: table, p70: number, p71: number, p72: any) -- Line: 281
    -- upvalues: u10 (copy), u13 (ref), RunService (copy), u11 (copy), CFrame_Angles (copy), math_rad (copy), u12 (copy)
    local v73 = p70 / 60;
    local v74 = {
        Emitter = p69,
        Rate = v73,
        TimeLeft = p71,
        CFrame = p72,
        Passed = v73 + 1
    };
    p69.RateAdd = v74;
    table.insert(u10, v74);

    if u13 then
        return;
    end;

    u13 = true;
    RunService:BindToRenderStep("MeshEmit", Enum.RenderPriority.Character.Value + 1, function(p75) -- Line: 82
        -- upvalues: u10 (ref), u11 (ref), CFrame_Angles (ref), math_rad (ref), u12 (ref), u13 (ref), RunService (ref)
        for i = #u10, 1, -1 do
            local v76 = u10[i];
            local v77;

            if v76.Removed then
                table.remove(u10, i);
                v77 = i;
            else
                v76.Passed = v76.Passed + p75;

                if v76.Passed >= v76.Rate then
                    v76.Passed = 0;
                    v76.Emitter:Emit(v76.CFrame);
                end;

                v76.TimeLeft = v76.TimeLeft - p75;

                if v76.TimeLeft <= 0 then
                    v76.Emitter.RateAdd = nil;
                    table.remove(u10, i);
                    v77 = i;
                else
                    v77 = i;
                end;
            end;
        end;

        for i = #u11, 1, -1 do
            local v78 = u11[i];
            local v79;

            if v78.Part.Parent == nil then
                table.remove(u11, i);
                v79 = i;
            else
                local Part = v78.Part;
                Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v78.Speed), 0);
                v78.TimeLeft = v78.TimeLeft - p75;

                if v78.TimeLeft <= 0 then
                    table.remove(u11, i);
                    v79 = i;
                else
                    v79 = i;
                end;
            end;
        end;

        for i = #u12, 1, -1 do
            local v80 = u12[i];
            local math_round_ret = math.round(v80.Frame.Value);
            local v81;

            if #v80.Frames <= math_round_ret or v80.Decal.Parent == nil then
                table.remove(u12, i);
                v80.Frame:Destroy();
                v81 = i;
            else
                v80.Decal.ColorMap = v80.Frames[math_round_ret];
                v81 = i;
            end;
        end;

        if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and u13)) then
            RunService:UnbindFromRenderStep("MeshEmit");
            u13 = nil;
        end;
    end);
end;

function u1.Destroy(p82) -- Line: 289
    if p82.Destroyed then
        return;
    end;

    local RateAdd = p82.RateAdd;

    if RateAdd then
        RateAdd.Removed = true;
    end;

    table.clear(p82);
    p82.Destroyed = true;
end;

local BeamEmit = require(script.Parent:WaitForChild("BeamEmit"));

function u1.QuickEmit(p83: table, p84: userdata, p85: any) -- Line: 301
    -- upvalues: BeamEmit (copy), u1 (copy)
    if p84:FindFirstChildWhichIsA("Beam", true) then
        return BeamEmit(p84, {
            Properties = {
                Brightness = p84:GetAttribute("Brightness"),
                LightEmission = p84:GetAttribute("LightEmission", 1),
                TextureSpeed = p84:GetAttribute("TextureSpeed", 0.45),
                Width0 = p84:GetAttribute("Width0", 2)
            },
            RotationSpeed = p84:GetAttribute("RotationSpeed"),
            Rotation = p84:GetAttribute("Rotation"),
            Offset = p84:GetAttribute("FinalOffset"),
            Duration = p84:GetAttribute("Duration"),
            Easing = p84:GetAttribute("Easing"),
            EasingDirection = p84:GetAttribute("EasingDirection"),
            FollowPart = p84:GetAttribute("FollowPart")
        }, p85);
    end;

    if not p84:IsA("Model") then
        return;
    end;

    local v86 = u1.new(p84);
    local Attribute = p84:GetAttribute("Duration");
    local Attribute2 = p84:GetAttribute("Rate");

    if Attribute and Attribute2 then
        v86:EmitRate(Attribute2, Attribute, p85);

        return v86;
    end;

    v86:Emit(p85);
    v86:Destroy();
end;

function u1.GroupEmit(p87, p88, p89) -- Line: 334
    -- upvalues: u1 (copy)
    local v90 = {};
    local v91 = {};

    for _, v in p88 do
        local v92 = u1:QuickEmit(v, p89 or v.Start.CFrame);

        if typeof(v92) == "table" then
            table.insert(v90, v92);
        elseif typeof(v92) == "Instance" then
            table.insert(v91, v92);
        end;
    end;

    return v90, v91;
end;

return u1;