-- ModuleScript: AwakenRedo
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/AwakenRedo

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local _ = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
require(script.Parent.BurstMod);

function v1.FirstEvent(p3) -- Line: 42
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), Able (copy), EFP (copy), dtwait (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Built, game.Workspace.Map };
    local Char = p3.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 62
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 69
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 75, Name: FirstEvent
        -- upvalues: HumanoidRootPart (copy), QuickFX (ref), script_vfx (ref), u4 (copy), Able (ref), Char (copy), u5 (ref), RaycastParams_new_ret (copy), EFP (ref), dtwait (ref)
        local CFrame2 = HumanoidRootPart.CFrame;
        local u6 = QuickFX({
            FX = script_vfx.FloorAura,
            Maid = u4._maid,
            Anchor = CFrame2
        });
        u6:ScaleTo(1.5);
        local u7 = QuickFX({
            FX = script_vfx.MoreFloor,
            Maid = u4._maid,
            Anchor = CFrame2
        });
        u7:ScaleTo(1.5);
        Able({
            On = true,
            FX = u6
        });
        Able({
            On = true,
            FX = u7
        });
        local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.9), NumberSequenceKeypoint.new(1, 1) });
        local Descendants = u6:GetDescendants();

        for i = 1, #Descendants do
            local v8 = Descendants[i];
            local v9;

            if v8:IsA("ParticleEmitter") then
                v8.LockedToPart = false;
                v8.Transparency = NumberSequence_new_ret;
                v9 = i;
            else
                v9 = i;
            end;
        end;

        task.delay(6.5, function() -- Line: 102
            -- upvalues: Able (ref), u6 (copy), u7 (copy)
            Able({
                On = false,
                FX = u6
            });
            Able({
                On = false,
                FX = u7
            });
        end);
        task.spawn(function() -- Line: 107
            -- upvalues: Char (ref), u5 (ref), u4 (ref), RaycastParams_new_ret (ref), u6 (copy), u7 (copy)
            local v10 = tick();
            local RenderStepped = game:GetService("RunService").RenderStepped;
            local Torso = Char.Torso;

            while tick() - v10 < 4 do
                if not (Char and Char.Parent) then
                    if not u5 then
                        u5 = true;
                        u4._maid:doCleaning();

                        return;
                    end;

                    break;
                end;

                local v11 = workspace:Raycast(Torso.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                if v11 then
                    local Position = v11.Position;
                    u6:PivotTo(CFrame.new(Position + Vector3.new(0, 1, 0)));
                    u7:PivotTo(CFrame.new(Position));
                end;

                RenderStepped:Wait();
            end;
        end);
        task.wait(0.4);
        local Children = script_vfx.Aura:GetChildren();
        local v12 = 0;
        local v13 = {};

        for i = 1, #Children do
            local v14 = Children[i];
            local v15 = u4._maid:give(v14:Clone());
            local Weld = Instance.new("Weld");
            Weld.Part0 = v15;
            Weld.Part1 = Char:FindFirstChild(v14.Name);
            Weld.Parent = v15;
            v15.Parent = EFP;
            v12 = v12 + 1;
            v13[v12] = v15;
            local _ = i;
        end;

        dtwait(12);

        for i = 1, v12 do
            Able({
                On = false,
                FX = v13[i]
            });
            local _ = i;
        end;
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

local function u19(p16) -- Line: 161
    local orig = p16.orig;
    local dir = p16.dir;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterDescendantsInstances = p16.Whitelist or (p16.Ignore or { workspace.Live, workspace.Thrown });

    if p16.Whitelist then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    end;

    if p16.Blockcast then
        local v17 = workspace:Blockcast(orig, p16.Blockcast, dir, RaycastParams_new_ret);

        if v17 then
            return v17.Instance, v17.Position, v17.Material, v17.Normal;
        end;

        return;
    end;

    local v18 = workspace:Raycast(orig, dir, RaycastParams_new_ret);

    if v18 then
        return v18.Instance, v18.Position, v18.Material, v18.Normal;
    end;
end;

function v1.DashEvent(p20) -- Line: 192
    -- upvalues: u2 (copy), Maid (copy), Random_new_ret (copy), EFP (copy), TweenService (copy), u19 (copy), QuickFX (copy), script_vfx (copy), Able (copy), PlayAttachment (copy), dtwait (copy)
    local Char = p20.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u21 = setmetatable({}, u2);
    u21._maid = Maid.new();
    local u22 = false;

    local function _() -- Line: 205
        -- upvalues: u22 (ref), u21 (copy)
        if not u22 then
            u22 = true;
            u21._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 212
        -- upvalues: u22 (ref), u21 (copy)
        if not u22 then
            u22 = true;
            u21._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 218, Name: DashEvent
        -- upvalues: Char (copy), HumanoidRootPart (copy), u21 (copy), Random_new_ret (ref), EFP (ref), TweenService (ref), u19 (ref), QuickFX (ref), script_vfx (ref), Able (ref), PlayAttachment (ref), dtwait (ref)
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Built, workspace.Map };

        local function Dash(p23) -- Line: 223
            -- upvalues: Char (ref), RaycastParams_new_ret (copy), HumanoidRootPart (ref), u21 (ref), Random_new_ret (ref), EFP (ref), TweenService (ref), u19 (ref), QuickFX (ref), script_vfx (ref), Able (ref), PlayAttachment (ref)
            local v24 = p23 or 1.5;
            local v25 = Char.HumanoidRootPart.CFrame * CFrame.new(0, 0, -5);
            local v26 = workspace:Raycast(v25.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

            if not v26 then
                return;
            end;

            local Material = v26.Material;
            local Color = v26.Instance.Color;
            local CFrame_new_ret = CFrame.new(v26.Position);
            local v27, v28, v29 = HumanoidRootPart.CFrame:ToOrientation();
            local v30 = 3 * v24;

            for i = 1, math.random(1, 2) do
                local v31 = u21._maid:give(Instance.new("Part"));
                v31.CanCollide = false;
                v31.Anchored = true;
                local v32 = Random_new_ret:NextNumber(0.3, 0.8) * 3 * v30;
                v31.Size = Vector3.new(v32, v32, v32);
                v31.Material = Material;
                v31.Color = Color;
                v31.CFrame = CFrame_new_ret * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10));
                local v33 = CFrame_new_ret * CFrame.Angles(v27, v28, v29) * CFrame.new(Random_new_ret:NextNumber(-5, 5) * v30, Random_new_ret:NextNumber(0, 3) * v30, Random_new_ret:NextNumber(5, 15) * v30);
                v31.Parent = EFP;
                local v34 = Random_new_ret:NextNumber(0.3, 0.6);
                TweenService:Create(v31, TweenInfo.new(v34, Enum.EasingStyle.Quad), {
                    Size = Vector3.new(0, 0, 0),
                    CFrame = v33 * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10))
                }):Play();
                game.Debris:AddItem(v31, v34);
                local _ = i;
            end;

            local v35, v36 = u19({
                dir = Vector3.new(0, -25, 0),
                orig = HumanoidRootPart.Position
            });

            if v35 then
                shared.repfire({
                    Effect = "Ground Crater",
                    Seed = math.random(1, 2000000000),
                    start = v36 + Vector3.new(0, 0.3, 0),
                    ["end"] = Vector3.new(0, -14, 0),
                    amount = 3,
                    size = 0.5,
                    dontcollide = game.Players:GetPlayerFromCharacter(Char),
                    nosmoke = true,
                    nosound = true
                });
            end;

            local v37 = QuickFX({
                FX = script_vfx.stuff.Blast2,
                Maid = u21._maid,
                Anchor = CFrame_new_ret
            });
            v37:ScaleTo(v24);
            Able({
                On = false,
                FX = v37
            });
            PlayAttachment(v37);
            local v38 = QuickFX({
                FX = script_vfx.stuff.Temp4,
                Maid = u21._maid,
                Anchor = CFrame_new_ret
            });
            v38:ScaleTo(v24);
            PlayAttachment(v38);
        end;

        dtwait(0.1);
        Dash(3);
        dtwait(0.65);
        Dash(2);
        dtwait(0.35);
        Dash();
        dtwait(0.3);
        Dash();
        dtwait(0.2);
        Dash();
        dtwait(0.175);
        Dash();
        dtwait(0.1);
        Dash();
    end);
    wait(10);

    if not u22 then
        u22 = true;
        u21._maid:doCleaning();
    end;
end;

return v1;