-- ModuleScript: Clash2
-- Path: ReplicatedStorage/Resources/Clash2

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local PlayMesh = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local _ = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local _ = game.Workspace.Camera;
local CFrame_new = CFrame.new;
local CFrame_Angles = CFrame.Angles;
local Vector3_new = Vector3.new;
local Color3_new = Color3.new;
local math_rad = math.rad;
local Color3_fromRGB_ret = Color3.fromRGB(100, 87, 171);
local u3 = CFrame_Angles(0, 1.5707963267948966, 0);
local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
local u4 = {};

local function getShardTI(p5) -- Line: 52
    -- upvalues: u4 (copy)
    local v6 = u4[p5];

    if not v6 then
        v6 = TweenInfo.new(p5, Enum.EasingStyle.Sine);
        u4[p5] = v6;
    end;

    return v6;
end;

local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Sine);
local u7 = {
    Time = 0.25,
    EasingStyle = "Sine",
    Goal = {
        Transparency = NumberSequence_new_ret
    }
};

function v1.Engage(p8) -- Line: 64
    -- upvalues: CFrame_new (copy), CFrame_Angles (copy), Debris (copy), PlayTween (copy), u7 (copy), u2 (copy), Maid (copy), dtwait (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy), Random_new_ret (copy), u3 (copy), EFP (copy), Color3_fromRGB_ret (copy), Vector3_new (copy), TweenService (copy), u4 (copy), Color3_new (copy), TweenInfo_new_ret (copy), RunService (copy), PlayMesh (copy), math_rad (copy)
    local Char = p8.Char;
    local Other = p8.Other;
    local _ = Char.Humanoid;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local Head = Char.Head;
    local Torso = Char.Torso;
    local u9 = Char["Right Arm"];
    local u10 = Char["Left Arm"];
    local HumanoidRootPart2 = Other.HumanoidRootPart;
    local Torso2 = Other.Torso;
    local Y = HumanoidRootPart.Size.Y;

    local function GetTorsoCF() -- Line: 80
        -- upvalues: HumanoidRootPart (copy), CFrame_new (ref), Torso (copy), CFrame_Angles (ref)
        local _, v11 = HumanoidRootPart.CFrame:ToOrientation();

        return CFrame_new(Torso.Position) * CFrame_Angles(0, v11, 0);
    end;

    local function EnableTrail(p12, p13, p14) -- Line: 86
        -- upvalues: Debris (ref), PlayTween (ref), u7 (ref)
        local v15 = p13.Attachment0:Clone();
        local v16 = p13.Attachment1:Clone();
        v15.Parent = p12;
        v16.Parent = p12;
        local u17 = 2;
        local u18 = { v15, v16 };

        for _, child in ipairs(p13:GetChildren()) do
            if child.ClassName == "Trail" then
                local v19 = child:Clone();
                v19.Attachment0 = v15;
                v19.Attachment1 = v16;
                v19.Parent = p12;
                u17 = u17 + 1;
                u18[u17] = v19;
            end;
        end;

        for i = 1, u17 do
            Debris:AddItem(u18[i], p14);
            local _ = i;
        end;

        task.delay(p14, function() -- Line: 110
            -- upvalues: u17 (ref), u18 (copy), PlayTween (ref), u7 (ref), Debris (ref)
            for i = 1, u17 do
                local v20 = u18[i];
                local v21;

                if v20.ClassName == "Trail" then
                    PlayTween(v20, u7);
                    Debris:AddItem(v20, 0.25);
                    v21 = i;
                else
                    v21 = i;
                end;
            end;
        end);

        return u18;
    end;

    local u22 = setmetatable({}, u2);
    u22._maid = Maid.new();
    local u23 = false;

    local function Clean() -- Line: 129
        -- upvalues: u23 (ref), u22 (copy)
        if not u23 then
            u23 = true;
            u22._maid:doCleaning();
        end;
    end;

    task.delay(10, function() -- Line: 136
        -- upvalues: u23 (ref), u22 (copy)
        if not u23 then
            u23 = true;
            u22._maid:doCleaning();
        end;
    end);
    local bind = p8.bind;
    local u24 = false;

    local function cancon() -- Line: 142
        -- upvalues: u24 (ref), bind (copy), Char (copy)
        if not u24 and (bind and (bind.Parent and Char.Parent)) then
            return true;
        end;

        u24 = true;

        return false;
    end;

    local function Garou() -- Line: 150
        -- upvalues: EnableTrail (copy), u9 (copy), u10 (copy), dtwait (ref), u24 (ref), bind (copy), Char (copy), QuickFX (ref), HumanoidRootPart2 (copy), CFrame_new (ref), u22 (copy), LifeScale (ref), PlayAttachment (ref)
        task.spawn(function() -- Line: 151
            -- upvalues: EnableTrail (ref), u9 (ref), u10 (ref), dtwait (ref), u24 (ref), bind (ref), Char (ref), QuickFX (ref), HumanoidRootPart2 (ref), CFrame_new (ref), u22 (ref), LifeScale (ref), PlayAttachment (ref)
            EnableTrail(u9, script.Garou.WaterPalm, 3);
            EnableTrail(u10, script.Garou.WaterPalm, 3);
            dtwait(0.3);
            local v25;

            if u24 or not (bind and (bind.Parent and Char.Parent)) then
                u24 = true;
                v25 = false;
            else
                v25 = true;
            end;

            if not v25 then
                return;
            end;

            local v26 = QuickFX({
                FX = script.Garou.pe,
                Anchor = HumanoidRootPart2.CFrame * CFrame_new(0, 0, 2),
                Maid = u22._maid
            });
            LifeScale({
                Scale = 1.5,
                FX = v26
            });
            PlayAttachment(v26);
        end);
    end;

    task.spawn(function() -- Line: 151
        -- upvalues: EnableTrail (copy), u9 (copy), u10 (copy), dtwait (ref), u24 (ref), bind (copy), Char (copy), QuickFX (ref), HumanoidRootPart2 (copy), CFrame_new (ref), u22 (copy), LifeScale (ref), PlayAttachment (ref)
        EnableTrail(u9, script.Garou.WaterPalm, 3);
        EnableTrail(u10, script.Garou.WaterPalm, 3);
        dtwait(0.3);
        local v27;

        if u24 or not (bind and (bind.Parent and Char.Parent)) then
            u24 = true;
            v27 = false;
        else
            v27 = true;
        end;

        if not v27 then
            return;
        end;

        local v28 = QuickFX({
            FX = script.Garou.pe,
            Anchor = HumanoidRootPart2.CFrame * CFrame_new(0, 0, 2),
            Maid = u22._maid
        });
        LifeScale({
            Scale = 1.5,
            FX = v28
        });
        PlayAttachment(v28);
    end);

    local function TP(p29) -- Line: 170
        -- upvalues: Random_new_ret (ref), u22 (copy), u3 (ref), EFP (ref), Color3_fromRGB_ret (ref), Vector3_new (ref), TweenService (ref), u4 (ref), CFrame_new (ref), Debris (ref)
        local Start = p29.Start;
        local End = p29.End;
        local v30 = p29.Scale or 1;
        local v31 = p29.Time or Random_new_ret:NextNumber(0.07, 0.1);
        local v32 = u22._maid:give(script.ShardSphere:Clone());
        local Position = Start.Position;
        local Position2 = End.Position;
        v32.CFrame = CFrame.lookAt(Position, Position2) * u3;
        v32.Parent = EFP;
        v32.Color = Color3_fromRGB_ret;
        local v33 = Random_new_ret:NextNumber(0.5, 0.7) * v30;
        v32.Size = Vector3_new(0.2, v33, v33);
        local v34 = (Position - Position2).Magnitude * 1.5;
        local v35 = u4[v31];

        if not v35 then
            v35 = TweenInfo.new(v31, Enum.EasingStyle.Sine);
            u4[v31] = v35;
        end;

        TweenService:Create(v32, v35, {
            Size = Vector3_new(v34, 0, 0),
            CFrame = v32.CFrame * CFrame_new(v34 * 0.5, 0, 0)
        }):Play();
        Debris:AddItem(v32, v31);
    end;

    task.delay(2.3, function() -- Line: 195
        -- upvalues: u24 (ref), bind (copy), Char (copy), QuickFX (ref), Head (copy), HumanoidRootPart2 (copy), u22 (copy), LifeScale (ref), PlayAttachment (ref), dtwait (ref), HumanoidRootPart (copy), CFrame_new (ref), Y (copy), Color3_new (ref), Other (copy), TweenService (ref), TweenInfo_new_ret (ref), u3 (ref)
        local v36;

        if u24 or not (bind and (bind.Parent and Char.Parent)) then
            u24 = true;
            v36 = false;
        else
            v36 = true;
        end;

        if not v36 then
            return;
        end;

        local v37 = QuickFX({
            FX = script.Hit,
            Anchor = CFrame.lookAt(Head.Position, HumanoidRootPart2.Position),
            Maid = u22._maid
        });
        LifeScale({
            Scale = 0.7,
            FX = v37
        });
        PlayAttachment(v37);
        dtwait(0.5);
        local v38;

        if u24 or not (bind and (bind.Parent and Char.Parent)) then
            u24 = true;
            v38 = false;
        else
            v38 = true;
        end;

        if not v38 then
            return;
        end;

        PlayAttachment((QuickFX({
            FX = script.Hit,
            Anchor = CFrame.lookAt(Head.Position, HumanoidRootPart2.Position),
            Maid = u22._maid
        })));
        dtwait(0.9);
        local v39;

        if u24 or not (bind and (bind.Parent and Char.Parent)) then
            u24 = true;
            v39 = false;
        else
            v39 = true;
        end;

        if not v39 then
            return;
        end;

        local CFrame2 = HumanoidRootPart.CFrame;
        local v40 = QuickFX({
            FX = script.Catch,
            Anchor = CFrame2 * CFrame_new(-1.5, -Y * 1.5, -1),
            Maid = u22._maid
        });
        v40:ScaleTo(0.7);
        PlayAttachment(v40);
        local v41 = u22._maid:give(Instance.new("Highlight"));
        v41.DepthMode = Enum.HighlightDepthMode.Occluded;
        v41.FillTransparency = 0;
        v41.FillColor = Color3_new(1, 1, 1);
        v41.OutlineTransparency = 1;
        v41.Parent = Other;
        TweenService:Create(v41, TweenInfo_new_ret, {
            FillTransparency = 1
        }):Play();
        local v42 = QuickFX({
            FX = script.GrabFX,
            Anchor = CFrame2 * CFrame_new(-3.5, 0, -1.8) * u3,
            Maid = u22._maid
        });
        v42:ScaleTo(1.5);
        LifeScale({
            Scale = 1,
            FX = v42
        });
        PlayAttachment(v42);
    end);
    task.delay(1.2, function() -- Line: 245
        -- upvalues: u24 (ref), bind (copy), Char (copy), QuickFX (ref), CFrame_new (ref), Torso2 (copy), Y (copy), u22 (copy), LifeScale (ref), PlayAttachment (ref)
        local v43;

        if u24 or not (bind and (bind.Parent and Char.Parent)) then
            u24 = true;
            v43 = false;
        else
            v43 = true;
        end;

        if not v43 then
            return;
        end;

        local v44 = QuickFX({
            FX = script.FirstLand,
            Anchor = CFrame_new(Torso2.Position) * CFrame_new(0, -Y * 1.5, 0),
            Maid = u22._maid
        });
        LifeScale({
            Scale = 0.5,
            FX = v44
        });
        PlayAttachment(v44);
    end);
    local u45 = nil;
    task.spawn(function() -- Line: 257
        -- upvalues: dtwait (ref), u24 (ref), bind (copy), Char (copy), RunService (ref), Torso2 (copy), u45 (ref), HumanoidRootPart (copy), CFrame_new (ref), Random_new_ret (ref), TP (copy), QuickFX (ref), u22 (copy), PlayAttachment (ref), PlayMesh (ref), CFrame_Angles (ref), math_rad (ref)
        dtwait(1.5);
        local v46;

        if u24 or not (bind and (bind.Parent and Char.Parent)) then
            u24 = true;
            v46 = false;
        else
            v46 = true;
        end;

        if not v46 then
            return;
        end;

        local v47 = tick();
        local RenderStepped = RunService.RenderStepped;

        while tick() - v47 < 2.2 do
            local v48;

            if u24 or not (bind and (bind.Parent and Char.Parent)) then
                u24 = true;
                v48 = false;
            else
                v48 = true;
            end;

            if not v48 then
                break;
            end;

            local Position = Torso2.Position;
            local v49 = false;
            local v50;

            if u45 then
                v50 = (u45 - Position).Magnitude > 1 and true or v49;
            else
                v50 = true;
                u45 = Position;
            end;

            if v50 then
                local v51 = HumanoidRootPart.CFrame * CFrame_new(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-4, 4), Random_new_ret:NextNumber(-10, 10));
                TP({
                    Scale = 3,
                    Time = 0.07,
                    Start = v51,
                    End = CFrame.lookAt(u45, Position)
                });
                PlayAttachment((QuickFX({
                    FX = script.Part,
                    Anchor = v51,
                    Maid = u22._maid
                })));

                for i = 1, 3 do
                    local v52 = script.WindTime:Clone();
                    v52:ScaleTo(Random_new_ret:NextNumber(0.2, 0.5));
                    PlayMesh({
                        T = 0.98,
                        Model = v52,
                        Anchor = v51 * CFrame_new(0, Random_new_ret:NextNumber(0, 0.5), 0) * CFrame_Angles(math_rad((Random_new_ret:NextNumber(0, 360))), math_rad((Random_new_ret:NextNumber(0, 360))), (math_rad((Random_new_ret:NextNumber(0, 360))))),
                        Info = TweenInfo.new(Random_new_ret:NextNumber(0.1, 0.2), Enum.EasingStyle.Sine)
                    });
                    local _ = i;
                end;

                u45 = Position;
            end;

            RenderStepped:Wait();
        end;
    end);
    task.wait(7);

    if not u23 then
        u23 = true;
        u22._maid:doCleaning();
    end;
end;

return v1;