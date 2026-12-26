-- ModuleScript: skywhiff
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/skywhiff

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local _ = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local _ = libraryNew.Able;
local _ = libraryNew.LifeScale;
local _ = libraryNew.QuickFX;
local QuickWeld = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

local function PlaceVFX(p3, p4) -- Line: 37
    p3:PivotTo(p4 * p3:GetAttribute("Offset"):Inverse());
end;

function v1.FirstEvent(p5) -- Line: 41
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), QuickWeld (copy), PlayTween (copy)
    local Data = p5.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u6 = setmetatable({}, u2);
    u6._maid = Maid.new();
    local u7 = false;

    local function Clean() -- Line: 53
        -- upvalues: u7 (ref), u6 (copy)
        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 60
        -- upvalues: u7 (ref), u6 (copy)
        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;
    end);
    local bind = Data.bind;
    local u8 = {};
    bind.Destroying:Once(function() -- Line: 66
        -- upvalues: bind (copy), u7 (ref), u6 (copy), u8 (copy)
        if bind:GetAttribute("safe") then
            return;
        end;

        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;

        for _, v in pairs(u8) do
            v:Destroy();
        end;
    end);
    task.spawn(function() -- Line: 77, Name: FirstEvent
        -- upvalues: u6 (copy), script_vfx (ref), u8 (copy), HumanoidRootPart (copy), EFP (ref), Char (copy), QuickWeld (ref), Data (ref), PlayTween (ref)
        local v9 = u6._maid:give(script_vfx.thing:Clone());
        table.insert(u8, v9);
        local Weld = Instance.new("Weld");
        table.insert(u8, Weld);
        Weld.Parent = v9;
        Weld.Part0 = v9.PrimaryPart;
        Weld.Part1 = HumanoidRootPart;
        v9.Parent = EFP;
        shared.vfx.emit(v9.VFX.wind1);
        shared.vfx.emit(v9.VFX.wINDPARTICLE);
        shared.vfx.emit(v9.VFX.P1);

        for _, child in pairs(script_vfx.fake:GetChildren()) do
            local v10 = Char:FindFirstChild(child.Name);

            if v10 then
                local u11 = QuickWeld({
                    FX = child,
                    P = v10,
                    Maid = u6._maid
                });
                table.insert(u8, u11);
                task.delay(1.3, function() -- Line: 96
                    -- upvalues: Data (ref), u11 (copy), PlayTween (ref)
                    if not (Data.bind and Data.bind.Parent) then
                        return;
                    end;

                    for _, descendant in pairs(u11:GetDescendants()) do
                        if descendant:IsA("Trail") then
                            PlayTween(descendant, {
                                Time = 0.5,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new(1)
                                }
                            });
                        end;
                    end;
                end);
            end;
        end;

        task.wait(0.7);

        if not (Data.bind and Data.bind.Parent) then
            return;
        end;

        for _, child in pairs(v9.VFX.STEP:GetChildren()) do
            if child:IsA("Model") or child:IsA("BasePart") then
                child:PivotTo(HumanoidRootPart:GetPivot() * child:GetAttribute("Offset"):Inverse());
            end;
        end;

        shared.vfx.emit(v9.VFX.STEP);
        task.wait(0.03);

        if not (Data.bind and Data.bind.Parent) then
            return;
        end;

        local step2 = v9.VFX.step2;
        step2:PivotTo(HumanoidRootPart:GetPivot() * step2:GetAttribute("Offset"):Inverse());
        shared.vfx.emit(v9.VFX.step2);
        task.wait(0.05);

        if not (Data.bind and Data.bind.Parent) then
            return;
        end;

        local step3 = v9.VFX.step3;
        step3:PivotTo(HumanoidRootPart:GetPivot() * step3:GetAttribute("Offset"):Inverse());
        shared.vfx.emit(v9.VFX.step3);
        task.wait(0.2);

        if not (Data.bind and Data.bind.Parent) then
            return;
        end;

        local step4 = v9.VFX.step4;
        step4:PivotTo(HumanoidRootPart:GetPivot() * step4:GetAttribute("Offset"):Inverse());
        shared.vfx.emit(v9.VFX.step4);
        task.wait(0.35);

        if not (Data.bind and Data.bind.Parent) then
            return;
        end;

        local step5 = v9.VFX.step5;
        step5:PivotTo(HumanoidRootPart:GetPivot() * step5:GetAttribute("Offset"):Inverse());
        shared.vfx.emit(v9.VFX.step5);
        Data.bind:SetAttribute("safe", true);
    end);
    wait(10);

    if not u7 then
        u7 = true;
        u6._maid:doCleaning();
    end;
end;

return v1;