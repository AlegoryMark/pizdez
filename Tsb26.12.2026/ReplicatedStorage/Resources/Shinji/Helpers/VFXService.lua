-- ModuleScript: VFXService
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/VFXService

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local Debris = require(script_Parent:WaitForChild("Debris"));
local BoatTween = require(script_Parent:WaitForChild("BoatTween"));
local ParticleScheduler = require(script_Parent:WaitForChild("ParticleScheduler"));
local u1 = require(script_Parent:WaitForChild("PartCache")).new(200);
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local PreRender = RunService.PreRender;
local Random_new_ret = Random.new();

return function(u2, u3, u4, u5) -- Line: 16
    -- upvalues: TweenService (copy), Debris (copy), PreRender (copy), u1 (copy), ParticleScheduler (copy), Random_new_ret (copy), PlayerGui (copy), BoatTween (copy)
    return {
        OutlineEffect = function(p6: userdata, p7: userdata, p8: number, p9) -- Line: 18, Name: OutlineEffect
            -- upvalues: TweenService (ref), Debris (ref)
            if p6 == nil or p6.Parent == nil then
                return;
            end;

            local Highlight = Instance.new("Highlight");
            Highlight.FillTransparency = 0.3;
            Highlight.OutlineTransparency = 1;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillColor = Color3.fromRGB(255, 255, 255);
            Highlight.Parent = p6;
            TweenService:Create(Highlight, TweenInfo.new(0.25, 3, 1), {
                FillTransparency = 1
            }):Play();
            Debris.AddItem(Highlight, 0.25);
        end,

        AttachLimbTrails = function(p10: userdata) -- Line: 33, Name: AttachLimbTrails
            -- upvalues: u3 (copy), u2 (copy), Debris (ref)
            if p10 == nil or p10.Parent == nil then
                return;
            end;

            local LimbTrails = u3.Particles.Core.SideDash.LimbTrails;
            local u11 = {};

            for _, v in { "Right Arm", "Left Arm", "Right Leg", "Left Leg" } do
                local v12 = p10:FindFirstChild(v);

                if v12 and v12.Parent then
                    local v13 = LimbTrails:Clone();
                    v13.Parent = v12;
                    table.insert(u11, v13);
                end;
            end;

            if #u11 > 0 then
                return u2.CreateBind(p10, "_LimbTrails", function() -- Line: 50
                    -- upvalues: u11 (copy), u2 (ref), Debris (ref)
                    for _, v in u11 do
                        if v and v.Parent then
                            u2.TweenBeamTransparency(v.T, 0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                            u2.TweenBeamTransparency(v.T2, 0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                        end;
                    end;

                    Debris.AddList(u11, 0.5);
                end);
            end;
        end,

        FlashHighlight = function(p14: table) -- Line: 62, Name: FlashHighlight
            -- upvalues: TweenService (ref), Debris (ref)
            if p14.Model.Parent ~= nil then
                local Highlight = Instance.new("Highlight");
                Highlight.Adornee = p14.Model;
                Highlight.DepthMode = p14.DepthMode or Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = p14.FillColor or Color3.new(1, 1, 1);
                Highlight.OutlineColor = p14.OutlineColor or Color3.new(1, 1, 1);
                local v15 = p14.StartTransparency or 0;
                Highlight.FillTransparency = v15;
                Highlight.OutlineTransparency = v15;
                Highlight.Parent = p14.Model;
                local v16 = (p14.FlashSpeed or 0.1) / 2;
                local v17 = p14.FlashDuration or 1;
                local TweenInfo_new_ret = TweenInfo.new(v16, 3, 1);
                local TweenInfo_new_ret2 = TweenInfo.new(v16, 3, 0);
                local u18 = TweenService:Create(Highlight, TweenInfo_new_ret, {
                    FillTransparency = v15,
                    OutlineTransparency = v15
                });
                local u19 = TweenService:Create(Highlight, TweenInfo_new_ret2, {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                });

                local function DoFlash() -- Line: 86
                    -- upvalues: Highlight (copy), u18 (copy), u19 (copy), DoFlash (copy)
                    if not (Highlight and Highlight.Parent) then
                        return;
                    end;

                    u18:Play();
                    u18.Completed:Wait();

                    if not (Highlight and Highlight.Parent) then
                        return;
                    end;

                    u19:Play();
                    u19.Completed:Wait();
                    task.spawn(DoFlash);
                end;

                task.spawn(DoFlash);

                if typeof(v17) == "number" then
                    Debris.AddItem(Highlight, v17);
                end;

                return Highlight;
            end;
        end,

        Highlight = function(p20: table) -- Line: 108, Name: Highlight
            -- upvalues: TweenService (ref), Debris (ref)
            if p20.Model.Parent ~= nil then
                local Highlight = Instance.new("Highlight");
                Highlight.DepthMode = p20.DepthMode or Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = p20.FillColor or Color3.new(1, 1, 1);
                Highlight.OutlineColor = p20.OutlineColor or Color3.new(1, 1, 1);
                local v21 = p20.FadeDirection == "In" and "In" or "Out";
                local v22, v23;

                if v21 == "In" then
                    v22 = p20.InitalFillTransparency or 0;
                    v23 = 1;
                else
                    v23 = p20.InitalFillTransparency or 0;
                    v22 = 1;
                end;

                Highlight.FillTransparency = v23;
                Highlight.OutlineTransparency = v23;
                Highlight.Parent = p20.Model;
                TweenService:Create(Highlight, TweenInfo.new(p20.Duration or 0.5, 1, v21 == "In" and 0 or 1), {
                    FillTransparency = v22,
                    OutlineTransparency = v22
                }):Play();
                Debris.AddItem(Highlight, p20.Duration or 0.5);

                return Highlight;
            end;
        end,

        PointLight = function(p24: table) -- Line: 143, Name: PointLight
            -- upvalues: TweenService (ref), Debris (ref)
            if p24.Parent.Parent ~= nil then
                local PointLight = Instance.new("PointLight");
                PointLight.Color = p24.Color or Color3.fromRGB(105, 195, 255);
                PointLight.Range = p24.InitalRange or 10;
                PointLight.Brightness = p24.InitalBrightness or 2;
                PointLight.Parent = p24.Parent;
                TweenService:Create(PointLight, TweenInfo.new(p24.Duration or 1, 1, 1), {
                    Brightness = 0,
                    Range = p24.EndRange or (p24.InitalRange or 10) * 1.5
                }):Play();
                Debris.AddItem(PointLight, p24.Duration or 1);

                return PointLight;
            end;
        end,

        GetUprightCFrame = function(p25) -- Line: 165, Name: GetUprightCFrame
            local Position = p25.Position;
            local LookVector = p25.LookVector;
            local vector_create_ret = vector.create(LookVector.X, 0, LookVector.Z);

            if vector.magnitude(vector_create_ret) <= 0.001 then
                local UpVector = p25.UpVector;
                vector_create_ret = vector.create(UpVector.X, 0, UpVector.Z) * (LookVector.Y < 0 and 1 or -1);
            end;

            if vector.magnitude(vector_create_ret) > 0.001 then
                return CFrame.lookAlong(Position, vector_create_ret);
            end;

            return CFrame.new(Position);
        end,

        DTWait = function(p26: number) -- Line: 179, Name: DTWait
            -- upvalues: PreRender (ref)
            local v27 = 0;

            while v27 < p26 do
                v27 = v27 + PreRender:Wait();
            end;

            return v27;
        end,

        DestroyBind = function(p28: userdata, p29: string, p30: boolean, p31: number) -- Line: 187, Name: DestroyBind
            -- upvalues: Debris (ref)
            if p28.Parent == nil then
                return;
            end;

            local v32 = p31 or 0;

            if typeof(p29) == "string" then
                if p30 then
                    for _, child in p28:GetChildren() do
                        if child:IsA("Configuration") and child.Name == p29 then
                            Debris.AddItem(child, v32);
                        end;
                    end;

                    return;
                end;

                for _, child in p28:GetChildren() do
                    if child:IsA("Configuration") and child.Name == p29 then
                        Debris.AddItem(child, v32);

                        return;
                    end;
                end;

                return;
            end;

            if p30 then
                for _, child in p28:GetChildren() do
                    if child:IsA("Configuration") and table.find(p29, child.Name) then
                        Debris.AddItem(child, v32);
                    end;
                end;

                return;
            end;

            for _, child in p28:GetChildren() do
                if child:IsA("Configuration") then
                    local table_find_ret = table.find(p29, child.Name);

                    if table_find_ret then
                        Debris.AddItem(child, v32);
                        table.remove(p29, table_find_ret);
                    end;
                end;
            end;
        end,

        EmitFromCFrame = function(p33, p34: string, p35: number, p36: boolean, p37: string, p38) -- Line: 230, Name: EmitFromCFrame
            -- upvalues: u1 (ref), Debris (ref)
            if typeof(p33) ~= "CFrame" then
                return;
            end;

            if typeof(p34) == "table" then
                local v39 = typeof(p35) ~= "number" and 3 or p35;
                local v40 = typeof(p36) ~= "boolean" and true or p36;

                if typeof(p37) ~= "table" then
                    p37 = {};

                    for _, v in p34 do
                        local Attribute = v:GetAttribute("EmitCount");

                        if typeof(Attribute) == "number" then
                            table.insert(p37, Attribute);
                        else
                            local v41 = tonumber(v.Name);

                            if typeof(v41) ~= "number" then
                                return;
                            end;

                            table.insert(p37, v41);
                        end;
                    end;
                end;

                local Part = u1:GetPart();
                Part.CFrame = p33;
                Part.Size = Vector3.new(0, 0, 0);
                Part.Material = 272;
                Part.Massless = true;
                Part.EnableFluidForces = false;
                Part.CanCollide = false;
                Part.Anchored = true;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.Transparency = 1;
                local v42 = {};

                for _, v in p34 do
                    local v43 = v:Clone();

                    if typeof(p38) == "Color3" then
                        v43.Color = ColorSequence.new(p38);
                    end;

                    table.insert(v42, v43);
                end;

                if v40 == true then
                    local Attachment = Instance.new("Attachment");
                    Attachment.Parent = Part;

                    for _, v in v42 do
                        v.Parent = Attachment;
                    end;

                    Debris.AddItem(Attachment, v39);
                else
                    for _, v in v42 do
                        v.Parent = Part;
                        Debris.AddItem(v, v39);
                    end;
                end;

                for i, _ in p34 do
                    v42[i]:Emit(p37[i]);
                end;

                task.delay(v39, function() -- Line: 320
                    -- upvalues: u1 (ref), Part (copy)
                    u1:ReturnPart(Part);
                end);

                return Part;
            end;
        end,

        EmitParticlesInInstance = function(p44: userdata, p45: any) -- Line: 330, Name: EmitParticlesInInstance
            -- upvalues: ParticleScheduler (ref)
            if p44.Parent == nil then
                return;
            end;

            local v46 = p44:QueryDescendants("ParticleEmitter,Beam");

            if p45 then
                for _, v in v46 do
                    if v:IsA("ParticleEmitter") and v:HasTag("MatchGround") then
                        v.Color = p45;
                    end;

                    ParticleScheduler.Add(v);
                end;

                return;
            end;

            for _, v in v46 do
                if not v:HasTag("NeedsGround") then
                    ParticleScheduler.Add(v);
                end;
            end;
        end,

        FindGroundPosition = function(p47: vector, p48: number, p49: userdata) -- Line: 354, Name: FindGroundPosition
            -- upvalues: u4 (copy)
            local v50 = typeof(p48) ~= "number" and 7.5 or p48;

            if typeof(p49) ~= "RaycastParams" then
                p49 = u4;
            end;

            if v50 < 0 then
                v50 = math.abs(v50);
            end;

            return workspace:Raycast(p47, vector.create(0, -v50, 0), p49);
        end,

        GetGroundColor = function(p51: vector, p52: number, p53: userdata) -- Line: 362, Name: GetGroundColor
            -- upvalues: u2 (copy), u5 (copy)
            local v54 = u2.FindGroundPosition(p51, p52, p53);
            local v55;

            if v54 then
                if not u5[v54.Material] then
                    return ColorSequence.new(v54.Instance.Color);
                end;

                v55 = u5[v54.Material].Sequence;
            else
                v55 = nil;
            end;

            return v55;
        end,

        GetRandomAngle = function(p56: number, p57: number) -- Line: 375, Name: GetRandomAngle
            -- upvalues: Random_new_ret (ref)
            local v58 = typeof(p56) ~= "number" and 0 or p56;
            local v59 = typeof(p57) ~= "number" and 6.283185307179586 or p57;

            if v59 > v58 then
                return Random_new_ret:NextNumber(v58, v59);
            end;
        end,

        ImpactFrameSequence = function(p60: string, p61: number, p62: boolean, p63: boolean, p64) -- Line: 385, Name: ImpactFrameSequence
            -- upvalues: PlayerGui (ref), PreRender (ref), Debris (ref)
            if typeof(p60) ~= "table" then
                return;
            end;

            local u65 = typeof(p61) ~= "number" and 0.041666666666666664 or p61;
            local u66 = typeof(p62) ~= "boolean" and true or p62;

            if typeof(p63) ~= "boolean" then
                p63 = false;
            end;

            local ScreenGui = Instance.new("ScreenGui");
            ScreenGui.Name = "ImpactFrameSequence";
            ScreenGui.DisplayOrder = 70;
            ScreenGui.IgnoreGuiInset = true;
            ScreenGui.ResetOnSpawn = false;
            ScreenGui.Parent = PlayerGui;
            local u67 = #p60;
            local UDim2_new_ret = UDim2.new(0.00001, 0, 0.00001, 0);
            local UDim2_new_ret2 = UDim2.new(1, 0, 1, 0);
            local u68 = 0;

            for i, v in p60 do
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.ImageColor3 = p64 or Color3.new(1, 1, 1);

                if typeof(v) == "number" then
                    ImageLabel.Image = "rbxassetid://" .. tostring(v);
                else
                    local v69 = tonumber(v);

                    if typeof(v69) == "number" then
                        ImageLabel.Image = "rbxassetid://" .. tostring(v);
                    elseif typeof(v) == "string" then
                        ImageLabel.Image = v;
                    end;
                end;

                ImageLabel.Name = tostring(i);

                if i == 1 then
                    ImageLabel.Size = UDim2_new_ret2;
                else
                    ImageLabel.Size = UDim2_new_ret;
                end;

                ImageLabel.ZIndex = i;
                ImageLabel.Parent = ScreenGui;
            end;

            local u70 = nil;
            local math_pow_ret = math.pow(u65, -1);

            if p63 == false then
                u70 = PreRender:Connect(function(p71) -- Line: 431
                    -- upvalues: ScreenGui (copy), u70 (ref), u68 (ref), math_pow_ret (copy), UDim2_new_ret2 (copy), u67 (copy), u66 (ref), Debris (ref), u65 (ref)
                    if ScreenGui == nil or ScreenGui.Parent == nil then
                        if u70 ~= nil then
                            u70:Disconnect();
                        end;

                        u70 = nil;

                        return;
                    end;

                    u68 = u68 + p71;
                    local math_ceil_ret = math.ceil(math_pow_ret * u68);
                    local v72 = ScreenGui:FindFirstChild((tostring(math_ceil_ret)));

                    if v72 == nil or v72.Parent == nil then
                        if u67 <= math_ceil_ret then
                            if u66 == true then
                                Debris.AddItem(ScreenGui, u67 * u65 - u68);
                            end;

                            if u70 ~= nil then
                                u70:Disconnect();
                            end;

                            u70 = nil;
                        end;

                        return;
                    end;

                    v72.Size = UDim2_new_ret2;
                end);
            else
                local u73 = {};
                local _ = PreRender:Connect(function(p74) -- Line: 459
                    -- upvalues: ScreenGui (copy), u70 (ref), u68 (ref), math_pow_ret (copy), UDim2_new_ret2 (copy), u73 (copy), u67 (copy), u66 (ref), Debris (ref), u65 (ref)
                    if ScreenGui == nil or ScreenGui.Parent == nil then
                        if u70 ~= nil then
                            u70:Disconnect();
                        end;

                        u70 = nil;

                        return;
                    end;

                    u68 = u68 + p74;
                    local math_ceil_ret = math.ceil(math_pow_ret * u68);
                    local v75 = ScreenGui:FindFirstChild((tostring(math_ceil_ret)));

                    if v75 == nil or v75.Parent == nil then
                        if u67 <= math_ceil_ret then
                            if u66 == true then
                                Debris.AddItem(ScreenGui, u67 * u65 - u68);
                            end;

                            if u70 ~= nil then
                                u70:Disconnect();
                            end;

                            u70 = nil;
                        end;
                    else
                        v75.Size = UDim2_new_ret2;

                        if not u73[v75] then
                            for i, _ in u73 do
                                i:Destroy();
                            end;

                            u73[v75] = true;
                        end;
                    end;
                end);
            end;

            return ScreenGui;
        end,

        EndImpactFrameSequences = function() -- Line: 495, Name: EndImpactFrameSequences
            -- upvalues: PlayerGui (ref)
            for _, child in PlayerGui:GetChildren() do
                if child.Name == "ImpactFrameSequence" then
                    child:Destroy();
                end;
            end;
        end,

        TweenBeamTransparency = function(p76: userdata, p77: number, p78: userdata, p79: userdata, p80: number) -- Line: 503, Name: TweenBeamTransparency
            -- upvalues: BoatTween (ref)
            if typeof(p76) == "Instance" and (p76 ~= nil and (p76.Parent ~= nil and (p76:IsA("Beam") or (p76:IsA("Trail") or p76:IsA("ParticleEmitter"))))) then
                local v81 = typeof(p77) ~= "number" and 0.63 or p77;

                if typeof(p78) ~= "EnumItem" then
                    p78 = Enum.EasingStyle.Sine;
                end;

                if typeof(p79) ~= "EnumItem" then
                    p79 = Enum.EasingDirection.Out;
                end;

                local v82 = typeof(p80) ~= "number" and 1 or p80;
                local NumberSequence_new_ret = NumberSequence.new(v82, 1);
                local v83 = BoatTween:Create(p76, {
                    Reverses = false,
                    DelayTime = 0,
                    RepeatCount = 0,
                    StepType = "Heartbeat",
                    Time = v81,
                    EasingStyle = p78.Name,
                    EasingDirection = p79.Name,
                    Goal = {
                        Transparency = NumberSequence_new_ret
                    }
                });
                v83:Play();

                return v83;
            end;
        end,

        Wind1 = function(p84, p85, p86, p87, p88, p89, p90, p91) -- Line: 536, Name: Wind1
            -- upvalues: TweenService (ref)
            local v92 = {
                X = 0,
                Y = 0,
                Z = 0
            };
            local v93 = {
                X = 0,
                Y = 0,
                Z = 0
            };
            local v94;

            if p89 then
                v94 = p84.Mesh;
            else
                v94 = p84;
            end;

            local v95;

            if p90 then
                v95 = p84.Decal;
            else
                v95 = p84;
            end;

            v92[p87] = -10 * p86;
            v93[p88] = -1.5707963267948966;
            local v96 = 0.65 / p85;
            TweenService:Create(p84, TweenInfo.new(0.85 / p85, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p84.CFrame * CFrame.new(v92.X, v92.Y, v92.Z) * CFrame.Angles(v93.X, v93.Y, v93.Z)
            }):Play();
            TweenService:Create(v95, TweenInfo.new(v96, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p91 then
                local v97;

                if p89 then
                    v97 = {
                        Scale = vector.create(p84.Mesh.Scale.X * 1.25, 0, p84.Mesh.Scale.Z * 1.25)
                    };
                else
                    v97 = {
                        Size = vector.create(p84.Size.X * 1.25, 0, p84.Size.Z * 1.25)
                    };
                end;

                TweenService:Create(v94, TweenInfo.new(v96, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v97):Play();
            end;
        end,

        Wind2 = function(p98, p99, p100, p101, p102, p103, p104) -- Line: 560, Name: Wind2
            -- upvalues: TweenService (ref)
            local v105 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p101] = -9 * p100
            };
            local v106;

            if p102 then
                v106 = p98.Mesh;
            else
                v106 = p98;
            end;

            local v107;

            if p103 then
                v107 = p98.Decal;
            else
                v107 = p98;
            end;

            TweenService:Create(p98, TweenInfo.new(0.85 / p99, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p98.CFrame * CFrame.new(v105.X, v105.Y, v105.Z)
            }):Play();
            local v108 = 0.65 / p99;
            TweenService:Create(v107, TweenInfo.new(v108, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p104 then
                local v109;

                if p102 then
                    v109 = {
                        Scale = vector.create(p98.Mesh.Scale.X * 3, 0, p98.Mesh.Scale.Z * 3)
                    };
                else
                    v109 = {
                        Size = vector.create(p98.Size.X * 3, 0, p98.Size.Z * 3)
                    };
                end;

                TweenService:Create(v106, TweenInfo.new(v108, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v109):Play();
            end;
        end,

        Wind3 = function(p110, p111, p112, p113, p114, p115) -- Line: 581, Name: Wind3
            -- upvalues: TweenService (ref)
            local v116;

            if p113 then
                v116 = p110.Mesh;
            else
                v116 = p110;
            end;

            local v117;

            if p114 then
                v117 = p110.Decal;
            else
                v117 = p110;
            end;

            local v118 = 0.65 / p111;
            TweenService:Create(v117, TweenInfo.new(v118, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p115 then
                local v119;

                if p113 then
                    v119 = {
                        Scale = p110.Mesh.Scale * p112
                    };
                else
                    v119 = {
                        Size = p110.Size * p112
                    };
                end;

                TweenService:Create(v116, TweenInfo.new(v118, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v119):Play();
            end;
        end,

        Wind4 = function(p120, p121, p122, p123, p124, p125, p126) -- Line: 598, Name: Wind4
            -- upvalues: TweenService (ref)
            local v127 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p123] = -4 * p122
            };
            local v128;

            if p124 then
                v128 = p120.Mesh;
            else
                v128 = p120;
            end;

            local v129;

            if p125 then
                v129 = p120.Decal;
            else
                v129 = p120;
            end;

            TweenService:Create(p120, TweenInfo.new(0.85 / p121, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p120.CFrame * CFrame.new(v127.X, v127.Y, v127.Z)
            }):Play();
            local v130 = 0.65 / p121;
            TweenService:Create(v129, TweenInfo.new(v130, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p126 then
                local v131;

                if p124 then
                    v131 = {
                        Scale = vector.create(p120.Mesh.Scale.X * 2, p120.Mesh.Scale.Y * 1.15, p120.Mesh.Scale.Z * 2)
                    };
                else
                    v131 = {
                        Size = vector.create(p120.Size.X * 2, p120.Size.Y * 1.15, p120.Size.Z * 2)
                    };
                end;

                TweenService:Create(v128, TweenInfo.new(v130, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v131):Play();
            end;
        end,

        Wind5 = function(p132, p133, p134, p135, p136, p137, p138, p139, p140) -- Line: 619, Name: Wind5
            -- upvalues: TweenService (ref)
            local v141 = {
                X = 0,
                Y = 0,
                Z = 0
            };
            local v142;

            if p140 then
                v142 = 6.5 * p134;
            else
                v142 = -6.5 * p134;
            end;

            v141[p135] = v142;
            local v143;

            if p137 then
                v143 = p132.Mesh;
            else
                v143 = p132;
            end;

            local v144;

            if p138 then
                v144 = p132.Decal;
            else
                v144 = p132;
            end;

            local v145 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p136] = 6
            };
            TweenService:Create(p132, TweenInfo.new(0.85 / p133, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p132.CFrame * CFrame.new(v141.X, v141.Y, v141.Z)
            }):Play();
            local v146 = 0.65 / p133;
            TweenService:Create(v144, TweenInfo.new(v146, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p139 then
                local v147;

                if p137 then
                    v147 = {
                        Scale = vector.create(p132.Mesh.Scale.X * v145.X, p132.Mesh.Scale.Y * v145.Y, p132.Mesh.Scale.Z * v145.Z)
                    };
                else
                    v147 = {
                        Size = vector.create(p132.Size.X * v145.X, p132.Size.Y * v145.Y, p132.Size.Z * v145.Z)
                    };
                end;

                TweenService:Create(v143, TweenInfo.new(v146, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v147):Play();
            end;
        end,

        Wind6 = function(p148, p149, p150, p151, p152, p153, p154) -- Line: 643, Name: Wind6
            -- upvalues: TweenService (ref)
            local v155 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p151] = -2 * p150
            };
            local v156;

            if p152 then
                v156 = p148.Mesh;
            else
                v156 = p148;
            end;

            local v157;

            if p153 then
                v157 = p148.Decal;
            else
                v157 = p148;
            end;

            TweenService:Create(p148, TweenInfo.new(0.85 / p149, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p148.CFrame * CFrame.new(v155.X, v155.Y, v155.Z)
            }):Play();
            local v158 = 0.65 / p149;
            TweenService:Create(v157, TweenInfo.new(v158, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p154 then
                local v159;

                if p152 then
                    v159 = {
                        Scale = vector.create(p148.Mesh.Scale.X, p148.Mesh.Scale.Y * 3.225, p148.Mesh.Scale.Z)
                    };
                else
                    v159 = {
                        Size = vector.create(p148.Size.X, p148.Size.Y * 3.225, p148.Size.Z)
                    };
                end;

                TweenService:Create(v156, TweenInfo.new(v158, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v159):Play();
            end;
        end,

        Wind7 = function(p160, p161, p162, p163, p164, p165, p166, p167, p168, p169) -- Line: 664, Name: Wind7
            -- upvalues: TweenService (ref)
            local v170 = {
                X = 0,
                Y = 0,
                Z = 0
            };
            local v171 = {
                X = 0,
                Y = 0,
                Z = 0
            };
            local v172;

            if p169 then
                v172 = 6.5 * p162;
            else
                v172 = -6.5 * p162;
            end;

            v170[p163] = v172;
            v171[p165] = 2.0943951023931953;
            local v173;

            if p166 then
                v173 = p160.Mesh;
            else
                v173 = p160;
            end;

            local v174;

            if p167 then
                v174 = p160.Decal;
            else
                v174 = p160;
            end;

            local v175 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p164] = 4.5
            };

            for i, _ in v175 do
                if i ~= p164 then
                    v175[i] = 1.25;
                end;
            end;

            TweenService:Create(p160, TweenInfo.new(0.85 / p161, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p160.CFrame * CFrame.new(v170.X, v170.Y, v170.Z) * CFrame.Angles(v171.X, v171.Y, v171.Z)
            }):Play();
            local v176 = 0.65 / p161;
            TweenService:Create(v174, TweenInfo.new(v176, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p168 then
                local v177;

                if p166 then
                    v177 = {
                        Scale = vector.create(p160.Mesh.Scale.X * v175.X, p160.Mesh.Scale.Y * v175.Y, p160.Mesh.Scale.Z * v175.Z)
                    };
                else
                    v177 = {
                        Size = vector.create(p160.Size.X * v175.X, p160.Size.Y * v175.Y, p160.Size.Z * v175.Z)
                    };
                end;

                TweenService:Create(v173, TweenInfo.new(v176, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v177):Play();
            end;
        end,

        Wind8 = function(p178, p179, p180, p181, p182, p183, p184, p185, p186) -- Line: 696, Name: Wind8
            -- upvalues: TweenService (ref)
            local v187 = {
                X = 0,
                Y = 0,
                Z = 0
            };
            local v188;

            if p186 then
                v188 = -4 * p180;
            else
                v188 = 4 * p180;
            end;

            v187[p181] = v188;
            local v189;

            if p183 then
                v189 = p178.Mesh;
            else
                v189 = p178;
            end;

            local v190;

            if p184 then
                v190 = p178.Decal;
            else
                v190 = p178;
            end;

            local v191 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p182] = 1.45
            };

            for i, _ in v191 do
                if i ~= p182 then
                    v191[i] = 3.5;
                end;
            end;

            TweenService:Create(p178, TweenInfo.new(0.85 / p179, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                CFrame = p178.CFrame * CFrame.new(v187.X, v187.Y, v187.Z)
            }):Play();
            local v192 = 0.65 / p179;
            TweenService:Create(v190, TweenInfo.new(v192, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p185 then
                local v193;

                if p183 then
                    v193 = {
                        Scale = vector.create(p178.Mesh.Scale.X * v191.X, p178.Mesh.Scale.Y * v191.Y, p178.Mesh.Scale.Z * v191.Z)
                    };
                else
                    v193 = {
                        Size = vector.create(p178.Size.X * v191.X, p178.Size.Y * v191.Y, p178.Size.Z * v191.Z)
                    };
                end;

                TweenService:Create(v189, TweenInfo.new(v192, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v193):Play();
            end;
        end,

        Wind9 = function(p194, p195, p196, p197, p198, p199, p200, p201) -- Line: 725, Name: Wind9
            -- upvalues: TweenService (ref)
            local v202;

            if p198 then
                v202 = p194.Mesh;
            else
                v202 = p194;
            end;

            local v203;

            if p199 then
                v203 = p194.Decal;
            else
                v203 = p194;
            end;

            local v204 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p197] = p201 and 3.12413936106985 or -3.12413936106985
            };
            local v205 = 0.65 / p195;
            TweenService:Create(p194, TweenInfo.new(1.25 / p195, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p194.CFrame * CFrame.Angles(v204.X, v204.Y, v204.Z)
            }):Play();
            TweenService:Create(v203, TweenInfo.new(v205, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p200 then
                local v206;

                if p198 then
                    v206 = {
                        Scale = p194.Mesh.Scale * p196
                    };
                else
                    v206 = {
                        Size = p194.Size * p196
                    };
                end;

                TweenService:Create(v202, TweenInfo.new(v205, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v206):Play();
            end;
        end,

        Wind10 = function(p207, p208, p209, p210, p211, p212, p213, p214) -- Line: 748, Name: Wind10
            -- upvalues: TweenService (ref)
            local v215 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p210] = -4 * p209
            };
            local v216;

            if p212 then
                v216 = p207.Mesh;
            else
                v216 = p207;
            end;

            local v217;

            if p213 then
                v217 = p207.Decal;
            else
                v217 = p207;
            end;

            local v218 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p211] = 0.25
            };

            for i, _ in v218 do
                if i ~= p211 then
                    v218[i] = 2;
                end;
            end;

            local v219 = 0.65 / p208;
            TweenService:Create(p207, TweenInfo.new(0.85 / p208, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p207.CFrame * CFrame.new(v215.X, v215.Y, v215.Z)
            }):Play();
            TweenService:Create(v217, TweenInfo.new(v219, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p214 then
                local v220;

                if p212 then
                    v220 = {
                        Scale = vector.create(p207.Mesh.Scale.X * v218.X, p207.Mesh.Scale.Y * v218.Y, p207.Mesh.Scale.Z * v218.Z)
                    };
                else
                    v220 = {
                        Size = vector.create(p207.Size.X * v218.X, p207.Size.Y * v218.Y, p207.Size.Z * v218.Z)
                    };
                end;

                TweenService:Create(v216, TweenInfo.new(v219, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v220):Play();
            end;
        end,

        Wind11 = function(p221, p222, p223, p224, p225, p226, p227, p228, p229) -- Line: 776, Name: Wind11
            -- upvalues: TweenService (ref)
            local v230 = {
                X = 0,
                Y = 0,
                Z = 0
            };
            local v231 = {
                X = 0,
                Y = 0,
                Z = 0
            };
            local v232;

            if p227 then
                v232 = p221.Mesh;
            else
                v232 = p221;
            end;

            local v233;

            if p228 then
                v233 = p221.Decal;
            else
                v233 = p221;
            end;

            local v234 = {
                X = 0,
                Y = 0,
                Z = 0,
                [p226] = 1.05
            };

            for i, _ in v234 do
                if i ~= p226 then
                    v234[i] = 1.5;
                end;
            end;

            v230[p224] = -10 * p223;
            v231[p225] = -1.5707963267948966;
            local v235 = 0.65 / p222;
            TweenService:Create(p221, TweenInfo.new(0.85 / p222, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                CFrame = p221.CFrame * CFrame.new(v230.X, v230.Y, v230.Z) * CFrame.Angles(v231.X, v231.Y, v231.Z)
            }):Play();
            TweenService:Create(v233, TweenInfo.new(v235, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();

            if p229 then
                local v236;

                if p227 then
                    v236 = {
                        Scale = vector.create(p221.Mesh.Scale.X * v234.X, p221.Mesh.Scale.Y * v234.Y, p221.Mesh.Scale.Z * v234.Z)
                    };
                else
                    v236 = {
                        Size = vector.create(p221.Size.X * v234.X, p221.Size.Y * v234.Y, p221.Size.Z * v234.Z)
                    };
                end;

                TweenService:Create(v232, TweenInfo.new(v235, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v236):Play();
            end;
        end
    };
end;