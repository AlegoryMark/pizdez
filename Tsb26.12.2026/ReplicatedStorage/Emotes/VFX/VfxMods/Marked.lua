-- ModuleScript: Marked
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Marked

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(script.Parent.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local PlayTween = library.PlayTween;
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
local _ = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local _ = library.EditableMeshShader;
local _ = library.Shake;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(p3) -- Line: 39
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), TweenService (copy), PlayAttachment (copy), PlayTween (copy)
    local Data = p3.Data;
    local Char = Data.Char;
    local _ = Char.PrimaryPart;
    local Bind = Data.Bind;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 55
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 62
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 68, Name: FirstEvent
        -- upvalues: script_vfx (ref), Char (copy), u4 (copy), TweenService (ref), PlayAttachment (ref), Bind (copy), PlayTween (ref)
        local u6 = script_vfx.Ok:Clone();
        local Weld = Instance.new("Weld");
        Weld.Part0 = u6.PrimaryPart;
        Weld.Part1 = Char:FindFirstChild("Torso");
        Weld.Parent = u6;
        u6.Parent = Char;
        local u7 = u4._maid:give(Instance.new("NumberValue"));
        u4._maid:giveTask(u7.Changed:Connect(function() -- Line: 79
            -- upvalues: u6 (copy), u7 (copy)
            u6:ScaleTo(u7.Value);
        end));
        u7.Value = 3;
        TweenService:Create(u7, TweenInfo.new(1, Enum.EasingStyle.Sine), {
            Value = 1.4
        }):Play();
        PlayAttachment(u6.init);
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://103232279189010";
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMaxDistance = 90;
        Sound.Looped = true;
        Sound.Volume = 0;
        Sound.Parent = Char:FindFirstChild("Torso");
        Sound:Play();
        task.delay(35, function() -- Line: 97
            -- upvalues: Sound (copy)
            if Sound then
                return Sound:Destroy();
            end;
        end);
        game:GetService("TweenService"):Create(Sound, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = 0.35
        }):Play();
        local u8 = nil;
        u8 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 106
            -- upvalues: Sound (copy), u6 (copy), PlayTween (ref), u8 (ref)
            if Sound and Sound.Parent then
                game:GetService("TweenService"):Create(Sound, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = 0
                }):Play();
            end;

            for _, descendant in pairs(u6:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                elseif descendant:IsA("Beam") then
                    PlayTween(descendant, {
                        Time = 0.3,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                    game.Debris:AddItem(descendant, 0.3);
                elseif descendant:IsA("PointLight") then
                    PlayTween(descendant, {
                        Time = 0.3,
                        EasingStyle = "Sine",
                        Goal = {
                            Brightness = 0
                        }
                    });
                    game.Debris:AddItem(descendant, 0.3);
                end;
            end;

            game.Debris:AddItem(u6, 5);
            u8:Disconnect();
        end);
    end);
    task.delay(10, Clean);
end;

return v1;