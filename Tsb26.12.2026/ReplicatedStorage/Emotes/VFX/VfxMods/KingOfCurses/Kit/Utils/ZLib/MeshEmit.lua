-- ModuleScript: MeshEmit
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Utils/ZLib/MeshEmit

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local game_Debris = game.Debris;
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

local function StartMasterLoop() -- Line: 80
    -- upvalues: u13 (ref), RunService (copy), u10 (copy), u11 (copy), CFrame_Angles (copy), math_rad (copy), u12 (copy)
    if u13 then
        return;
    end;

    u13 = RunService.PreRender:Connect(function(p14) -- Line: 82
        -- upvalues: u10 (ref), u11 (ref), CFrame_Angles (ref), math_rad (ref), u12 (ref), u13 (ref)
        for i = #u10, 1, -1 do
            local v15 = u10[i];
            v15.Passed = v15.Passed + p14;

            if v15.Passed >= v15.Rate then
                v15.Passed = 0;
                v15.Emitter:Emit(v15.CFrame);
            end;

            v15.TimeLeft = v15.TimeLeft - p14;
            local v16;

            if v15.TimeLeft <= 0 then
                v15.Emitter.RateAdd = nil;
                table.remove(u10, i);
                v16 = i;
            else
                v16 = i;
            end;
        end;

        for i = #u11, 1, -1 do
            local v17 = u11[i];
            local Part = v17.Part;
            Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v17.Speed), 0);
            v17.TimeLeft = v17.TimeLeft - p14;
            local v18;

            if v17.TimeLeft <= 0 then
                table.remove(u11, i);
                v18 = i;
            else
                v18 = i;
            end;
        end;

        for i = #u12, 1, -1 do
            local v19 = u12[i];
            local math_round_ret = math.round(v19.Frame.Value);

            if #v19.Frames <= math_round_ret then
                table.remove(u12, i);
                v19.Frame:Destroy();
            end;

            v19.Decal.Texture = v19.Frames[math_round_ret];
            local _ = i;
        end;

        if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and u13 ~= nil)) then
            u13:Disconnect();
            u13 = nil;
        end;
    end);
end;

function u1.new(p20) -- Line: 142
    -- upvalues: RetrieveProperities (copy), u1 (copy)
    local v21 = {
        Model = p20
    };
    local Attribute = p20:GetAttribute("Type");
    v21.Type = typeof(Attribute) ~= "string" and (p20.Start:IsA("Part") and p20.Start:FindFirstChildOfClass("SpecialMesh") and "SpecialMesh" or "Mesh") or Attribute;
    v21.EndProperities = RetrieveProperities(p20.Start, p20.End);
    v21.Settings = p20:GetAttributes();

    return setmetatable(v21, u1);
end;

function u1.RandomizeSize(p22: table, p23: vector, p24: vector) -- Line: 152
    -- upvalues: CFrame_new (copy), math_random (copy)
    if p22.Type == "SpecialMesh" then
        p22.EndProperities.Scale = CFrame_new(math_random(p23.X, p24.X), math_random(p23.Y, p24.Y), math_random(p23.Z, p24.Z));

        return;
    end;

    p22.EndProperities.Size = CFrame_new(math_random(p23.X, p24.X), math_random(p23.Y, p24.Y), math_random(p23.Z, p24.Z));
end;

function u1.RotateMesh(p25: table, p26: userdata, p27: number, p28: number) -- Line: 160
    -- upvalues: u11 (copy), u13 (ref), RunService (copy), u10 (copy), CFrame_Angles (copy), math_rad (copy), u12 (copy)
    if p27 <= 0 then
        return;
    end;

    table.insert(u11, {
        Part = p26,
        Speed = p27,
        TimeLeft = p28
    });

    if u13 then
        return;
    end;

    u13 = RunService.PreRender:Connect(function(p29) -- Line: 82
        -- upvalues: u10 (ref), u11 (ref), CFrame_Angles (ref), math_rad (ref), u12 (ref), u13 (ref)
        for i = #u10, 1, -1 do
            local v30 = u10[i];
            v30.Passed = v30.Passed + p29;

            if v30.Passed >= v30.Rate then
                v30.Passed = 0;
                v30.Emitter:Emit(v30.CFrame);
            end;

            v30.TimeLeft = v30.TimeLeft - p29;
            local v31;

            if v30.TimeLeft <= 0 then
                v30.Emitter.RateAdd = nil;
                table.remove(u10, i);
                v31 = i;
            else
                v31 = i;
            end;
        end;

        for i = #u11, 1, -1 do
            local v32 = u11[i];
            local Part = v32.Part;
            Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v32.Speed), 0);
            v32.TimeLeft = v32.TimeLeft - p29;
            local v33;

            if v32.TimeLeft <= 0 then
                table.remove(u11, i);
                v33 = i;
            else
                v33 = i;
            end;
        end;

        for i = #u12, 1, -1 do
            local v34 = u12[i];
            local math_round_ret = math.round(v34.Frame.Value);

            if #v34.Frames <= math_round_ret then
                table.remove(u12, i);
                v34.Frame:Destroy();
            end;

            v34.Decal.Texture = v34.Frames[math_round_ret];
            local _ = i;
        end;

        if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and u13 ~= nil)) then
            u13:Disconnect();
            u13 = nil;
        end;
    end);
end;

function u1.PlayFlipbook(p35: table, p36: userdata) -- Line: 166
    -- upvalues: u12 (copy), TweenService (copy), TweenInfo_new (copy), u13 (ref), RunService (copy), u10 (copy), u11 (copy), CFrame_Angles (copy), math_rad (copy)
    local __Flipbook = p35.__Flipbook;

    if not __Flipbook then
        return;
    end;

    local v37 = p36:FindFirstChildOfClass("Decal");
    local v38 = Enum.EasingStyle[p35.Settings.EasingStyle];
    local v39 = Enum.EasingDirection[p35.Settings.EasingDirection];
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    table.insert(u12, {
        Decal = v37,
        Frame = NumberValue,
        Frames = __Flipbook
    });

    if p35.Settings.FlipbookRate then
        TweenService:Create(NumberValue, TweenInfo_new(1 / p35.Settings.FlipbookRate * #__Flipbook, 0, v39), {
            Value = #__Flipbook
        }):Play();
    else
        TweenService:Create(NumberValue, TweenInfo_new(p35.Settings.Lifetime, v38, v39), {
            Value = #__Flipbook
        }):Play();
    end;

    if u13 then
        return;
    end;

    u13 = RunService.PreRender:Connect(function(p40) -- Line: 82
        -- upvalues: u10 (ref), u11 (ref), CFrame_Angles (ref), math_rad (ref), u12 (ref), u13 (ref)
        for i = #u10, 1, -1 do
            local v41 = u10[i];
            v41.Passed = v41.Passed + p40;

            if v41.Passed >= v41.Rate then
                v41.Passed = 0;
                v41.Emitter:Emit(v41.CFrame);
            end;

            v41.TimeLeft = v41.TimeLeft - p40;
            local v42;

            if v41.TimeLeft <= 0 then
                v41.Emitter.RateAdd = nil;
                table.remove(u10, i);
                v42 = i;
            else
                v42 = i;
            end;
        end;

        for i = #u11, 1, -1 do
            local v43 = u11[i];
            local Part = v43.Part;
            Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v43.Speed), 0);
            v43.TimeLeft = v43.TimeLeft - p40;
            local v44;

            if v43.TimeLeft <= 0 then
                table.remove(u11, i);
                v44 = i;
            else
                v44 = i;
            end;
        end;

        for i = #u12, 1, -1 do
            local v45 = u12[i];
            local math_round_ret = math.round(v45.Frame.Value);

            if #v45.Frames <= math_round_ret then
                table.remove(u12, i);
                v45.Frame:Destroy();
            end;

            v45.Decal.Texture = v45.Frames[math_round_ret];
            local _ = i;
        end;

        if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and u13 ~= nil)) then
            u13:Disconnect();
            u13 = nil;
        end;
    end);
end;

function u1.Emit(p46, p47) -- Line: 197
    -- upvalues: Enum_EasingStyle (copy), Enum_EasingDirection (copy), math_random (copy), TweenInfo_new (copy), CFrame_new (copy), CFrame_Angles (copy), math_rad (copy), Thrown (copy), game_Debris (copy), TweenService (copy)
    if typeof(p47) ~= "CFrame" then
        if p47 == nil or p47.Parent == nil then
            p46:Destroy();

            return;
        end;

        p47 = p47.CFrame;
    end;

    local Lifetime = p46.Settings.Lifetime;
    local v48 = Enum_EasingStyle[p46.Settings.EasingStyle];
    local v49 = Enum_EasingDirection[p46.Settings.EasingDirection];
    local v50 = p46.Settings.Transparency or 1;
    local v51 = p46.Settings.StartTransparency or 1;
    local RotationX = p46.Settings.RotationX;
    local v52 = not RotationX and 0 or math_random(RotationX.Min, RotationX.Max);
    local RotationY = p46.Settings.RotationY;
    local v53 = not RotationY and 0 or math_random(RotationY.Min, RotationY.Max);
    local RotationZ = p46.Settings.RotationZ;
    local v54 = not RotationZ and 0 or math_random(RotationZ.Min, RotationZ.Max);
    local v55 = TweenInfo_new(Lifetime, v48, v49);
    local v56 = p46.Model.Start:Clone();
    local v57 = p46.Model:FindFirstChildOfClass("ModuleScript");

    if v57 then
        p46.__Flipbook = require(v57);
        p46:PlayFlipbook(v56);
    end;

    v56.CFrame = p47 * CFrame_new(p46.Model:GetAttribute("Offset") or Vector3.new(0, 0, 0)) * CFrame_Angles(math_rad(v52), math_rad(v53), (math_rad(v54)));
    v56.Parent = p46.Parent or Thrown;
    game_Debris:AddItem(v56, Lifetime);
    local v58 = p46.Model.Start.CFrame:ToObjectSpace(p46.Model.End.CFrame);

    if p46.Settings.RotationSpeed then
        p46:RotateMesh(v56, p46.Settings.RotationSpeed, Lifetime);
    end;

    if p46.Type == "SpecialMesh" then
        local v59 = v56:FindFirstChildOfClass("SpecialMesh");
        local v60 = v56:FindFirstChildOfClass("Decal");

        if v60 then
            v60.Transparency = v51;
            TweenService:Create(v60, TweenInfo_new(Lifetime, Enum_EasingStyle[p46.Settings.TransparencyEasingStyle], Enum_EasingDirection[p46.Settings.TransparencyEasingDirection]), {
                Transparency = v50,
                Color3 = p46.Model.End:FindFirstChildOfClass("Decal").Color3
            }):Play();

            if v59 then
                TweenService:Create(v59, v55, p46.EndProperities):Play();
                TweenService:Create(v56, v55, {
                    CFrame = v56.CFrame * v58
                }):Play();

                return;
            end;

            if p46.Settings.Movement then
                p46.EndProperities.CFrame = v56.CFrame * v58;
            end;

            TweenService:Create(v56, v55, p46.EndProperities):Play();
        end;
    else
        v56.Transparency = v51;
        TweenInfo_new(Lifetime, Enum_EasingStyle[p46.Settings.TransparencyEasingStyle], Enum_EasingDirection[p46.Settings.TransparencyEasingDirection]);

        if p46.Settings.Movement then
            p46.EndProperities.CFrame = v56.CFrame * v58;
        end;

        p46.EndProperities.Transparency = v50;
        TweenService:Create(v56, v55, p46.EndProperities):Play();
    end;
end;

function u1.EmitRate(p61: table, p62: number, p63: number, p64: any) -- Line: 266
    -- upvalues: u10 (copy), u13 (ref), RunService (copy), u11 (copy), CFrame_Angles (copy), math_rad (copy), u12 (copy)
    local v65 = p62 / 60;
    local v66 = {
        Emitter = p61,
        Rate = v65,
        TimeLeft = p63,
        CFrame = p64,
        Passed = v65 + 1
    };
    p61.RateAdd = v66;
    table.insert(u10, v66);

    if u13 then
        return;
    end;

    u13 = RunService.PreRender:Connect(function(p67) -- Line: 82
        -- upvalues: u10 (ref), u11 (ref), CFrame_Angles (ref), math_rad (ref), u12 (ref), u13 (ref)
        for i = #u10, 1, -1 do
            local v68 = u10[i];
            v68.Passed = v68.Passed + p67;

            if v68.Passed >= v68.Rate then
                v68.Passed = 0;
                v68.Emitter:Emit(v68.CFrame);
            end;

            v68.TimeLeft = v68.TimeLeft - p67;
            local v69;

            if v68.TimeLeft <= 0 then
                v68.Emitter.RateAdd = nil;
                table.remove(u10, i);
                v69 = i;
            else
                v69 = i;
            end;
        end;

        for i = #u11, 1, -1 do
            local v70 = u11[i];
            local Part = v70.Part;
            Part.CFrame = Part.CFrame * CFrame_Angles(0, math_rad(v70.Speed), 0);
            v70.TimeLeft = v70.TimeLeft - p67;
            local v71;

            if v70.TimeLeft <= 0 then
                table.remove(u11, i);
                v71 = i;
            else
                v71 = i;
            end;
        end;

        for i = #u12, 1, -1 do
            local v72 = u12[i];
            local math_round_ret = math.round(v72.Frame.Value);

            if #v72.Frames <= math_round_ret then
                table.remove(u12, i);
                v72.Frame:Destroy();
            end;

            v72.Decal.Texture = v72.Frames[math_round_ret];
            local _ = i;
        end;

        if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and u13 ~= nil)) then
            u13:Disconnect();
            u13 = nil;
        end;
    end);
end;

function u1.Destroy(p73) -- Line: 274
    -- upvalues: u10 (copy)
    if p73.Destroyed then
        return;
    end;

    local table_find_ret = table.find(u10, p73.RateAdd);

    if table_find_ret then
        table.remove(u10, table_find_ret);
    end;

    table.clear(p73);
    p73.Destroyed = true;
end;

local BeamEmit = require(script.Parent:WaitForChild("BeamEmit"));

function u1.QuickEmit(p74: table, p75: userdata, p76: any, p77: userdata?) -- Line: 287
    -- upvalues: math_random (copy), BeamEmit (copy), u1 (copy)
    if p75:FindFirstChildWhichIsA("Beam", true) then
        local Attribute = p75:GetAttribute("RotationX");
        local v78 = not Attribute and 0 or math_random(Attribute.Min, Attribute.Max);
        local Attribute2 = p75:GetAttribute("RotationY");
        local v79 = not Attribute2 and 0 or math_random(Attribute2.Min, Attribute2.Max);
        local Attribute3 = p75:GetAttribute("RotationZ");
        local v80 = not Attribute3 and 0 or math_random(Attribute3.Min, Attribute3.Max);
        p75.CFrame = (typeof(p76) == "CFrame" and p76 and p76 or p76.CFrame) * CFrame.new(p75:GetAttribute("Offset")) * CFrame.Angles(math.rad(v78), math.rad(v79), (math.rad(v80)));

        return BeamEmit(p75, {
            Properties = {
                Brightness = p75:GetAttribute("Brightness"),
                LightEmission = p75:GetAttribute("LightEmission", 1),
                TextureSpeed = p75:GetAttribute("TextureSpeed", 0.45),
                Width0 = p75:GetAttribute("Width0", 2),
                Width1 = p75:GetAttribute("Width", 15)
            },
            RotationSpeed = p75:GetAttribute("RotationSpeed"),
            Rotation = p75:GetAttribute("Rotation"),
            Offset = p75:GetAttribute("FinalOffset"),
            Duration = p75:GetAttribute("Duration"),
            Easing = p75:GetAttribute("Easing"),
            EasingDirection = p75:GetAttribute("EasingDirection")
        }, p75.CFrame);
    end;

    if not p75:IsA("Model") then
        return;
    end;

    local v81 = u1.new(p75);
    v81.Parent = p77;
    local Attribute = p75:GetAttribute("Duration");
    local Attribute2 = p75:GetAttribute("Rate");

    if Attribute and Attribute2 then
        v81:EmitRate(Attribute2, Attribute, p76);

        return v81;
    end;

    v81:Emit(p76);
    v81:Destroy();
end;

function u1.GroupEmit(p82: table, p83: any, p84: any, p85: userdata?) -- Line: 326
    local v86 = {};
    local v87 = {};

    for _, v in p83 do
        local v88 = p82:QuickEmit(v, p84, p85);

        if typeof(v88) == "table" then
            table.insert(v87, v88);
        elseif typeof(v88) == "Instance" then
            table.insert(v86, v88);
        end;
    end;

    return v87, v86;
end;

return u1;