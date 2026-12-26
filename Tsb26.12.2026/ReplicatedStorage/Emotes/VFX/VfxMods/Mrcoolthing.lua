-- ModuleScript: Mrcoolthing
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Mrcoolthing

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
game:GetService("RunService");
local Thrown = game.Workspace.Thrown;
local l_script = script;
local meshflipbookIDS = require(l_script.meshflipbookIDS);
local Vfxmodule = require(l_script.Vfxmodule);
local Flowerchargeids = meshflipbookIDS.Flowerchargeids;
local _ = meshflipbookIDS.orbchargeids;
local coneids = meshflipbookIDS.coneids;
local Beamoverlayids = meshflipbookIDS.Beamoverlayids;
local cylinderupids = meshflipbookIDS.cylinderupids;
local v1 = {};

local function emitbeamring(u2, u3, u4) -- Line: 33
    -- upvalues: l_script (copy), Thrown (copy), TweenService (copy), Vfxmodule (copy), cylinderupids (copy), Debris (copy)
    task.spawn(function() -- Line: 34
        -- upvalues: u3 (copy), l_script (ref), u2 (copy), Thrown (ref), TweenService (ref), Vfxmodule (ref), cylinderupids (ref), Debris (ref), u4 (copy)
        for i = 1, u3 do
            local u5 = l_script.Meshassets.beamup:Clone();
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            u5.CFrame = u2 * CFrame_Angles(0, math.rad(math_random_ret), 0) * CFrame.new(0, 0, 0);
            u5.Parent = Thrown;
            local v6 = math.random(2000, 2500) / 100 * 4;
            local v7 = math.random(3500, 4000) / 100 * 4;
            local v8 = math.random(600, 700) / 1000;
            local v9 = {
                Scale = Vector3.new(v6, v7, v6)
            };
            local v10 = {};
            local v11 = u5.CFrame * CFrame.new(0, 140, 0);
            local CFrame_Angles2 = CFrame.Angles;
            local math_random_ret2 = math.random(160, 179);
            v10.CFrame = v11 * CFrame_Angles2(0, math.rad(math_random_ret2), 0);
            local TweenInfo_new_ret = TweenInfo.new(v8, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
            local v12 = TweenService:Create(u5.Mesh, TweenInfo_new_ret, v9);
            TweenService:Create(u5, TweenInfo_new_ret, v10):Play();
            v12:Play();
            Vfxmodule.textureflipbook(u5.Decal, cylinderupids, v8 * 0.9, function() -- Line: 50
                -- upvalues: u5 (copy)
                if u5 and u5.Parent then
                    u5:Destroy();
                end;
            end);
            Debris:AddItem(u5, v8 * 1.2);
            task.wait(u4);
            local _ = i;
        end;
    end);
end;

local function emittwirlers(u13, u14, u15) -- Line: 59
    -- upvalues: l_script (copy), Thrown (copy), TweenService (copy), Vfxmodule (copy), Flowerchargeids (copy), Debris (copy)
    task.spawn(function() -- Line: 60
        -- upvalues: u14 (copy), l_script (ref), u13 (copy), Thrown (ref), TweenService (ref), Vfxmodule (ref), Flowerchargeids (ref), Debris (ref), u15 (copy)
        for i = 1, u14 do
            local u16 = l_script.Meshassets.Twirlinglines:Clone();
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            u16.CFrame = u13 * CFrame_Angles(0, math.rad(math_random_ret), 0) * CFrame.new(0, 120, 0);
            u16.Parent = Thrown;
            local v17 = math.random(350, 550) / 100 * 4;
            local v18 = math.random(500, 800) / 100 * 4;
            local v19 = math.random(800, 1400) / 1000;
            local v20 = {
                Scale = Vector3.new(v17, v18, v17)
            };
            local v21 = {};
            local v22 = u16.CFrame * CFrame.new(0, 0, 0);
            local CFrame_Angles2 = CFrame.Angles;
            local math_random_ret2 = math.random(160, 179);
            v21.CFrame = v22 * CFrame_Angles2(0, math.rad(math_random_ret2), 0);
            local TweenInfo_new_ret = TweenInfo.new(v19, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
            local v23 = TweenService:Create(u16.Mesh, TweenInfo_new_ret, v20);
            TweenService:Create(u16, TweenInfo_new_ret, v21):Play();
            v23:Play();
            Vfxmodule.textureflipbook(u16.Decal, Flowerchargeids, v19 * 0.9, function() -- Line: 74
                -- upvalues: u16 (copy)
                if u16 and u16.Parent then
                    u16:Destroy();
                end;
            end);
            Debris:AddItem(u16, v19 * 1.2);
            task.wait(u15);
            local _ = i;
        end;
    end);
end;

local function emitconemesh(u24, u25, u26) -- Line: 83
    -- upvalues: l_script (copy), Thrown (copy), TweenService (copy), Vfxmodule (copy), coneids (copy), Debris (copy)
    task.spawn(function() -- Line: 84
        -- upvalues: u25 (copy), l_script (ref), u24 (copy), Thrown (ref), TweenService (ref), Vfxmodule (ref), coneids (ref), Debris (ref), u26 (copy)
        for i = 1, u25 do
            local u27 = l_script.Meshassets.conemesh:Clone();
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            u27.CFrame = u24 * CFrame_Angles(0, math.rad(math_random_ret), 0);
            u27.Parent = Thrown;
            local v28 = math.random(15, 23) * 4;
            local v29 = math.random(10, 22) * 4;
            local v30 = math.random(750, 1100) / 1000;
            local v31 = {
                Scale = Vector3.new(v28, v29, v28)
            };
            local TweenInfo_new_ret = TweenInfo.new(v30, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
            TweenService:Create(u27.Mesh, TweenInfo_new_ret, v31):Play();
            Vfxmodule.textureflipbook(u27.Decal, coneids, v30, function() -- Line: 96
                -- upvalues: u27 (copy)
                if u27 and u27.Parent then
                    u27:Destroy();
                end;
            end);
            Debris:AddItem(u27, v30 * 1.2);
            task.wait(u26);
            local _ = i;
        end;
    end);
end;

local function emitwindtwirlmesh(u32, u33, u34) -- Line: 105
    -- upvalues: l_script (copy), Thrown (copy), TweenService (copy), Debris (copy)
    task.spawn(function() -- Line: 106
        -- upvalues: u33 (copy), l_script (ref), u32 (copy), Thrown (ref), TweenService (ref), Debris (ref), u34 (copy)
        for i = 1, u33 do
            local v35 = l_script.Meshassets.vpwindtwirl:Clone();
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            v35.CFrame = u32 * CFrame_Angles(0, math.rad(math_random_ret), 0);
            v35.Parent = Thrown;
            local _ = math.random(15, 23) * 4;
            local _ = math.random(3, 12) * 4;
            local math_random_ret2 = math.random(50, 110);
            local math_random_ret3 = math.random(50, 100);
            local v36 = math.random(750, 1100) / 1000;
            local v37 = {
                Transparency = 1,
                Size = Vector3.new(math_random_ret2, math_random_ret3, math_random_ret2)
            };
            local v38 = v35.CFrame * CFrame.new(0, math_random_ret3 * 0.5, 0);
            local CFrame_Angles2 = CFrame.Angles;
            local math_random_ret4 = math.random(150, 179);
            v37.CFrame = v38 * CFrame_Angles2(0, math.rad(math_random_ret4), 0);
            TweenService:Create(v35, TweenInfo.new(v36, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0), v37):Play();
            Debris:AddItem(v35, v36 * 1.2);
            task.wait(u34);
            local _ = i;
        end;
    end);
end;

local function emitVPtorus(u39, u40, u41) -- Line: 130
    -- upvalues: l_script (copy), Thrown (copy), TweenService (copy), Debris (copy)
    task.spawn(function() -- Line: 131
        -- upvalues: u40 (copy), l_script (ref), u39 (copy), Thrown (ref), TweenService (ref), Debris (ref), u41 (copy)
        for i = 1, u40 do
            local v42 = l_script.Meshassets.vptorus:Clone();
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-25, 25);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(-360, 360);
            local math_rad_ret2 = math.rad(math_random_ret2);
            local math_random_ret3 = math.random(-25, 25);
            v42.CFrame = u39 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
            v42.Parent = Thrown;
            local v43 = math.random(700, 1200) / 1000;
            local v44 = math.random(8, 16) * 4;
            local v45 = math.random(80, 130) * 4;
            local v46 = {
                Transparency = 1,
                Size = Vector3.new(v45, v44, v45)
            };
            local CFrame2 = v42.CFrame;
            local CFrame_Angles2 = CFrame.Angles;
            local math_random_ret4 = math.random(-179, 179);
            v46.CFrame = CFrame2 * CFrame_Angles2(0, math.rad(math_random_ret4), 0);
            TweenService:Create(v42, TweenInfo.new(v43, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0), v46):Play();
            Debris:AddItem(v42, v43 * 1.2);
            task.wait(u41);
            local _ = i;
        end;
    end);
end;

local function meteor(u47, u48) -- Line: 158
    -- upvalues: l_script (copy), TweenService (copy), Thrown (copy), Vfxmodule (copy), Flowerchargeids (copy), Debris (copy), Beamoverlayids (copy)
    print("METEOR");
    local u49 = l_script.modelscaler:Clone();
    u49:ScaleTo(4);
    game.Debris:AddItem(u49, 10);
    local TrailsHolder = u49.TrailsHolder;
    TrailsHolder.CFrame = u47 * CFrame.new(0, 1400, 0);
    local v50 = {};
    local CFrame_Angles = CFrame.Angles;
    local math_random_ret = math.random(130, 179);
    v50.CFrame = u47 * CFrame_Angles(0, math.rad(math_random_ret), 0);
    local TweenInfo_new_ret = TweenInfo.new(3, Enum.EasingStyle.Quart, Enum.EasingDirection.In, 0, false, 0);
    local v51 = TweenService:Create(TrailsHolder, TweenInfo_new_ret, v50);
    TrailsHolder.Parent = Thrown;
    game.Debris:AddItem(TrailsHolder, 10);
    Vfxmodule.EmitAttributes(TrailsHolder);
    v51:Play();
    local Particles = u49.Particles;
    Particles.CFrame = u47;
    Particles.Parent = Thrown;
    game.Debris:AddItem(Particles, 10);

    for _, child in TrailsHolder.Attachmentparent:GetChildren() do
        if child:IsA("Attachment") then
            local v52 = {
                CFrame = CFrame.new(0, 0, 0)
            };
            TweenService:Create(child, TweenInfo.new(0.6000000000000001, Enum.EasingStyle.Exponential, Enum.EasingDirection.In, 0, false, 2.4000000000000004), v52):Play();
        end;
    end;

    local v53 = {
        CFrame = TrailsHolder.Attachmentparent.CFrame * CFrame.Angles(0, 3.0543261909900767, 0)
    };
    TweenService:Create(TrailsHolder.Attachmentparent, TweenInfo_new_ret, v53):Play();
    task.spawn(function() -- Line: 204
        -- upvalues: u47 (copy), u48 (copy), l_script (ref), Thrown (ref), Vfxmodule (ref), Flowerchargeids (ref), Particles (copy), u49 (copy), TweenService (ref), Debris (ref), Beamoverlayids (ref)
        local function u56(p54, p55) -- Line: 206
            -- upvalues: u47 (ref)
            local Character = game.Players.LocalPlayer.Character;

            if Character and (Character.PrimaryPart and (Character.PrimaryPart.Position - u47.Position).Magnitude <= 80) then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = p55.shake,
                    Last = p55.last
                });
            end;
        end;

        task.wait(2.7);
        warn("explode?");
        warn(tick() - u48);
        local u57 = l_script.Meshassets.twirlingflower:Clone();
        u57.CFrame = u47 * CFrame.new(0, 90, 0);
        u57.Mesh.Scale = u57.Mesh.Scale * 4;
        u57.Parent = Thrown;
        game.Debris:AddItem(u57, 10);
        print(u57.Decal.Color3);
        Vfxmodule.textureflipbook(u57.Decal, Flowerchargeids, 0.8999999999999999, function() -- Line: 231
            -- upvalues: u57 (copy)
            if u57 and u57.Parent then
                u57:Destroy();
            end;
        end);
        Vfxmodule.EmitAttributes(Particles.flowercharge);
        shared.sfx({
            SoundId = "rbxassetid://123325649038297",
            Volume = 6,
            RollOffMaxDistance = 500,
            CFrame = u47,
            RollOffMode = Enum.RollOffMode.LinearSquare
        }):Play();
        task.delay(0.705, function() -- Line: 248
            -- upvalues: u56 (copy), u47 (ref)
            u56(40, {
                shake = 20,
                last = 5
            });
            shared.sfx({
                SoundId = "rbxassetid://73031818958325",
                Volume = 6,
                RollOffMaxDistance = 500,
                CFrame = u47,
                RollOffMode = Enum.RollOffMode.LinearSquare
            }):Play();
        end);
        task.wait(0.7124999999999999);
        task.spawn(function() -- Line: 263
            -- upvalues: u49 (ref), u47 (ref), Thrown (ref), TweenService (ref), Vfxmodule (ref), Particles (ref), l_script (ref), Debris (ref), Beamoverlayids (ref)
            local Beampart = u49.Beampart;
            game.Debris:AddItem(Beampart, 13);

            for _, descendant in pairs(Beampart.Enabled.specs:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.ZOffset = descendant.ZOffset - 160;
                    print("FIXED");
                end;
            end;

            Beampart.CFrame = u47;
            Beampart.Parent = Thrown;
            local v58 = {
                CFrame = Beampart.Receivergoal1.CFrame
            };
            local v59 = {
                CFrame = Beampart.Receivergoal2.CFrame
            };
            local TweenInfo_new_ret2 = TweenInfo.new(0.21000000000000002, Enum.EasingStyle.Circular, Enum.EasingDirection.Out, 0, false, 0);
            local TweenInfo_new_ret3 = TweenInfo.new(3.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0);
            local v60 = TweenService:Create(Beampart.Receiver, TweenInfo_new_ret2, v58);
            local u61 = TweenService:Create(Beampart.Receiver, TweenInfo_new_ret3, v59);
            Vfxmodule.EmitAttributes(Particles.Detonate);
            local u62 = script.SpaceBoom2:Clone();
            u62:PivotTo(Beampart:GetPivot());
            u62.Parent = game.Workspace.Thrown;
            u62:ScaleTo(4);
            game.Debris:AddItem(u62, 10);

            for _, descendant in pairs(Beampart.Attachment:GetDescendants()) do
                if descendant:IsA("Beam") then
                    local Width0 = descendant.Width0;
                    local Width1 = descendant.Width1;
                    descendant.Width0 = 0;
                    descendant.Width1 = 0;
                    descendant.ZOffset = descendant.ZOffset + 0.5;
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Width0 = Width0 * 0.1,
                        Width1 = Width1 * 0.1
                    }):Play();
                end;
            end;

            for _, child in Beampart:GetChildren() do
                if child:IsA("ParticleEmitter") then
                    child:Emit(child:GetAttribute("EmitCount"));
                end;
            end;

            local v63 = l_script.Meshassets.Impactmesh:Clone();
            v63.CFrame = u47;
            local v64 = TweenService:Create(v63, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Size = Vector3.new(0.1, 70, 0.1),
                CFrame = v63.CFrame * CFrame.new(0, 33, 0)
            });
            v63.Parent = Thrown;
            v64:Play();
            Debris:AddItem(v63, 1);
            v60:Play();
            v60.Completed:Connect(function() -- Line: 325
                -- upvalues: u61 (copy)
                u61:Play();
            end);
            local u65 = Vfxmodule.textureflipbookLoop(Beampart.beamparent.s1swirloverlay, Beamoverlayids, 2);
            task.spawn(function() -- Line: 333
                -- upvalues: Beampart (copy), Vfxmodule (ref), u62 (copy), u65 (copy)
                task.wait(4);

                for _, descendant in Beampart:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                Vfxmodule.Closebeam(Beampart, 0.5);

                for _, descendant in pairs(u62:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                task.wait(0.5);
                u65:Stop();
            end);
        end);
    end);

    return v51;
end;

function v1.pillarthingyemit(p66, p67: any) -- Line: 362
    -- upvalues: meteor (copy)
    meteor(p66, p67);
end;

return v1;