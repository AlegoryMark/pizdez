-- ModuleScript: Utilities
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Utilities

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
game:GetService("RunService");
game:GetService("ContentProvider");
game:GetService("InsertService");
game:GetService("MarketplaceService");
local script_Debris = require(script.Debris);

local function lerp(p1, p2, p3) -- Line: 12
    return p1 + (p2 - p1) * p3;
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map };
local _ = Players.LocalPlayer;
local u4 = {
    RaycastParams = {
        Map = function() -- Line: 25, Name: Map
            local RaycastParams_new_ret2 = RaycastParams.new();
            RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret2.FilterDescendantsInstances = { workspace.Map };

            return RaycastParams_new_ret2;
        end
    }
};

function u4.RequestRaycastParams(p5) -- Line: 34
    -- upvalues: u4 (copy)
    assert(u4.RaycastParams[p5], "Requested raycast params does not exist - " .. p5);

    return u4.RaycastParams[p5] ~= nil and u4.RaycastParams[p5]() or nil;
end;

function u4.GetTween(p6, p7) -- Line: 39
    local info = p6:FindFirstChild("info");
    local goal = p6:FindFirstChild("goal");
    local u8 = {};

    if not info then
        warn("no info");

        return;
    end;

    if goal then
        local function createinfo(p9) -- Line: 54
            -- upvalues: info (copy)
            local v10 = p9:FindFirstChild("info") and p9:FindFirstChild("info"):GetAttributes() or info:GetAttributes();

            return TweenInfo.new(v10.time, Enum.EasingStyle[v10.style], Enum.EasingDirection[v10.direction], tonumber(v10.Repeat), v10.reverse, (tonumber(v10.delay)));
        end;

        for _, child in goal:GetChildren() do
            if not child:IsA("Folder") then
                return;
            end;

            local v11 = createinfo(child);
            local v12;

            if child.Name == "Part" or child.Name == "MeshPart" then
                v12 = child:GetAttributes();
            else
                v12 = false;
            end;

            if v12 then
                v12.CFrame = p6.CFrame * v12.CFrame;
            end;

            local game_TweenService = game.TweenService;
            local v13 = p6:FindFirstChildOfClass(child.Name) or p6;

            if p6:FindFirstChildOfClass(child.Name) or not v12 then
                v12 = child:GetAttributes();
            end;

            local v14 = game_TweenService:Create(v13, v11, v12);
            u8[child.Name .. "Tween"] = v14;
        end;

        return {
            tweens = u8,

            play = function() -- Line: 79, Name: play
                -- upvalues: u8 (copy)
                for _, v in u8 do
                    v:Play();
                end;
            end
        };
    end;

    warn("no goal");
end;

function u4.Debris(...) -- Line: 87
    -- upvalues: script_Debris (copy)
    return script_Debris:AddItem(...);
end;

function u4.CreateOrgin(p15, p16) -- Line: 92
    local Position = p15.Position;
    local v17 = workspace:Raycast(Position, Vector3.new(0, -15, 0), p16);

    if v17 then
        local _ = v17.Instance;
    end;

    return Position, p15, v17;
end;

function u4.ImpactFrames(p18) -- Line: 102
    -- upvalues: TweenService (copy)
    local u19 = p18.Number == nil and 0.025 or (p18.Number or 0.025);
    local u20 = p18.DisableTween or false;
    local u21 = {};

    for _, child in pairs(p18.Folder:GetChildren()) do
        u21[tonumber(child.Name)] = child;
    end;

    local BlurEffect = Instance.new("BlurEffect", workspace.CurrentCamera);
    BlurEffect.Size = p18.Blur or 0;
    task.spawn(function() -- Line: 116
        -- upvalues: u21 (copy), u20 (copy), u19 (copy), TweenService (ref), BlurEffect (copy)
        for _, v in ipairs(u21) do
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v22 = v:Clone();
            v22.Parent = workspace_CurrentCamera;

            if u20 then
                task.wait(u19);
                v22:Destroy();
            else
                local v23 = TweenService:Create(v22, TweenInfo.new(u19, Enum.EasingStyle.Sine), {
                    Brightness = 0,
                    Contrast = 0,
                    Saturation = 0,
                    TintColor = Color3.new(1, 1, 1)
                });
                v23:Play();
                v23.Completed:Wait();
                v22:Destroy();
            end;
        end;

        BlurEffect:Destroy();
    end);
end;

function u4.TweenModelSize(u24: userdata, p25: number, p26: userdata) -- Line: 144
    local v27 = p26.Time or 0.5;
    local v28 = p26.Style or "Sine";
    local v29 = p26.Direction or "Out";
    local v30 = p26.StartSize or u24:GetScale();
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = v30;
    local u32 = NumberValue.Changed:Connect(function(p31) -- Line: 155
        -- upvalues: u24 (copy)
        u24:ScaleTo(p31);
    end);
    local u33 = game:GetService("TweenService"):Create(NumberValue, TweenInfo.new(v27, Enum.EasingStyle[v28], Enum.EasingDirection[v29]), {
        Value = p25
    });
    u33:Play();
    local u34 = nil;
    u34 = u33.Completed:Connect(function() -- Line: 162
        -- upvalues: NumberValue (copy), u34 (ref), u32 (copy)
        NumberValue:Destroy();
        u34:Disconnect();
        u32:Disconnect();
    end);

    return {
        Cancel = function() -- Line: 170, Name: Cancel
            -- upvalues: u33 (copy)
            u33:Cancel();
        end,

        Pause = function() -- Line: 174, Name: Pause
            -- upvalues: u33 (copy)
            u33:Pause();
        end,

        Play = function() -- Line: 178, Name: Play
            -- upvalues: u33 (copy)
            u33:Play();
        end,

        tween = u33
    };
end;

function u4.TweenNumberSequence(p35, p36, p37, p38, p39, p40, p41, p42) -- Line: 187
    local v43;

    if p35 then
        v43 = typeof(p35) == "NumberSequence";
    else
        v43 = p35;
    end;

    assert(v43, "Invalid numberSequence");
    local v44;

    if p36 then
        v44 = typeof(p36) == "NumberSequence";
    else
        v44 = p36;
    end;

    assert(v44, "Invalid targetSequence");
    local v45;

    if p37 then
        if type(p37) == "number" then
            v45 = p37 > 0;
        else
            v45 = false;
        end;
    else
        v45 = p37;
    end;

    assert(v45, "Invalid smoothness");
    local v46;

    if p38 then
        if type(p38) == "number" then
            v46 = p38 > 0;
        else
            v46 = false;
        end;
    else
        v46 = p38;
    end;

    assert(v46, "Invalid timeTaken");
    local v47 = type(p39[p40]) == "userdata";
    assert(v47, "Invalid objectToUpdate");
    local v48;

    if p40 then
        v48 = type(p40) == "string";
    else
        v48 = p40;
    end;

    assert(v48, "Invalid propertyName");
    local Keypoints = p36.Keypoints;
    local u49 = {};
    local u50 = {};
    local u51 = {};

    for _, v in ipairs(p35.Keypoints) do
        table.insert(u49, v.Time);
        table.insert(u50, v.Value);
        table.insert(u51, v.Envelope);
    end;

    local function updateNumberSequence(p52) -- Line: 207
        -- upvalues: u49 (copy), Keypoints (copy), u50 (copy), u51 (copy)
        local v53 = {};

        for i, v in ipairs(u49) do
            local math_abs_ret = math.abs(v - Keypoints[1].Time);
            local v54 = i;
            local v55 = v;
            local v56 = 1;

            for i2, v2 in ipairs(Keypoints) do
                local math_abs_ret2 = math.abs(v55 - v2.Time);

                if math_abs_ret2 < math_abs_ret then
                    v56 = i2;
                    math_abs_ret = math_abs_ret2;
                end;
            end;

            local v57 = u50[v54];
            local v58 = u51[v54];
            table.insert(v53, NumberSequenceKeypoint.new(v55, v57 + (Keypoints[v56].Value - v57) * p52, v58 + (Keypoints[v56].Envelope - v58) * p52));
        end;

        return NumberSequence.new(v53);
    end;

    for i = 0, 1, 1 / (p37 * p38) do
        p39[p40] = updateNumberSequence((game.TweenService:GetValue(i, p41, p42)));
        task.wait(1 / p37);
        local _ = i;
    end;

    local v59 = {};

    for _, v in ipairs(u49) do
        local math_abs_ret = math.abs(v - Keypoints[1].Time);
        local v60 = v;
        local v61 = 1;

        for i, v2 in ipairs(Keypoints) do
            local math_abs_ret2 = math.abs(v60 - v2.Time);

            if math_abs_ret2 < math_abs_ret then
                v61 = i;
                math_abs_ret = math_abs_ret2;
            end;
        end;

        local Value = Keypoints[v61].Value;
        local _ = Keypoints[v61].Envelope;
        table.insert(v59, NumberSequenceKeypoint.new(v60, Value, Value));
    end;

    p39[p40] = NumberSequence.new(v59);
end;

function u4.Weld(p62, p63, p64) -- Line: 257
    local Weld = Instance.new("Weld");
    Weld.Parent = p63;
    Weld.Part0 = p62;
    Weld.Part1 = p63;
    Weld.C0 = p64 or CFrame.new(0, 0, 0);

    return Weld;
end;

function u4.PlayFlipbook(p65: any, u66: table, u67: number, u68: any, u69: number, u70: boolean) -- Line: 268
    local u71 = p65:FindFirstChildOfClass("Decal");

    if u71 and u66 then
        if u68 then
            u68(u71);
        end;

        task.spawn(function() -- Line: 275
            -- upvalues: u69 (copy), u66 (copy), u71 (copy), u70 (copy), u68 (copy), u67 (copy)
            for i = 1, u69 do
                local v72 = u66[i];

                if not v72 then
                    break;
                end;

                u71.Texture = v72;

                if u70 == true then
                    u68(i, u71);
                end;

                task.wait(u67);
                local _ = i;
            end;

            u71.Texture = "";
        end);
    end;
end;

function u4.TweenFlipbook(u73: userdata, u74: any, p75: any, u76: any) -- Line: 297
    -- upvalues: TweenService (copy)
    local v77 = p75 or TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    u73:IsA("ImageLabel");

    local function updateTexture(p78) -- Line: 305
        -- upvalues: u73 (copy), u74 (copy)
        local v79;

        if u73:IsA("ImageLabel") then
            v79 = u73;
        else
            v79 = u73:FindFirstChildOfClass("Decal");
        end;

        local v80 = v79 and u74[p78];

        if v80 then
            if not u73:IsA("ImageLabel") then
                v79.Texture = v80;

                return;
            end;

            v79.Image = v80;
        end;
    end;

    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    local v81 = TweenService:Create(NumberValue, v77, {
        Value = #u74
    });
    v81:Play();
    local u85 = NumberValue.Changed:Connect(function(p82) -- Line: 330
        -- upvalues: u73 (copy), u74 (copy)
        local math_floor_ret = math.floor(p82);
        local v83;

        if u73:IsA("ImageLabel") then
            v83 = u73;
        else
            v83 = u73:FindFirstChildOfClass("Decal");
        end;

        local v84 = v83 and u74[math_floor_ret];

        if v84 then
            if not u73:IsA("ImageLabel") then
                v83.Texture = v84;

                return;
            end;

            v83.Image = v84;
        end;
    end);
    local u86 = nil;
    u86 = v81.Completed:Connect(function() -- Line: 333
        -- upvalues: NumberValue (copy), u76 (copy), u85 (copy), u86 (ref)
        NumberValue:Destroy();

        if u76 then
            u76();
        end;

        u85:Disconnect();
        u86:Disconnect();
    end);

    return v81;
end;

function u4.GetFXDescendants(p87) -- Line: 344
    local v88 = {};

    for _, descendant in p87:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trial")) then
            table.insert(v88, descendant);
        end;
    end;

    return v88;
end;

function u4.ChangeFXColor(p89, p90) -- Line: 354
    if p89:IsA("PointLight") or (p89:IsA("SpotLight") or p89:IsA("SurfaceLight")) then
        p89.Color = p90;

        return;
    end;

    if p89:IsA("ParticleEmitter") or (p89:IsA("Beam") or p89:IsA("Trial")) then
        p89.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p90), ColorSequenceKeypoint.new(1, p90) });
    end;
end;

function u4.GroundColor(p91) -- Line: 365
    if not p91:IsA("BasePart") then
        p91 = p91.Parent;
    end;

    local RaycastParams_new_ret2 = RaycastParams.new();
    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret2.FilterDescendantsInstances = { workspace.Map };
    local v92 = workspace:Raycast(p91.Position + Vector3.new(0, 5, 0), Vector3.new(0, -10, 0), RaycastParams_new_ret2);

    if not v92 then
        return;
    end;

    local l_next = next;
    local Descendants, v93 = p91:GetDescendants();

    local function ChangeColor(p94, p95) -- Line: 380
        p94.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p95), ColorSequenceKeypoint.new(1, p95) });
    end;

    for _, v in l_next, Descendants, v93 do
        if (v.Name == "AfterSmoke" or (v.Name == "Smoke" or v:GetAttribute("FxSmoke"))) and (v:IsA("ParticleEmitter") or (v:IsA("Beam") or (v:IsA("Trail") or (v:IsA("PointLight") or v:IsA("BasePart"))))) then
            ChangeColor(v, v92.Instance.Color);
        end;
    end;
end;

function u4.AttachVFX(p96, p97) -- Line: 400
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = p97;

    for _, v in p96 do
        if v and v.Parent then
            v:Clone().Parent = Attachment;
        end;
    end;

    return Attachment;
end;

function u4.SwapParents(p98, p99) -- Line: 412
    local v100 = {};

    for _, v in p98 do
        if v and v.Parent then
            local v101 = v:Clone();
            table.insert(v100, v101);
            v101.Parent = p99;
        end;
    end;

    return v100;
end;

function u4.GroupFX(p102) -- Line: 424
    local Model = Instance.new("Model");

    for _, v in p102 do
        local v103;

        if v.Parent == workspace.Thrown then
            v103 = v;
        else
            v103 = v:Clone() or v;
        end;

        if v103 then
            v103.Parent = Model;
        end;
    end;

    return Model;
end;

function u4.VFXHandle(u104, p105) -- Line: 435
    -- upvalues: u4 (copy), TweenService (copy)
    if u104 then
        local v106 = typeof(u104) == "table";

        if p105.Debris then
            if v106 then
                for _, v in u104 do
                    u4.Debris(v, p105.Debris);
                end;
            else
                u4.Debris(u104, p105.Debris);
            end;
        end;

        if p105.Toggle then
            if typeof(p105.Toggle) == "table" then
                for _, v in v106 and u104 and u104 or u104:GetDescendants() do
                    if v:IsA("ParticleEmitter") and table.find(p105.Toggle, "ParticleEmitter") or (v:IsA("Beam") and table.find(p105.Toggle, "Beam") or v:IsA("Trial") and table.find(p105.Toggle, "Trail")) then
                        v.Enabled = p105.Toggle[1] == "On";
                    end;

                    if v:IsA("PointLight") or (v:IsA("SpotLight") or v:IsA("SurfaceLight")) then
                        TweenService:Create(v, TweenInfo.new(p105.Debris or 1, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                    end;
                end;
            else
                for _, v in v106 and u104 and u104 or u104:GetDescendants() do
                    if v:IsA("ParticleEmitter") or (v:IsA("Beam") or v:IsA("Trial")) then
                        v.Enabled = p105.Toggle == "On";
                    end;

                    if v:IsA("PointLight") or (v:IsA("SpotLight") or v:IsA("SurfaceLight")) then
                        TweenService:Create(v, TweenInfo.new(p105.Debris or 1, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                    end;
                end;
            end;
        end;

        if typeof(p105.Toggle) ~= "table" and p105.Emit then
            for _, v in v106 and u104 and u104 or u104:GetDescendants() do
                local Attributes = v:GetAttributes();

                if Attributes and not v:GetAttribute("Disabled") then
                    if v:IsA("ParticleEmitter") then
                        local u107 = Attributes.EmitDuration or 0;
                        task.delay(Attributes.EmitDelay, function() -- Line: 486
                            -- upvalues: u107 (copy), v (copy), Attributes (copy)
                            if u107 > 0 then
                                task.defer(function() -- Line: 488
                                    -- upvalues: v (ref), u107 (ref)
                                    v.Enabled = true;
                                    task.wait(u107);
                                    v.Enabled = false;
                                end);

                                return;
                            end;

                            v:Emit(Attributes.EmitCount);
                        end);
                    end;

                    if v:IsA("PointLight") or (v:IsA("SpotLight") or v:IsA("SurfaceLight")) then
                        local _ = v.Brightness;
                        TweenService:Create(v, TweenInfo.new(Attributes.TweenTime or 1, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                    end;
                end;
            end;
        end;

        return {
            EditColor = function(p108, p109) -- Line: 507, Name: EditColor
                -- upvalues: u4 (ref), u104 (copy)
                if p108 == "All" then
                    p108 = u4.GetFXDescendants(u104) or p108;
                end;

                if type(p108) == "table" then
                    for _, v in p108 do
                        if p109.Color == "GroundColor" then
                            u4.GroundColor(v);
                        else
                            u4.ChangeFXColor(v, p109.Color);
                        end;
                    end;

                    return;
                end;

                if p109.Color == "GroundColor" then
                    u4.GroundColor(p108);

                    return;
                end;

                u4.ChangeFXColor(p108, p109.Color);
            end,

            EditProperties = function(p110: any, p111: userdata) -- Line: 526, Name: EditProperties
                -- upvalues: u4 (ref), u104 (copy)
                if p110 == "All" then
                    p110 = u4.GetFXDescendants(u104) or p110;
                end;

                if type(p110) == "table" then
                    for _, v in p110 do
                        local v112 = v;

                        for i, v2 in p111 do
                            if v112 and v112[i] then
                                v112[i] = v2;
                            end;
                        end;
                    end;

                    return;
                end;

                for i, v in p111 do
                    if i and i[i] then
                        i[i] = v;
                    end;
                end;
            end
        };
    end;
end;

function u4.AlignGroup(p113: any, p114: any, p115: boolean?, p116: any) -- Line: 550
    -- upvalues: RaycastParams_new_ret (copy)
    if p114 then
        p113:PivotTo(p114);
    end;

    local v117 = {};

    for _, descendant in p113:GetDescendants() do
        if descendant:IsA("BasePart") and descendant:GetAttribute("Grounded") then
            local v118 = workspace:Raycast(descendant.Position + Vector3.new(0, 2, 0), Vector3.new(-0, -10, -0), p116 or RaycastParams_new_ret);

            if v118 or not p115 then
                if v118 then
                    descendant.CFrame = descendant.CFrame - descendant.Position + v118.Position;
                else
                    v117[descendant] = v118 ~= nil;
                end;
            else
                descendant:Destroy();
            end;
        end;
    end;

    return p113, v117;
end;

return u4;