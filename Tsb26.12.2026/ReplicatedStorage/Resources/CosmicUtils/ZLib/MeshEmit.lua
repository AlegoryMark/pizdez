-- ModuleScript: MeshEmit
-- Path: ReplicatedStorage/Resources/CosmicUtils/ZLib/MeshEmit

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local game_Debris = game.Debris;
local u2 = workspace:FindFirstChild("VFX") or (workspace:FindFirstChild("Thrown") or workspace);
local CFrame_new = CFrame.new;
local CFrame_Angles = CFrame.Angles;
local math_rad = math.rad;
local math_random = math.random;
local TweenInfo_new = TweenInfo.new;
local Enum_EasingStyle = Enum.EasingStyle;
local Enum_EasingDirection = Enum.EasingDirection;
require(script.Types);

local function GetType(p3) -- Line: 21
    local Attribute = p3:GetAttribute("Type");

    return typeof(Attribute) ~= "string" and (p3.Start:IsA("Part") and p3.Start:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") or Attribute;
end;

local function GetPartType(p4: userdata) -- Line: 31
    return p4:IsA("Part") and p4:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh";
end;

local function RetrieveSettings(p5) -- Line: 39
    return p5:GetAttributes();
end;

local function GenerateInRange(p6) -- Line: 43
    -- upvalues: math_random (copy)
    return not p6 and 0 or math_random(p6.Min, p6.Max);
end;

local function RetrieveProperities(p7: userdata, p8: userdata) -- Line: 48
    local v9 = {};

    if (p8:IsA("Part") and p8:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") == "SpecialMesh" then
        local v10 = p8:FindFirstChildOfClass("SpecialMesh");

        if v10 then
            v9.Scale = v10.Scale;

            return v9;
        end;

        if p7.Size ~= p8.Size then
            v9.Size = p8.Size;
        end;

        if p7.Color ~= p8.Color then
            v9.Color = p8.Color;

            return v9;
        end;
    else
        if p7.Size ~= p8.Size then
            v9.Size = p8.Size;
        end;

        if p7.Color ~= p8.Color then
            v9.Color = p8.Color;
        end;
    end;

    return v9;
end;

local u11 = {};
local u12 = {};
local u13 = {};
local u14 = nil;

local function StartMasterLoop() -- Line: 80
    -- upvalues: u14 (ref), RunService (copy), u11 (copy), u12 (copy), CFrame_Angles (copy), math_rad (copy), u13 (copy)
    if u14 then
        return;
    end;

    u14 = RunService.PreRender:Connect(function(p15) -- Line: 82
        -- upvalues: u11 (ref), u12 (ref), CFrame_Angles (ref), math_rad (ref), u13 (ref), u14 (ref)
        for i = #u11, 1, -1 do
            local v16 = u11[i];
            v16.Passed = v16.Passed + p15;

            if v16.Passed >= v16.Rate then
                v16.Passed = 0;
                v16.Emitter:Emit(v16.CFrame);
            end;

            v16.TimeLeft = v16.TimeLeft - p15;
            local v17;

            if v16.TimeLeft <= 0 then
                v16.Emitter.RateAdd = nil;
                table.remove(u11, i);
                v17 = i;
            else
                v17 = i;
            end;
        end;

        for i = #u12, 1, -1 do
            local v18 = u12[i];
            local Part = v18.Part;
            Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v18.Speed), 0);
            v18.TimeLeft = v18.TimeLeft - p15;
            local v19;

            if v18.TimeLeft <= 0 then
                table.remove(u12, i);
                v19 = i;
            else
                v19 = i;
            end;
        end;

        for i = #u13, 1, -1 do
            local v20 = u13[i];
            local math_round_ret = math.round(v20.Frame.Value);

            if #v20.Frames <= math_round_ret then
                table.remove(u13, i);
                v20.Frame:Destroy();
            end;

            v20.Decal.Texture = v20.Frames[math_round_ret];
            local _ = i;
        end;

        if #u11 == 0 and (#u12 == 0 and (#u13 == 0 and u14 ~= nil)) then
            u14:Disconnect();
            u14 = nil;
        end;
    end);
end;

function u1.new(p21) -- Line: 142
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

function u1.RandomizeSize(p23: table, p24: vector, p25: vector) -- Line: 152
    -- upvalues: CFrame_new (copy), math_random (copy)
    if p23.Type == "SpecialMesh" then
        p23.EndProperities.Scale = CFrame_new(math_random(p24.X, p25.X), math_random(p24.Y, p25.Y), math_random(p24.Z, p25.Z));

        return;
    end;

    p23.EndProperities.Size = CFrame_new(math_random(p24.X, p25.X), math_random(p24.Y, p25.Y), math_random(p24.Z, p25.Z));
end;

function u1.RotateMesh(p26: table, p27: userdata, p28: number, p29: number) -- Line: 160
    -- upvalues: u12 (copy), u14 (ref), RunService (copy), u11 (copy), CFrame_Angles (copy), math_rad (copy), u13 (copy)
    if p28 <= 0 then
        return;
    end;

    table.insert(u12, {
        Part = p27,
        Speed = p28,
        TimeLeft = p29
    });

    if u14 then
        return;
    end;

    u14 = RunService.PreRender:Connect(function(p30) -- Line: 82
        -- upvalues: u11 (ref), u12 (ref), CFrame_Angles (ref), math_rad (ref), u13 (ref), u14 (ref)
        for i = #u11, 1, -1 do
            local v31 = u11[i];
            v31.Passed = v31.Passed + p30;

            if v31.Passed >= v31.Rate then
                v31.Passed = 0;
                v31.Emitter:Emit(v31.CFrame);
            end;

            v31.TimeLeft = v31.TimeLeft - p30;
            local v32;

            if v31.TimeLeft <= 0 then
                v31.Emitter.RateAdd = nil;
                table.remove(u11, i);
                v32 = i;
            else
                v32 = i;
            end;
        end;

        for i = #u12, 1, -1 do
            local v33 = u12[i];
            local Part = v33.Part;
            Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v33.Speed), 0);
            v33.TimeLeft = v33.TimeLeft - p30;
            local v34;

            if v33.TimeLeft <= 0 then
                table.remove(u12, i);
                v34 = i;
            else
                v34 = i;
            end;
        end;

        for i = #u13, 1, -1 do
            local v35 = u13[i];
            local math_round_ret = math.round(v35.Frame.Value);

            if #v35.Frames <= math_round_ret then
                table.remove(u13, i);
                v35.Frame:Destroy();
            end;

            v35.Decal.Texture = v35.Frames[math_round_ret];
            local _ = i;
        end;

        if #u11 == 0 and (#u12 == 0 and (#u13 == 0 and u14 ~= nil)) then
            u14:Disconnect();
            u14 = nil;
        end;
    end);
end;

function u1.PlayFlipbook(p36: table, p37: userdata) -- Line: 166
    -- upvalues: u13 (copy), TweenService (copy), TweenInfo_new (copy), u14 (ref), RunService (copy), u11 (copy), u12 (copy), CFrame_Angles (copy), math_rad (copy)
    local __Flipbook = p36.__Flipbook;

    if not __Flipbook then
        return;
    end;

    local v38 = p37:FindFirstChildOfClass("Decal");
    local v39 = Enum.EasingStyle[p36.Settings.EasingStyle];
    local v40 = Enum.EasingDirection[p36.Settings.EasingDirection];
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    table.insert(u13, {
        Decal = v38,
        Frame = NumberValue,
        Frames = __Flipbook
    });

    if p36.Settings.FlipbookRate then
        TweenService:Create(NumberValue, TweenInfo_new(1 / p36.Settings.FlipbookRate * #__Flipbook, 0, v40), {
            Value = #__Flipbook
        }):Play();
    else
        TweenService:Create(NumberValue, TweenInfo_new(p36.Settings.Lifetime, v39, v40), {
            Value = #__Flipbook
        }):Play();
    end;

    if u14 then
        return;
    end;

    u14 = RunService.PreRender:Connect(function(p41) -- Line: 82
        -- upvalues: u11 (ref), u12 (ref), CFrame_Angles (ref), math_rad (ref), u13 (ref), u14 (ref)
        for i = #u11, 1, -1 do
            local v42 = u11[i];
            v42.Passed = v42.Passed + p41;

            if v42.Passed >= v42.Rate then
                v42.Passed = 0;
                v42.Emitter:Emit(v42.CFrame);
            end;

            v42.TimeLeft = v42.TimeLeft - p41;
            local v43;

            if v42.TimeLeft <= 0 then
                v42.Emitter.RateAdd = nil;
                table.remove(u11, i);
                v43 = i;
            else
                v43 = i;
            end;
        end;

        for i = #u12, 1, -1 do
            local v44 = u12[i];
            local Part = v44.Part;
            Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v44.Speed), 0);
            v44.TimeLeft = v44.TimeLeft - p41;
            local v45;

            if v44.TimeLeft <= 0 then
                table.remove(u12, i);
                v45 = i;
            else
                v45 = i;
            end;
        end;

        for i = #u13, 1, -1 do
            local v46 = u13[i];
            local math_round_ret = math.round(v46.Frame.Value);

            if #v46.Frames <= math_round_ret then
                table.remove(u13, i);
                v46.Frame:Destroy();
            end;

            v46.Decal.Texture = v46.Frames[math_round_ret];
            local _ = i;
        end;

        if #u11 == 0 and (#u12 == 0 and (#u13 == 0 and u14 ~= nil)) then
            u14:Disconnect();
            u14 = nil;
        end;
    end);
end;

function u1.Emit(p47, p48) -- Line: 197
    -- upvalues: Enum_EasingStyle (copy), Enum_EasingDirection (copy), math_random (copy), TweenInfo_new (copy), CFrame_new (copy), CFrame_Angles (copy), math_rad (copy), u2 (copy), game_Debris (copy), TweenService (copy)
    if typeof(p48) ~= "CFrame" then
        if p48 == nil or p48.Parent == nil then
            p47:Destroy();

            return;
        end;

        p48 = p48.CFrame;
    end;

    local Lifetime = p47.Settings.Lifetime;
    local v49 = Enum_EasingStyle[p47.Settings.EasingStyle];
    local v50 = Enum_EasingDirection[p47.Settings.EasingDirection];
    local v51 = p47.Settings.Transparency or 1;
    local v52 = p47.Settings.StartTransparency or 1;
    local RotationX = p47.Settings.RotationX;
    local v53 = not RotationX and 0 or math_random(RotationX.Min, RotationX.Max);
    local RotationY = p47.Settings.RotationY;
    local v54 = not RotationY and 0 or math_random(RotationY.Min, RotationY.Max);
    local RotationZ = p47.Settings.RotationZ;
    local v55 = not RotationZ and 0 or math_random(RotationZ.Min, RotationZ.Max);
    local v56 = TweenInfo_new(Lifetime, v49, v50);
    local v57 = p47.Model.Start:Clone();
    local v58 = p47.Model:FindFirstChildOfClass("ModuleScript");

    if v58 then
        p47.__Flipbook = require(v58);
        p47:PlayFlipbook(v57);
    end;

    v57.CFrame = p48 * CFrame_new(p47.Model:GetAttribute("Offset") or Vector3.new(0, 0, 0)) * CFrame_Angles(math_rad(v53), math_rad(v54), (math_rad(v55)));
    v57.Parent = u2;
    game_Debris:AddItem(v57, Lifetime);
    local v59 = p47.Model.Start.CFrame:ToObjectSpace(p47.Model.End.CFrame);

    if p47.Settings.RotationSpeed then
        p47:RotateMesh(v57, p47.Settings.RotationSpeed, Lifetime);
    end;

    if p47.Type == "SpecialMesh" then
        local v60 = v57:FindFirstChildOfClass("SpecialMesh");
        local v61 = v57:FindFirstChildOfClass("Decal");

        if v61 then
            v61.Transparency = v52;
            TweenService:Create(v61, TweenInfo_new(Lifetime, Enum_EasingStyle[p47.Settings.TransparencyEasingStyle], Enum_EasingDirection[p47.Settings.TransparencyEasingDirection]), {
                Transparency = v51,
                Color3 = p47.Model.End:FindFirstChildOfClass("Decal").Color3
            }):Play();

            if v60 then
                TweenService:Create(v60, v56, p47.EndProperities):Play();
                TweenService:Create(v57, v56, {
                    CFrame = v57.CFrame * v59
                }):Play();

                return;
            end;

            if p47.Settings.Movement then
                p47.EndProperities.CFrame = v57.CFrame * v59;
            end;

            TweenService:Create(v57, v56, p47.EndProperities):Play();
        end;
    else
        v57.Transparency = v52;
        TweenInfo_new(Lifetime, Enum_EasingStyle[p47.Settings.TransparencyEasingStyle], Enum_EasingDirection[p47.Settings.TransparencyEasingDirection]);

        if p47.Settings.Movement then
            p47.EndProperities.CFrame = v57.CFrame * v59;
        end;

        p47.EndProperities.Transparency = v51;
        TweenService:Create(v57, v56, p47.EndProperities):Play();
    end;
end;

function u1.EmitRate(p62: table, p63: number, p64: number, p65: any) -- Line: 266
    -- upvalues: u11 (copy), u14 (ref), RunService (copy), u12 (copy), CFrame_Angles (copy), math_rad (copy), u13 (copy)
    local v66 = p63 / 60;
    local v67 = {
        Emitter = p62,
        Rate = v66,
        TimeLeft = p64,
        CFrame = p65,
        Passed = v66 + 1
    };
    p62.RateAdd = v67;
    table.insert(u11, v67);

    if u14 then
        return;
    end;

    u14 = RunService.PreRender:Connect(function(p68) -- Line: 82
        -- upvalues: u11 (ref), u12 (ref), CFrame_Angles (ref), math_rad (ref), u13 (ref), u14 (ref)
        for i = #u11, 1, -1 do
            local v69 = u11[i];
            v69.Passed = v69.Passed + p68;

            if v69.Passed >= v69.Rate then
                v69.Passed = 0;
                v69.Emitter:Emit(v69.CFrame);
            end;

            v69.TimeLeft = v69.TimeLeft - p68;
            local v70;

            if v69.TimeLeft <= 0 then
                v69.Emitter.RateAdd = nil;
                table.remove(u11, i);
                v70 = i;
            else
                v70 = i;
            end;
        end;

        for i = #u12, 1, -1 do
            local v71 = u12[i];
            local Part = v71.Part;
            Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v71.Speed), 0);
            v71.TimeLeft = v71.TimeLeft - p68;
            local v72;

            if v71.TimeLeft <= 0 then
                table.remove(u12, i);
                v72 = i;
            else
                v72 = i;
            end;
        end;

        for i = #u13, 1, -1 do
            local v73 = u13[i];
            local math_round_ret = math.round(v73.Frame.Value);

            if #v73.Frames <= math_round_ret then
                table.remove(u13, i);
                v73.Frame:Destroy();
            end;

            v73.Decal.Texture = v73.Frames[math_round_ret];
            local _ = i;
        end;

        if #u11 == 0 and (#u12 == 0 and (#u13 == 0 and u14 ~= nil)) then
            u14:Disconnect();
            u14 = nil;
        end;
    end);
end;

function u1.Destroy(p74) -- Line: 274
    -- upvalues: u11 (copy)
    if p74.Destroyed then
        return;
    end;

    local table_find_ret = table.find(u11, p74.RateAdd);

    if table_find_ret then
        table.remove(u11, table_find_ret);
    end;

    table.clear(p74);
    p74.Destroyed = true;
end;

local BeamEmit = require(script.Parent:WaitForChild("BeamEmit"));

function u1.QuickEmit(p75: table, p76: userdata, p77: any) -- Line: 287
    -- upvalues: math_random (copy), BeamEmit (copy), u1 (copy)
    if p76:FindFirstChildWhichIsA("Beam", true) then
        local Attribute = p76:GetAttribute("RotationX");
        local v78 = not Attribute and 0 or math_random(Attribute.Min, Attribute.Max);
        local Attribute2 = p76:GetAttribute("RotationY");
        local v79 = not Attribute2 and 0 or math_random(Attribute2.Min, Attribute2.Max);
        local Attribute3 = p76:GetAttribute("RotationZ");
        local v80 = not Attribute3 and 0 or math_random(Attribute3.Min, Attribute3.Max);
        p76.CFrame = (typeof(p77) == "CFrame" and p77 and p77 or p77.CFrame) * CFrame.new(p76:GetAttribute("Offset")) * CFrame.Angles(math.rad(v78), math.rad(v79), (math.rad(v80)));

        return BeamEmit(p76, {
            Properties = {
                Brightness = p76:GetAttribute("Brightness"),
                LightEmission = p76:GetAttribute("LightEmission", 1),
                TextureSpeed = p76:GetAttribute("TextureSpeed", 0.45),
                Width0 = p76:GetAttribute("Width0", 2),
                Width1 = p76:GetAttribute("Width", 15)
            },
            RotationSpeed = p76:GetAttribute("RotationSpeed"),
            Rotation = p76:GetAttribute("Rotation"),
            Offset = p76:GetAttribute("FinalOffset"),
            Duration = p76:GetAttribute("Duration"),
            Easing = p76:GetAttribute("Easing"),
            EasingDirection = p76:GetAttribute("EasingDirection")
        }, p76.CFrame);
    end;

    if not p76:IsA("Model") then
        return;
    end;

    local v81 = u1.new(p76);
    local Attribute = p76:GetAttribute("Duration");
    local Attribute2 = p76:GetAttribute("Rate");

    if Attribute and Attribute2 then
        v81:EmitRate(Attribute2, Attribute, p77);

        return v81;
    end;

    v81:Emit(p77);
    v81:Destroy();
end;

function u1.GroupEmit(p82, p83, p84) -- Line: 325
    local v85 = {};
    local v86 = {};

    for _, v in p83 do
        local v87 = p82:QuickEmit(v, p84);

        if typeof(v87) == "table" then
            table.insert(v86, v87);
        elseif typeof(v87) == "Instance" then
            table.insert(v85, v87);
        end;
    end;

    return v86, v85;
end;

return u1;