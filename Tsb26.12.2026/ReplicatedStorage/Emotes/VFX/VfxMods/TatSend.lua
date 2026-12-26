-- ModuleScript: TatSend
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/TatSend

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local _ = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local _ = library.EFP;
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
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);

function v1.FirstEvent(p3) -- Line: 42
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), QuickFX (copy), TweenService (copy), FrameMarker (copy)
    local Data = p3.Data;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 50
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 57
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    local Char = Data.Char;
    local _ = Char.HumanoidRootPart;
    local Humanoid = Char.Humanoid;
    local u6 = nil;

    if not Char:WaitForChild("realconnect", 4) then
        return;
    end;

    wait(0.03);

    for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
        if v.Animation.AnimationId == "rbxassetid://81016048005396" then
            u6 = v;
            break;
        end;
    end;

    local u7 = {};
    u6.Stopped:Once(function() -- Line: 82
        -- upvalues: u7 (copy)
        for _, v in pairs(u7) do
            v:Disconnect();
        end;
    end);
    local MarkerReachedSignal = u6:GetMarkerReachedSignal("connect");
    table.insert(u7, MarkerReachedSignal:Once(function() -- Line: 88
        -- upvalues: script_vfx (ref), QuickFX (ref), u4 (copy), Char (copy)
        local Grab = script_vfx.Grab;
        local v8 = QuickFX({
            FX = Grab,
            Maid = u4._maid,
            Anchor = Char:GetPivot() * Grab:GetAttribute("Offset"):Inverse()
        });

        for _, descendant in pairs(v8:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") * 1.35);
            end;
        end;

        shared.vfx.emit(v8);
        local Burst1 = script_vfx.Burst1;
        local v9 = QuickFX({
            FX = Burst1,
            Maid = u4._maid,
            Anchor = Char:GetPivot() * Burst1:GetAttribute("Offset"):Inverse()
        });
        shared.vfx.emit(v9);
    end));
    local MarkerReachedSignal2 = u6:GetMarkerReachedSignal("telekensis");
    table.insert(u7, MarkerReachedSignal2:Once(function() -- Line: 105
        -- upvalues: script_vfx (ref), QuickFX (ref), u4 (copy), Char (copy), u6 (ref), Clean (copy), TweenService (ref)
        local tonardo = script_vfx.tonardo;
        local u10 = QuickFX({
            FX = tonardo,
            Maid = u4._maid,
            Anchor = Char:GetPivot() * CFrame.new(0, 0, -1) * tonardo:GetAttribute("Offset"):Inverse()
        });

        for _, descendant in pairs(u10:GetDescendants()) do
            local Attribute = descendant:GetAttribute("EmitDuration");

            if Attribute then
                descendant:SetAttribute("EmitDuration", Attribute * 0.8);
            end;
        end;

        task.spawn(function() -- Line: 117
            -- upvalues: u10 (copy), u6 (ref), Clean (ref), Char (ref), tonardo (copy)
            local v11 = tick();

            while tick() - v11 < 2 do
                if not (u10.Parent and (u6 and (not u6 or u6.IsPlaying))) then
                    task.delay(1, Clean);

                    return;
                end;

                u10:PivotTo(Char:GetPivot() * tonardo:GetAttribute("Offset"):Inverse());
                u10.SpinModel:PivotTo(u10.SpinModel:GetPivot() * CFrame.Angles(0, -0.03490658503988659, 0));
                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        local u12 = u4._maid:give(Instance.new("NumberValue"));
        u10:ScaleTo(0.1);
        u12.Value = u10:GetScale();
        u4._maid:giveTask(u12.Changed:Connect(function() -- Line: 136
            -- upvalues: u10 (copy), u12 (copy)
            u10:ScaleTo(u12.Value);
        end));
        TweenService:Create(u12, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Value = 1.45
        }):Play();
        shared.vfx.emit(u10);
    end));
    local MarkerReachedSignal3 = u6:GetMarkerReachedSignal("throw");
    table.insert(u7, MarkerReachedSignal3:Once(function() -- Line: 147
        -- upvalues: script_vfx (ref), QuickFX (ref), u4 (copy), Char (copy)
        local Throw = script_vfx.Throw;
        local v13 = QuickFX({
            FX = Throw,
            Maid = u4._maid,
            Anchor = Char:GetPivot() * Throw:GetAttribute("Offset"):Inverse()
        });
        shared.vfx.emit(v13);
    end));
    local MarkerReachedSignal4 = u6:GetMarkerReachedSignal("stop");
    table.insert(u7, MarkerReachedSignal4:Once(function() -- Line: 152
        -- upvalues: script_vfx (ref), QuickFX (ref), u4 (copy), Char (copy)
        local tonardoBurst = script_vfx.tonardoBurst;
        local v14 = QuickFX({
            FX = tonardoBurst,
            Maid = u4._maid,
            Anchor = Char:GetPivot() * tonardoBurst:GetAttribute("Offset"):Inverse()
        });
        shared.vfx.emit(v14);
    end));

    local function FirstEvent() -- Line: 162
        -- upvalues: FrameMarker (ref)
        return FrameMarker.new({
            Framerate = 60
        }):Chain({
            [95] = function() -- Line: 167
            end,

            [172] = function() -- Line: 171
            end
        });
    end;

    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;