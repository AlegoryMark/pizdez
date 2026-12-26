-- ModuleScript: SwordBurst
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/SwordBurst

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local _ = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local EFP = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local _ = library.Able;
local _ = library.LifeScale;
local QuickFX = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local _ = library.EditableMeshShader;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
require(game.ReplicatedStorage.Resources.FrameMarker);
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.CurrentCamera };
local u3 = {
    Shockwave = { "rbxassetid://119827538140482", "rbxassetid://94766371110676", "rbxassetid://123208912741587", "rbxassetid://134867710844761", "rbxassetid://83366600435524", "rbxassetid://128353111761737", "rbxassetid://136296600784735", "rbxassetid://104535960303264", "rbxassetid://96504567036241", "rbxassetid://126248396869379", "rbxassetid://81245934474468", "rbxassetid://112557701311012", "rbxassetid://136395168077016", "rbxassetid://140506293591590", "rbxassetid://133281062308678", "rbxassetid://81505048695528", "rbxassetid://18799643112" },
    Slash = { "rbxassetid://16612901487", "rbxassetid://16612901209", "rbxassetid://16612900970", "rbxassetid://16612900673", "rbxassetid://16612900426", "rbxassetid://16612900092", "rbxassetid://16612899797", "rbxassetid://16612899543", "rbxassetid://16612899179", "rbxassetid://16612898917", "rbxassetid://16612898595", "rbxassetid://16612898335", "rbxassetid://16612898097" },
    Slash2 = { "rbxassetid://16612901487", "rbxassetid://16612901209", "rbxassetid://16612900970", "rbxassetid://16612900673", "rbxassetid://16612900426", "rbxassetid://16612900092", "rbxassetid://16612899797", "rbxassetid://16612899543", "rbxassetid://16612899179", "rbxassetid://16612898917", "rbxassetid://16612898595", "rbxassetid://16612898335", "rbxassetid://16612898097" },
    slash1 = { "rbxassetid://131239208597047", "rbxassetid://72991831178564", "rbxassetid://120447946840212", "rbxassetid://133946210360573", "rbxassetid://122388190483058", "rbxassetid://128152359882427", "rbxassetid://110072935161094", "rbxassetid://75931263662008", "rbxassetid://135422485475985", "rbxassetid://97893024221257", "rbxassetid://90712277685817", "rbxassetid://117366004102345", "rbxassetid://80664136092603", "rbxassetid://75751746554686", "rbxassetid://124858789651146", "rbxassetid://125728201466274", "rbxassetid://130374401141126" },
    slash2 = { "rbxassetid://16612901487", "rbxassetid://16612901209", "rbxassetid://16612900970", "rbxassetid://16612900673", "rbxassetid://16612900426", "rbxassetid://16612900092", "rbxassetid://16612899797", "rbxassetid://16612899543", "rbxassetid://16612899179", "rbxassetid://16612898917", "rbxassetid://16612898595", "rbxassetid://16612898335", "rbxassetid://16612898097" }
};
local u4 = nil;
u4 = {
    AlignGroup = function(p5: userdata, p6, p7: boolean?) -- Line: 136
        -- upvalues: RaycastParams_new_ret (copy)
        if p6 then
            p5:PivotTo(p6);
        end;

        local v8 = {};

        for _, descendant in p5:GetDescendants() do
            if descendant:IsA("BasePart") and descendant:GetAttribute("Ground") then
                local v9 = workspace:Raycast(descendant.Position + Vector3.new(0, 2, 0), Vector3.new(-0, -10, -0), RaycastParams_new_ret);

                if v9 or not p7 then
                    if v9 then
                        descendant.CFrame = descendant.CFrame - descendant.Position + v9.Position;
                    else
                        v8[descendant] = v9 ~= nil;
                    end;
                else
                    descendant:Destroy();
                end;
            end;
        end;

        return p5, v8;
    end,

    DeltaDelay = function(u10: number, u11: function, ...) -- Line: 163
        -- upvalues: u4 (ref)
        local u12 = { ... };

        return task.spawn(function() -- Line: 166
            -- upvalues: u4 (ref), u10 (copy), u11 (copy), u12 (copy)
            u4.DeltaWait(u10);
            u11(unpack(u12));
        end);
    end,

    DeltaWait = function(p13: number) -- Line: 172
        if not p13 then
            game:GetService("RunService").Heartbeat:Wait();

            return;
        end;

        local v14 = 0;

        while v14 < p13 do
            v14 = v14 + game:GetService("RunService").Heartbeat:Wait();
        end;
    end,

    createinfo = function(p15) -- Line: 185
        local Attributes = p15:GetAttributes();

        return TweenInfo.new(Attributes.time, Enum.EasingStyle[Attributes.style], Enum.EasingDirection[Attributes.direction], tonumber(Attributes.Repeat), Attributes.reverse, (tonumber(Attributes.delay)));
    end,

    TweenMethod = function(p16, p17) -- Line: 190
        local info = p16:FindFirstChild("info");
        local goal = p16:FindFirstChild("goal");
        local u18 = {};

        if not info then
            return;
        end;

        if goal then
            local function createinfo(p19) -- Line: 205
                -- upvalues: info (copy)
                local v20 = p19:FindFirstChild("info") and p19:FindFirstChild("info"):GetAttributes() or info:GetAttributes();

                return TweenInfo.new(v20.time, Enum.EasingStyle[v20.style], Enum.EasingDirection[v20.direction], tonumber(v20.Repeat), v20.reverse, (tonumber(v20.delay)));
            end;

            for _, child in goal:GetChildren() do
                if not child:IsA("Folder") then
                    return;
                end;

                local v21 = createinfo(child);
                local v22;

                if child.Name == "Part" or child.Name == "MeshPart" then
                    v22 = child:GetAttributes();
                else
                    v22 = false;
                end;

                if v22 and child:GetAttribute("CFrame") then
                    v22.CFrame = p16.CFrame * v22.CFrame;
                end;

                local game_TweenService = game.TweenService;
                local v23 = p16:FindFirstChildOfClass(child.Name) or p16;

                if p16:FindFirstChildOfClass(child.Name) or not v22 then
                    v22 = child:GetAttributes();
                end;

                local v24 = game_TweenService:Create(v23, v21, v22);
                u18[child.Name .. "Tween"] = {
                    Tween = v24,
                    Instance = p16
                };
            end;

            return {
                tweens = u18,

                play = function() -- Line: 230, Name: play
                    -- upvalues: u18 (copy)
                    for _, v in u18 do
                        local Tween = v.Tween;
                        local Instance2 = v.Instance;
                        Tween:Play();
                        Instance2:SetAttribute("Pause", false);
                        local u25 = nil;
                        local u26 = Instance2:GetAttributeChangedSignal("Cancel"):Connect(function() -- Line: 244
                            -- upvalues: Tween (copy)
                            Tween:Cancel();
                        end);
                        local u27 = Instance2:GetAttributeChangedSignal("Pause"):Connect(function() -- Line: 248
                            -- upvalues: Instance2 (copy), Tween (copy)
                            if Instance2:GetAttribute("Pause") then
                                Tween:Pause();

                                return;
                            end;

                            Tween:Play();
                        end);
                        u25 = Tween.Completed:Connect(function() -- Line: 256
                            -- upvalues: u26 (ref), u27 (ref), u25 (ref)
                            u26:Disconnect();
                            u27:Disconnect();
                            u25:Disconnect();
                        end);
                    end;
                end
            };
        end;
    end,

    TweenMeshFlipbook = function(u28: userdata, u29: any, p30: any, u31: any) -- Line: 267
        local v32 = p30 or TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        u28:IsA("ImageLabel");

        local function updateTexture(p33) -- Line: 273
            -- upvalues: u28 (copy), u29 (copy)
            local v34;

            if u28:IsA("ImageLabel") then
                v34 = u28;
            else
                v34 = u28:FindFirstChildOfClass("Decal");
            end;

            local v35 = v34 and u29[p33];

            if v35 then
                if not u28:IsA("ImageLabel") then
                    v34.Texture = v35;

                    return;
                end;

                v34.Image = v35;
            end;
        end;

        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 1;
        local v36 = game.TweenService:Create(NumberValue, v32, {
            Value = #u29
        });
        v36:Play();
        local u37 = false;
        local u38 = nil;
        local u39 = nil;

        local function cleanup() -- Line: 301
            -- upvalues: u37 (ref), u38 (ref), u39 (ref), NumberValue (copy)
            if u37 then
                return;
            end;

            u37 = true;

            if u38 then
                u38:Disconnect();
            end;

            if u39 then
                u39:Disconnect();
            end;

            if NumberValue then
                NumberValue:Destroy();
            end;
        end;

        u38 = NumberValue.Changed:Connect(function(p40) -- Line: 308
            -- upvalues: u28 (copy), u29 (copy)
            local math_floor_ret = math.floor(p40);
            local v41;

            if u28:IsA("ImageLabel") then
                v41 = u28;
            else
                v41 = u28:FindFirstChildOfClass("Decal");
            end;

            local v42 = v41 and u29[math_floor_ret];

            if v42 then
                if not u28:IsA("ImageLabel") then
                    v41.Texture = v42;

                    return;
                end;

                v41.Image = v42;
            end;
        end);
        u39 = v36.Completed:Connect(function() -- Line: 311
            -- upvalues: u37 (ref), u38 (ref), u39 (ref), NumberValue (copy), u31 (copy)
            if not u37 then
                u37 = true;

                if u38 then
                    u38:Disconnect();
                end;

                if u39 then
                    u39:Disconnect();
                end;

                if NumberValue then
                    NumberValue:Destroy();
                end;
            end;

            if u31 then
                task.spawn(u31);
            end;
        end);

        if u28 then
            u28.AncestryChanged:Connect(function(p43, p44) -- Line: 319
                -- upvalues: u37 (ref), u38 (ref), u39 (ref), NumberValue (copy)
                if p44 == nil then
                    if u37 then
                        return;
                    end;

                    u37 = true;

                    if u38 then
                        u38:Disconnect();
                    end;

                    if u39 then
                        u39:Disconnect();
                    end;

                    if NumberValue then
                        NumberValue:Destroy();
                    end;
                end;
            end);
        end;

        return v36;
    end,

    scaleModel = function(p45: userdata, u46: any) -- Line: 327
        local v47;

        if typeof(p45) == "Instance" then
            v47 = p45:IsA("Model");
        else
            v47 = false;
        end;

        assert(v47, "Input must be a Model");
        local v48;

        if typeof(u46) == "number" then
            v48 = u46 > 0;
        else
            v48 = false;
        end;

        assert(v48, "Scale must be a positive number");
        p45:ScaleTo(u46);

        local function scaleAttributes(p49) -- Line: 331
            -- upvalues: u46 (copy)
            local v50 = { "VertexColor", "Transparency", "delay", "Repeat", "time" };

            for i, v in p49:GetAttributes() do
                if not table.find(v50, i) then
                    if typeof(v) == "Vector3" then
                        p49:SetAttribute(i, v * u46);
                    elseif typeof(v) == "number" then
                        p49:SetAttribute(i, v * u46);
                    end;
                end;
            end;
        end;

        for _, descendant in p45:GetDescendants() do
            scaleAttributes(descendant);
        end;
    end,

    FixMesh = function(p51: userdata) -- Line: 363
        local Highlight = Instance.new("Highlight");
        Highlight.Parent = p51;
        Highlight.OutlineTransparency = 1;
        Highlight.FillTransparency = 1;

        return Highlight;
    end,

    PlayAttachment = function(p52, p53, p54) -- Line: 371
        -- upvalues: TweenService (copy)
        for _, descendant in pairs(p52:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local Attributes = descendant:GetAttributes();
                local u55 = Attributes.EmitDuration or 0;
                task.delay(Attributes.EmitDelay, function() -- Line: 379
                    -- upvalues: u55 (copy), descendant (copy), Attributes (copy)
                    if u55 > 0 then
                        task.defer(function() -- Line: 381
                            -- upvalues: descendant (ref), u55 (ref)
                            descendant.Enabled = true;
                            task.wait(u55);
                            descendant.Enabled = false;
                        end);

                        return;
                    end;

                    descendant:Emit(Attributes.EmitCount);
                end);
            end;

            if descendant:IsA("Beam") then
                local Attributes = descendant:GetAttributes();
                local Duration = Attributes.Duration;
                local u56 = not (p54 and p54.TweenTime) and 0.5 or p54.TweenTime;

                local function Shut_OFF() -- Line: 405
                    -- upvalues: TweenService (ref), descendant (copy), u56 (ref)
                    TweenService:Create(descendant, TweenInfo.new(u56, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Width1 = 0,
                        Width0 = 0
                    }):Play();
                end;

                (function() -- Line: 408, Name: Turn_ON
                    -- upvalues: TweenService (ref), descendant (copy), u56 (ref), Attributes (copy)
                    TweenService:Create(descendant, TweenInfo.new(u56, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Width1 = Attributes.Width1,
                        Width0 = Attributes.Width0
                    }):Play();
                end)();

                if Duration then
                    task.delay(Duration, function() -- Line: 415
                        -- upvalues: Shut_OFF (copy)
                        Shut_OFF();
                    end);
                end;
            end;
        end;

        if p53 then
            game.Debris:AddItem(p52, p53);
        end;
    end,

    PlayMeshes = function(p57, p58, p59) -- Line: 428
        -- upvalues: u4 (ref)
        local u60 = p58 or {};
        local v61 = p59 and p59.scaleTO or false;

        local function handle(u62) -- Line: 434
            -- upvalues: u4 (ref), u60 (ref)
            if u62:FindFirstChild("info") then
                u4.TweenMethod(u62).play();

                if u62:GetAttribute("Destroy") then
                    task.delay(u62.info:GetAttribute("time"), u62.Destroy, u62);
                end;
            end;

            local Attribute = u62:GetAttribute("Flipbook");

            if Attribute and (u62:FindFirstChild("tweeninfo") and u60[Attribute]) then
                u4.TweenMeshFlipbook(u62, u60[Attribute], u4.createinfo(u62:FindFirstChild("tweeninfo")) or TweenInfo.new(0.5), function() -- Line: 446
                    -- upvalues: u62 (copy)
                    if not u62:GetAttribute("Destroy") then
                        return;
                    end;

                    u62:Destroy();
                end);
            end;
        end;

        if v61 then
            u4.scaleModel(p57, v61);
        end;

        u4.FixMesh(p57);

        if p57:IsA("Model") then
            for _, child in p57:GetChildren() do
                handle(child);
            end;
        else
            handle(p57);
        end;
    end
};

function v1.FirstEvent(p63) -- Line: 473
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), u4 (ref), u3 (copy), EFP (copy), QuickFX (copy)
    local Char = p63.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local Humanoid = Char.Humanoid;

    if Char == game.Players.LocalPlayer.Character then
        local VelForwardBv = HumanoidRootPart:FindFirstChild("VelForwardBv");

        if VelForwardBv then
            VelForwardBv:Destroy();
        end;

        if VelForwardBv or HumanoidRootPart.AssemblyLinearVelocity.Magnitude > 30 then
            HumanoidRootPart.AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity * Vector3.new(0, 1, 0);
        end;
    end;

    local u64 = setmetatable({}, u2);
    u64._maid = Maid.new();
    local u65 = false;

    local function Clean() -- Line: 495
        -- upvalues: u65 (ref), u64 (copy)
        if not u65 then
            u65 = true;
            u64._maid:doCleaning();
        end;
    end;

    task.delay(6, function() -- Line: 502
        -- upvalues: u65 (ref), u64 (copy)
        if not u65 then
            u65 = true;
            u64._maid:doCleaning();
        end;
    end);
    local u66 = Char:FindFirstChild("#KATANAWEAPON");
    local u67 = nil;

    for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
        if v.Animation.AnimationId == "rbxassetid://125939352094096" then
            u67 = v;
            break;
        end;
    end;

    if not u67 then
        return;
    end;

    u67:GetMarkerReachedSignal("slice"):Once(function() -- Line: 521
        -- upvalues: u65 (ref), Char (copy), script_vfx (ref), u64 (copy), u4 (ref), u3 (ref), Maid (ref), EFP (ref), QuickFX (ref)
        if u65 then
            return;
        end;

        local function NewSlash() -- Line: 525
            -- upvalues: Char (ref), script_vfx (ref), u64 (ref), u4 (ref), u3 (ref), Maid (ref), u65 (ref), EFP (ref)
            local PrimaryPart = Char.PrimaryPart;
            local u68 = nil;
            local Slash = script_vfx:FindFirstChild("Slash");

            if Slash then
                Slash = u64._maid:give(Slash:Clone());
                u4.AlignGroup(Slash, Char:GetPivot());
                Slash.Parent = workspace.Thrown;
                u4.PlayAttachment(Slash, 8);
                u4.PlayMeshes(Slash.Mesh, u3);
                u4.DeltaDelay(0.07, function() -- Line: 547
                    -- upvalues: Maid (ref), u65 (ref), u68 (ref), u64 (ref), Slash (ref), u4 (ref)
                    if Maid and Maid.Over or u65 then
                        return;
                    end;

                    u68 = u64._maid:give(Slash:Clone());
                    u4.AlignGroup(u68, Slash:GetPivot());
                    u68.Parent = workspace.Thrown;
                    task.delay(4, function() -- Line: 554
                        -- upvalues: u68 (ref)
                        if u68 and u68.Parent then
                            u68:Destroy();
                        end;
                    end);
                    Slash:Destroy();
                end);
            end;

            local Freeze = script_vfx:FindFirstChild("Freeze");

            if Freeze then
                Freeze = u64._maid:give(Freeze:Clone());
                u4.AlignGroup(Freeze, Slash:GetPivot());
                Freeze.Parent = EFP;
                game.Debris:AddItem(Freeze, 4);
                u4.PlayAttachment(Freeze.FX, 8);

                for _, descendant in Freeze:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        task.delay(descendant:GetAttribute("delaa") or 0.1, function() -- Line: 574
                            -- upvalues: descendant (copy)
                            if descendant and descendant.Parent then
                                descendant.TimeScale = 0;
                            end;
                        end);
                    end;
                end;
            end;

            local u69 = false;

            local function u71(p70: boolean) -- Line: 585
                -- upvalues: Char (ref), PrimaryPart (copy), u69 (ref), Maid (ref), u65 (ref), u68 (ref), Slash (ref), Freeze (ref), u4 (ref), u3 (ref)
                if not (Char and PrimaryPart) then
                    return;
                end;

                if u69 then
                    return;
                end;

                if not (Maid and Maid.Over or u65) then
                    u69 = true;

                    if Slash then
                        u4.PlayMeshes(u68.Mesh, u3);
                    end;

                    if Freeze then
                        for _, descendant in Freeze:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.TimeScale = 1;
                            end;
                        end;
                    end;

                    return;
                end;

                if u68 and u68.Parent then
                    u68:Destroy();
                end;

                Slash:Destroy();
                Freeze:Destroy();
                u69 = true;
            end;

            task.delay(2.4, function() -- Line: 622
                -- upvalues: u71 (copy)
                u71();
            end);
            u64._maid:give(function() -- Line: 626
                -- upvalues: u71 (copy)
                u71();
            end);
        end;

        (function() -- Line: 631, Name: SlashV2
            -- upvalues: script_vfx (ref), QuickFX (ref), u64 (ref), Char (ref)
            local slashesh22 = script_vfx.slashesh22;
            local v72 = QuickFX({
                FX = slashesh22,
                Maid = u64._maid,
                Anchor = Char:GetPivot() * CFrame.new(0, 0, -14) * slashesh22:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v72);
            u64.slashesh22 = v72;

            for _, descendant in pairs(v72:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.2), {
                        TimeScale = 0.001
                    }):Play();
                end;
            end;
        end)();
        NewSlash();
    end);
    local u73 = {};
    tick();
    local u74 = nil;
    local u75 = false;
    u67.Stopped:Once(function() -- Line: 671
        -- upvalues: u73 (copy), u74 (ref), u75 (ref), u65 (ref), u64 (copy)
        for _, v in pairs(u73) do
            for _, descendant in pairs(v:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;
        end;

        if u74 then
            for _, descendant in pairs(u74:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;
        end;

        if not (u75 or u65) then
            u65 = true;
            u64._maid:doCleaning();
        end;
    end);
    u67:GetMarkerReachedSignal("sheathe"):Once(function() -- Line: 691
        -- upvalues: u75 (ref), u65 (ref), u66 (copy), u73 (copy), u74 (ref), u64 (copy), script_vfx (ref), QuickFX (ref), Char (copy)
        u75 = true;

        if u65 then
            return;
        end;

        shared.vfx.emit(u66.bladetest1.W3);

        for _, v in pairs(u73) do
            for _, descendant in pairs(v:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                    descendant.Enabled = false;
                end;
            end;
        end;

        for _, descendant in pairs(u74:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                descendant.Enabled = false;
            end;
        end;

        for _, descendant in pairs(u64.slashesh22:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.1), {
                    TimeScale = 1
                }):Play();
            end;
        end;

        local slashesh2 = script_vfx.slashesh2;
        local v76 = QuickFX({
            FX = slashesh2,
            Maid = u64._maid,
            Anchor = Char:GetPivot() * CFrame.new(0, 0, -11) * slashesh2:GetAttribute("Offset"):Inverse()
        });
        game.Debris:AddItem(v76, 4);
        shared.vfx.emit(v76);
    end);
    u67:GetMarkerReachedSignal("return"):Once(function() -- Line: 726
        -- upvalues: u66 (copy), u65 (ref), u74 (ref), u64 (copy), script_vfx (ref), EFP (ref), u73 (copy)
        task.delay(0.065, function() -- Line: 727
            -- upvalues: u66 (ref), u65 (ref), u74 (ref), u64 (ref), script_vfx (ref), EFP (ref), u73 (ref)
            if u66 and not u65 then
                u74 = u64._maid:give(script_vfx.KatanaTemplate.Main:Clone());
                u74.Parent = EFP;
                local Main = u66:FindFirstChild("Main");

                if Main then
                    local v77 = u66:FindFirstChild("Cube.001");

                    if v77 then
                        for _, v in pairs({ script_vfx.bladetest1, script_vfx.bladetest2 }) do
                            local v78 = u64._maid:give(v:Clone());
                            v78.Parent = u66;
                            table.insert(u73, v78);
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = v77;
                            Weld.Part1 = v78;
                            Weld.Parent = v78;
                        end;
                    end;

                    local Weld = Instance.new("Weld");
                    Weld.Part0 = u74;
                    Weld.Part1 = Main;
                    Weld.Parent = u74;
                end;

                shared.vfx.emit(u74.Attachmentmain.Spark);
            end;
        end);

        if u66 then
            task.wait(0.125);

            if not u65 then
                shared.vfx.emit(u66.bladetest1.W2);
            end;
        end;
    end);
    task.delay(3.05, function() -- Line: 766
        -- upvalues: u67 (ref), u66 (copy)
        if u67.IsPlaying and u66 then
            shared.vfx.emit(u66.bladetest2);
        end;
    end);
    wait(5);

    if not u65 then
        u65 = true;
        u64._maid:doCleaning();
    end;
end;

return v1;