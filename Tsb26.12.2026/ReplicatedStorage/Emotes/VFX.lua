-- ModuleScript: VFX
-- Path: ReplicatedStorage/Emotes/VFX

-- Decompiled with Potassium's decompiler.

local script_RealAssets = script.RealAssets;
local TweenService = game:GetService("TweenService");
local v1 = game:GetService("RunService"):IsClient();
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
local u2 = {};
setmetatable(u2, {
    __index = function(p3, p4) -- Line: 93, Name: __index
        local v5 = nil;

        for _, child in pairs(script.VfxMods:GetChildren()) do
            if child:IsA("ModuleScript") and tostring(child) == p4 then
                v5 = child;
            end;
        end;

        if v5 then
            p3[p4] = require(v5);

            return p3[p4];
        end;
    end
});

function shared.NerfVfx(p6) -- Line: 106
    local v7 = p6.RateNerf or 1.5;
    local v8 = p6.EmitCountNerf or 1.5;
    local v9 = not (p6.Char == game.Players.LocalPlayer.Character);
    local Script = p6.Script;

    if Script:GetAttribute("RateNerf") then
        v7 = Script:GetAttribute("RateNerf");
    end;

    if Script:GetAttribute("EmitCountNerf") then
        v8 = Script:GetAttribute("EmitCountNerf");
    end;

    if Script:GetAttribute("DidNerf") == true == v9 then
        return;
    end;

    Script:SetAttribute("DidNerf", v9);

    for _, descendant in pairs(Script:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if v9 then
                descendant.Rate = descendant.Rate / v7;

                if descendant:GetAttribute("EmitCount") and (typeof(descendant:GetAttribute("EmitCount")) == "number" and descendant:GetAttribute("EmitCount") / v8 > 0) then
                    descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") / v8);
                end;
            else
                descendant.Rate = descendant.Rate * v7;

                if descendant:GetAttribute("EmitCount") and typeof(descendant:GetAttribute("EmitCount")) == "number" then
                    descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") * v8);
                end;
            end;
        end;
    end;
end;

if v1 then
    for i, v in pairs({
        Boundless = {
            RateNerf = 2.5,
            EmitCountNerf = 2.5
        },
        FS = {
            RateNerf = 2.15,
            EmitCountNerf = 2.5
        },
        Evolved = {
            RateNerf = 1.75,
            EmitCountNerf = 1.75
        },
        Flasher = {
            RateNerf = 2,
            EmitCountNerf = 2
        },
        Emerge = {
            RateNerf = 2,
            EmitCountNerf = 2
        },
        Electric = {
            RateNerf = 3,
            EmitCountNerf = 3
        },
        LifeformVfx = {
            RateNerf = 2,
            EmitCountNerf = 2
        },
        TrueRage = {
            RateNerf = 4,
            EmitCountNerf = 4
        }
    }) do
        local v10 = script.VfxMods[tostring(i)];
        v10:SetAttribute("RateNerf", v.RateNerf);
        v10:SetAttribute("EmitCountNerf", v.EmitCountNerf);
    end;
end;

local function u13(p11, p12) -- Line: 190
    for _, child in pairs(p11:GetChildren()) do
        if tostring(child) == tostring(p12) then
            return child;
        end;
    end;
end;

function shared.smoothout(p14, u15) -- Line: 225
    -- upvalues: TweenService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local u16 = p14 or workspace_CurrentCamera.CFrame;
    local u17 = {
        Timeduration = 1,
        EasingStyle = Enum.EasingStyle.Exponential,
        EasingDirection = Enum.EasingDirection.Out
    };
    tick();
    local os_clock_ret = os.clock();
    game:GetService("RunService"):BindToRenderStep("CutsceneCameraSmoothOut" .. os_clock_ret, Enum.RenderPriority.Camera.Value, function() -- Line: 243
        -- upvalues: workspace_CurrentCamera (copy), os_clock_ret (copy), u15 (copy), u16 (ref), TweenService (ref), u17 (copy)
        local CFrame = workspace_CurrentCamera.CFrame;
        local v18 = (os.clock() - os_clock_ret) / (u15 or 0.55);

        if v18 >= 1.1 then
            game:GetService("RunService"):UnbindFromRenderStep("CutsceneCameraSmoothOut" .. os_clock_ret);

            return;
        end;

        local v19 = shared.shakes or { 0, 0, 0 };
        workspace_CurrentCamera.CFrame = u16:Lerp(CFrame + Vector3.new(v19[1], v19[2], v19[3]) / 1.15, TweenService:GetValue(v18, u17.EasingStyle, u17.EasingDirection));
    end);
    local Custom = Enum.CameraType.Custom;

    if shared.isconsole or shared.ismobile then
        Custom = Enum.CameraType.Track;
    end;

    local Character = game.Players.LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    workspace_CurrentCamera.CameraType = Custom;

    if Character then
        workspace_CurrentCamera.CameraSubject = Character;
    end;

    print(workspace_CurrentCamera.CameraType);
    shared.SetCore(true, nil, true);
end;

local u20 = nil;
local u21 = nil;

local function cutsceneEvent(...) -- Line: 277
    -- upvalues: u21 (ref), u20 (ref)
    if not u21 then
        u21 = require(script.Cutscene)(u20);
    end;

    return u21(...);
end;

local v22 = {
    [191] = {
        fov = 50,
        style = Enum.EasingStyle.Linear
    },
    [235] = {
        fov = 50,
        style = Enum.EasingStyle.Quad,
        dir = Enum.EasingDirection.InOut
    },
    [279] = {
        fov = 65
    },
    [421] = {
        fov = 45,
        style = Enum.EasingStyle.Linear
    },
    [513] = {
        fov = 45,
        style = Enum.EasingStyle.Quad,
        dir = Enum.EasingDirection.In
    },
    [530] = {
        fov = 20,
        style = Enum.EasingStyle.Linear
    },
    [576] = {
        fov = 20,
        style = Enum.EasingStyle.Circular,
        dir = Enum.EasingDirection.In
    },
    [600] = {
        fov = 54,
        style = Enum.EasingStyle.Linear
    },
    [749] = {
        fov = 54,
        style = Enum.EasingStyle.Quart,
        dir = Enum.EasingDirection.InOut
    },
    [790] = {
        fov = 40,
        style = Enum.EasingStyle.Quart,
        dir = Enum.EasingDirection.In
    },
    [801] = {
        fov = 70,
        style = Enum.EasingStyle.Linear
    }
};

function shared.CutsceneEvent(p23) -- Line: 300
    -- upvalues: cutsceneEvent (copy)
    return cutsceneEvent(p23);
end;

local function u27(p24, p25) -- Line: 304
    local v26 = "rbxassetid://" .. tostring(p25);

    for _, v in pairs(p24:GetPlayingAnimationTracks()) do
        if v.Animation.AnimationId == v26 or v.Animation.AnimationId == p25 then
            return v;
        end;
    end;
end;

local function u32(p28, p29, p30) -- Line: 375
    -- upvalues: RaycastParams_new_ret (copy)
    if not (p28 and p28.Parent) then
        return;
    end;

    game.Debris:AddItem(p28, 30);

    for _, descendant in pairs(p28:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and not (p30 and (p30.Exclude and descendant.Parent == p30.Exclude)) then
            local v31 = string.lower(descendant.Name) == "smoke" and p29 and workspace:Raycast(p29.PrimaryPart.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

            if v31 then
                descendant.Color = ColorSequence.new(v31.Instance.Color);
            end;

            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
        end;
    end;
end;

local function u35(u33) -- Line: 470
    local anim = u33.anim;
    local _ = u33.Stop;

    for i, v in pairs(u33.markers) do
        local u34 = nil;
        u34 = anim:GetMarkerReachedSignal(i):Connect(function() -- Line: 477
            -- upvalues: anim (copy), u33 (copy), u34 (ref), v (copy)
            if anim.IsPlaying then
                if not u33.DontDisconnectMarkers then
                    u34:Disconnect();
                end;

                return v(u33.sendingdata);
            end;
        end);
        table.insert(u33.cleanup, u34);
        task.delay(20, function() -- Line: 490
            -- upvalues: u34 (ref)
            if u34 then
                u34:Disconnect();
            end;
        end);
    end;
end;

u20 = {
    globalstop = nil,
    realAssets = script_RealAssets,
    ts = TweenService,
    tween = TweenService,
    IS_CLIENT = v1,
    params = RaycastParams_new_ret,
    all = u2,
    returnBodyPart = u13,

    shake = function(p36, p37, p38) -- Line: 198
        for _, v in pairs(p36) do
            if v == game.Players.LocalPlayer.Character then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = p37,
                    Last = p38 or nil
                });

                return;
            end;
        end;
    end,

    solve = function(p39, p40) -- Line: 213
        return 1 - ((1 - p39) ^ (1 / p40)) ^ p40;
    end,

    lerp = function(p41, p42, p43) -- Line: 220
        return p41 + (p42 - p41) * p43;
    end,

    cutsceneEvent = cutsceneEvent,
    Yog = v22,
    returnAnim = u27,

    parent = function(u44, p45, p46) -- Line: 315
        local PrimaryPart = u44.PrimaryPart;
        local v47 = p45:Clone();
        game.Debris:AddItem(v47, 10);
        v47.Parent = workspace.Thrown;

        local function v49(p48) -- Line: 327
            -- upvalues: PrimaryPart (copy), u44 (copy)
            local CFrame = PrimaryPart.CFrame;

            if u44:GetAttribute("ForcedCFrame") and typeof(u44:GetAttribute("ForcedCFrame")) == "CFrame" then
                CFrame = u44:GetAttribute("ForcedCFrame");
            end;

            p48.CFrame = CFrame * p48:GetAttribute("Offset");
        end;

        if (p46 or {}).all then
            for _, descendant in pairs(v47:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    v49(descendant);
                end;
            end;

            return v47;
        end;

        v49(v47);

        return v47;
    end,

    returnAsset = function(p50, p51) -- Line: 351
        if workspace.Thrown:FindFirstChild(p50) then
            local v52 = workspace.Thrown:FindFirstChild(p50);

            if v52:GetAttribute("Ownership") == tostring(p51) then
                return v52;
            end;
        end;

        for _, child in pairs(workspace.Thrown:GetChildren()) do
            if tostring(child) == p50 and child:GetAttribute("Ownership") == tostring(p51) then
                return child;
            end;
        end;
    end,

    enable = function(p53, p54) -- Line: 367
        for _, descendant in pairs(p53:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p54;
            end;
        end;
    end,

    emitAll = u32,

    parentBeams = function(p55, p56, p57) -- Line: 406
        local v58 = nil;
        local v59 = nil;

        for _, child in pairs(p56.Part:GetChildren()) do
            if child:IsA("Attachment") then
                local v60 = child:Clone();
                v60.Parent = p55;
                game.Debris:AddItem(v60, 10);

                if tostring(v60) == "Attachment1" then
                    v59 = v60;
                else
                    v58 = v60;
                end;
            end;
        end;

        for _, child in pairs(p56.Part:GetChildren()) do
            if child:IsA("Beam") then
                local u61 = child:Clone();
                game.Debris:AddItem(u61, 10);
                u61.Parent = p55;
                u61.Attachment0 = v58;
                u61.Attachment1 = v59;
                u61.Enabled = true;
                task.delay(p57, function() -- Line: 434
                    -- upvalues: u61 (copy)
                    if u61 and u61.Parent then
                        u61.Enabled = false;
                    end;
                end);
            end;
        end;
    end,

    mainfunc = function(p62) -- Line: 443
        -- upvalues: u32 (copy)
        local v63 = p62.Part:Clone();
        table.insert(p62.cleanup, v63);
        v63.Parent = workspace.Thrown;
        v63.CFrame = p62.CFrame;
        u32(v63, p62.Char);
        game.Debris:AddItem(v63, 5);

        if p62.TempWc then
            v63.Anchored = false;
            v63.Massless = true;
            v63.CanCollide = false;
            v63.CanTouch = false;
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = p62.WeldData.Part0 or p62.Char.PrimaryPart;
            WeldConstraint.Part1 = v63;
            WeldConstraint.Parent = v63;
            game.Debris:AddItem(WeldConstraint, p62.WeldData.DeletionTime);
        end;
    end,

    markerBind = u35,
    meshesMod = require(script.VfxMods.meshes),
    script = script
};
local u64 = {};
local Defs = script:WaitForChild("Defs");
local u69 = setmetatable({}, {
    __index = function(p65, p66) -- Line: 509, Name: __index
        -- upvalues: Defs (copy), u64 (copy), u20 (ref)
        if typeof(p66) ~= "string" then
            return nil;
        end;

        local v67 = Defs:FindFirstChild(u64[p66] or p66);

        if not v67 then
            return nil;
        end;

        local v68 = require(v67)(u20);
        rawset(p65, p66, v68);

        return v68;
    end
});
local u70 = {};

if game:GetService("RunService"):IsClient() then
    game.Players.PlayerRemoving:Connect(function(p71) -- Line: 526
        -- upvalues: u70 (copy)
        if u70[p71] then
            local v72 = u70[p71];

            for _, v in pairs(v72.cleanup) do
                if typeof(v) == "RBXScriptConnection" then
                    v:Disconnect();
                elseif typeof(v) == "thread" then
                    task.cancel(v);
                elseif typeof(v) == "Instance" then
                    if v:GetAttribute("DelayDeletion") then
                        game.Debris:AddItem(v, v:GetAttribute("DelayDeletion"));
                    else
                        v:Destroy();
                    end;
                end;
            end;

            for _, v in pairs(v72.tasks) do
                task.cancel(v);
            end;

            u70[p71] = nil;
        end;
    end);
end;

function u69.MainFunction(p73, u74) -- Line: 557
    -- upvalues: u69 (copy), u27 (copy), u70 (copy), u2 (copy), u13 (copy), cutsceneEvent (copy), u35 (copy)
    local u75 = u69[u74.vfxName];
    assert(u75, "No table data found, put it in.");
    typeof(u75);

    if not u74.Victim then
        u74.Victim = u74.Character;
    end;

    local Character = u74.Character;
    local Victim = u74.Victim;
    local u76 = {};
    local u77 = u27(Character.Humanoid, u74.AnimSent);

    if not u77 then
        return;
    end;

    local u78 = {};
    local u79 = {};
    local u80 = game.Players:FindFirstChild((tostring(Character)));

    if game:GetService("RunService"):IsClient() then
        u80 = u80 or workspace.Live:FindFirstChild((tostring(Character)));

        if table.find(u70, u80) then
            table.remove(u70, table.find(u70, u80));
        end;

        if u70[u80] then
            u70[u80] = nil;
        end;

        u70[u80] = {
            cleanup = u76,
            tasks = u79
        };
    end;

    if Character:GetAttribute("ForcedCFrame") then
        Character:SetAttribute("ForcedCFrame", nil);
    end;

    local u81 = nil;
    local v82 = {};
    local u83 = false;
    local u84 = {
        EmoteCall = true,
        CutsceneCallback = nil,
        Char = Character,
        CleanupTable = u76,
        RealAnim = u77,
        Bind = u81,
        EmoteBind = u74.EmoteBind,
        Callback = v82,
        targChar = Victim,
        cleanup = u76,
        Interrupted = u83,
        CutsceneBind = u74.CutsceneBind
    };

    if u74.RealBind then
        u81 = u74.RealBind;
        u81:SetAttribute("EmoteBindThing", true);
        u84.Bind = u81;
    end;

    local function u87(p85, p86) -- Line: 633
        -- upvalues: Character (copy), u78 (copy)
        if Character:FindFirstChild("SpiderLegs") then
            Character:FindFirstChild("SpiderLegs"):FindFirstChildOfClass("MeshPart").Transparency = 1;
        end;

        if p86 == 0 then
            for i, v in pairs(u78) do
                i.Transparency = v;
            end;

            return;
        end;

        for _, descendant in pairs(p85:GetDescendants()) do
            if (descendant:IsA("Part") or (descendant:IsA("MeshPart") or (descendant:IsA("Decal") or descendant:IsA("UnionOperation")))) and not descendant:GetAttribute("WeaponProperty") then
                u78[descendant] = descendant.Transparency;
                descendant.Transparency = p86;
            end;
        end;
    end;

    local function u93(u88) -- Line: 653
        -- upvalues: u83 (ref), u70 (ref), u80 (ref), Character (copy), u74 (copy), u76 (copy), u79 (copy), u78 (copy)
        if u83 then
            return;
        end;

        u83 = true;

        if u70[u80] then
            u70[u80] = nil;
        end;

        if u70[Character] then
            u70[Character] = nil;
        end;

        for _, v in pairs(Character.Humanoid:GetPlayingAnimationTracks()) do
            if v.Animation.AnimationId == "rbxassetid://140492523431668" then
                v:Stop();
            end;
        end;

        local u89 = true;

        if u88 then
            local u90 = {
                Pride = 1.425,
                ["Boss Raid"] = 2.8
            };

            local function _() -- Line: 681
                -- upvalues: u74 (ref), u90 (copy), u88 (copy), u89 (ref)
                local vfxName = u74.vfxName;

                if u90[vfxName] and u88 then
                    local v91 = u90[vfxName];

                    if v91 and v91 <= u88 then
                        u89 = false;
                    end;
                end;
            end;

            local vfxName = u74.vfxName;

            if u90[vfxName] and u88 then
                local v92 = u90[vfxName];

                if v92 and v92 <= u88 then
                    u89 = false;
                end;
            end;
        end;

        for _, v in pairs(u76) do
            if typeof(v) == "RBXScriptConnection" then
                v:Disconnect();
            elseif typeof(v) == "thread" then
                task.cancel(v);
            elseif u89 and typeof(v) == "Instance" then
                if v:GetAttribute("DelayDeletion") then
                    game.Debris:AddItem(v, v:GetAttribute("DelayDeletion"));
                elseif v:IsA("Sound") then
                    game:GetService("TweenService"):Create(v, TweenInfo.new(0.865), {
                        Volume = 0
                    }):Play();
                    game.Debris:AddItem(v, 0.9);
                else
                    v:Destroy();
                end;
            end;
        end;

        for _, v in pairs(u79) do
            task.cancel(v);
        end;

        local Accessory = Instance.new("Accessory");
        Accessory.Name = "StopEmoteVfx";
        Accessory.Parent = u74.Character;
        game.Debris:AddItem(Accessory, 1);
        local _ = u74.Character;

        if Character:FindFirstChild("SpiderLegs") then
            Character:FindFirstChild("SpiderLegs"):FindFirstChildOfClass("MeshPart").Transparency = 1;
        end;

        for i, v in pairs(u78) do
            i.Transparency = v;
        end;
    end;

    if u75.RealModule then
        if not u74.NoInsertion then
            table.insert(u76, u81);
        end;

        for i, v in pairs(u74) do
            if not u84[i] then
                u84[i] = v;
            end;
        end;

        spawn(function() -- Line: 748
            -- upvalues: u2 (ref), u75 (copy), u84 (copy)
            warn("ye");
            u2[tostring(u75.RealModule)].FirstEvent(u84);
        end);
    end;

    if not (u75.CanRotate or u74.CanRotate) then
        local Accessory = Instance.new("Accessory");
        Accessory.Name = "NoRotate";
        Accessory.Parent = Character;
        game.Debris:AddItem(Accessory, 15);
        table.insert(u76, Accessory);
    end;

    if u75.StartupFunction then
        u75.StartupFunction(u84);
    end;

    if u75.TransparencyData then
        local TransparencyData = u75.TransparencyData;

        if TransparencyData.FirstDelay then
            local task_delay_ret = task.delay(TransparencyData.FirstDelay, function() -- Line: 772
                -- upvalues: u87 (copy), u74 (copy)
                u87(u74.Character, 1);
            end);
            table.insert(u79, task_delay_ret);
        else
            u87(u74.Character, 1);
        end;

        local task_delay_ret = task.delay(TransparencyData.TransparencyTime, function() -- Line: 781
            -- upvalues: u74 (copy), Character (copy), u78 (copy)
            local _ = u74.Character;

            if Character:FindFirstChild("SpiderLegs") then
                Character:FindFirstChild("SpiderLegs"):FindFirstChildOfClass("MeshPart").Transparency = 1;
            end;

            for i, v in pairs(u78) do
                i.Transparency = v;
            end;
        end);
        table.insert(u79, task_delay_ret);
    end;

    if u75.Tasks then
        for i, v in pairs(u75.Tasks) do
            local u94 = nil;
            u94 = task.delay(i, function() -- Line: 790
                -- upvalues: u83 (ref), u76 (copy), u94 (ref), v (copy), u84 (copy)
                if u83 then
                    return;
                end;

                if table.find(u76, u94) then
                    table.remove(u76, table.find(u76, u94));
                end;

                v(u84);
            end);
            table.insert(u76, u94);
            table.insert(u79, u94);
        end;
    end;

    local Character2 = game.Players.LocalPlayer.Character;
    local CutsceneBind = u74.CutsceneBind;
    local v95;

    if Character2 == nil then
        v95 = false;
    else
        v95 = (Character2 == Character or Character2 == Victim) and true or Character2 == CutsceneBind;
    end;

    if u75.CutsceneData and (u75.CutsceneData and u75.CutsceneData.ForOthers and true or v95) then
        local CutsceneData = u75.CutsceneData;
        CutsceneData.Char = Character;
        CutsceneData.From = u13(Character, CutsceneData.From);
        CutsceneData.AnimSent = u77;
        CutsceneData.Bind = u81;
        CutsceneData.smooth = true;
        local v96 = cutsceneEvent(CutsceneData, u76);
        table.insert(v82, v96);
        u84.CutsceneCallback = v96;
    end;

    if u75.Startup then
        u75.Startup(u84);
    end;

    local u97 = tick();

    if u75.ManualVfxMarkers then
        u35({
            anim = u77,
            markers = u75.ManualVfxMarkers,
            DontDisconnectMarkers = u75.DontDisconnectMarkers,
            sendingdata = u84,
            cleanup = u76
        });
    end;

    local u98 = u77.Stopped:Once(function() -- Line: 848
        -- upvalues: u84 (copy), u81 (ref), u97 (copy), u93 (copy)
        if u84.swapped and u81 then
            while u81:IsDescendantOf(workspace) do
                u81.AncestryChanged:Wait();
            end;
        end;

        u93(tick() - u97);
    end);
    task.delay(0.1, function() -- Line: 858
        -- upvalues: u77 (copy), u84 (copy), u81 (ref), u97 (copy), u93 (copy)
        if not u77.IsPlaying then
            if u84.swapped and u81 then
                while u81:IsDescendantOf(workspace) do
                    u81.AncestryChanged:Wait();
                end;
            end;

            u93(tick() - u97);
        end;
    end);
    task.delay(15, function() -- Line: 871
        -- upvalues: u98 (ref)
        if u98 then
            u98:Disconnect();
        end;
    end);
end;

return u69;