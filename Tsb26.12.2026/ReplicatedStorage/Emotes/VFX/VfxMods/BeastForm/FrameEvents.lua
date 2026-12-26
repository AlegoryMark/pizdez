-- ModuleScript: FrameEvents
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/BeastForm/FrameEvents

-- Decompiled with Potassium's decompiler.

local v1 = {};
local Debris = game:GetService("Debris");
game:GetService("TweenService");
local Workspace = game:GetService("Workspace");

local function Emit(p2, p3) -- Line: 7
    -- upvalues: Workspace (copy), Debris (copy)
    local v4 = p3 or 1;
    local v5 = p2:Clone();

    if not v5 then
        return;
    end;

    if v5:IsA("Model") then
        if p2:IsA("Model") then
            v5:PivotTo(p2:GetPivot());
        end;
    elseif v5:IsA("BasePart") then
        v5.CFrame = p2.CFrame;
        v5.Anchored = true;
        v5.CanCollide = false;
    end;

    v5.Parent = Workspace.Thrown;
    local v6 = 1;

    for _, descendant in ipairs(v5:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v7 = descendant:GetAttribute("EmitCount") or 1;
            local Max = descendant.Lifetime.Max;

            if v6 >= Max then
                Max = v6;
            end;

            if v4 ~= 1 then
                descendant.Speed = NumberRange.new(descendant.Speed.Min * v4, descendant.Speed.Max * v4);
            end;

            descendant:Emit(v7 * v4);
            v6 = Max;
        elseif descendant:IsA("Beam") then
            descendant.Enabled = true;
            task.delay(0.1, function() -- Line: 43
                -- upvalues: descendant (copy)
                descendant.Enabled = false;
            end);
        elseif descendant:IsA("Sound") then
            descendant:Play();

            if v6 < descendant.TimeLength then
                v6 = descendant.TimeLength;
            end;
        elseif descendant:IsA("Trail") then
            descendant.Enabled = true;

            if v6 < descendant.Lifetime then
                v6 = descendant.Lifetime;
            end;
        elseif descendant:IsA("BasePart") and descendant.Name == "Start" then
            descendant.Transparency = 1;
        end;
    end;

    Debris:AddItem(v5, v6 + 2);
end;

v1.frameEvents = {
    [45] = function(u8) -- Line: 64
        task.spawn(function() -- Line: 65
            -- upvalues: u8 (copy)
            local Seq_45 = u8.PreloadedImages.Seq_45;

            if not Seq_45 then
                return;
            end;

            local backgroundImage = u8.backgroundImage;
            local v9 = #Seq_45;
            local v10 = {};

            for i, v in ipairs(Seq_45) do
                v.Parent = backgroundImage;
                v.BackgroundTransparency = 1;
                v.Position = UDim2.fromScale(0.5, 0.5);
                v.AnchorPoint = Vector2.new(0.5, 0.5);
                v.Size = UDim2.fromOffset(1, 1);
                v.ScaleType = Enum.ScaleType.Crop;
                v.ZIndex = -2;
                v.ImageColor3 = Color3.new(0.513725, 0.105882, 0.105882);
                v10[i] = v;
            end;

            for i, v in ipairs(v10) do
                local v11 = v10[i - 1];

                if v11 then
                    v11:Destroy();
                end;

                v.Size = UDim2.fromScale(1, 1);
                task.wait(5 / v9);
            end;

            if v10[v9] then
                v10[v9]:Destroy();
            end;
        end);
    end,

    [57] = function(p12) -- Line: 100
        for _, descendant in pairs(p12.vfx.HeadFx.Sweat:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = true;
            end;
        end;

        if p12.cameraRig then
            for _, descendant in pairs(p12.cameraRig.CamPart.Beams.M0:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    descendant.Enabled = true;
                end;
            end;
        end;
    end,

    [60] = function(u13) -- Line: 117
        task.spawn(function() -- Line: 118
            -- upvalues: u13 (copy)
            local Seq_60_1 = u13.PreloadedImages.Seq_60_1;

            if not Seq_60_1 then
                return;
            end;

            local backgroundImage = u13.backgroundImage;
            local v14 = #Seq_60_1;
            local v15 = {};

            for i, v in ipairs(Seq_60_1) do
                v.Parent = backgroundImage;
                v.BackgroundTransparency = 1;
                v.Position = UDim2.fromScale(0.5, 0.5);
                v.AnchorPoint = Vector2.new(0.5, 0.5);
                v.Size = UDim2.fromOffset(1, 1);
                v.ScaleType = Enum.ScaleType.Crop;
                v.ZIndex = 2;
                v15[i] = v;
            end;

            for i, v in ipairs(v15) do
                local v16 = v15[i - 1];

                if v16 then
                    v16:Destroy();
                end;

                v.Size = UDim2.fromScale(1, 1);
                task.wait(4 / v14);
            end;

            if v15[v14] then
                v15[v14]:Destroy();
            end;
        end);
        task.spawn(function() -- Line: 150
            -- upvalues: u13 (copy)
            local Seq_60_2 = u13.PreloadedImages.Seq_60_2;
            local backgroundImage = u13.backgroundImage;

            if not Seq_60_2 then
                return;
            end;

            local v17 = #Seq_60_2;
            local v18 = {};

            for i, v in ipairs(Seq_60_2) do
                v.Parent = backgroundImage;
                v.BackgroundTransparency = 1;
                v.Position = UDim2.fromScale(0.5, 0.5);
                v.AnchorPoint = Vector2.new(0.5, 0.5);
                v.Size = UDim2.fromOffset(1, 1);
                v.ScaleType = Enum.ScaleType.Crop;
                v.ZIndex = 6;
                v18[i] = v;
            end;

            for i, v in ipairs(v18) do
                local v19 = v18[i - 1];

                if v19 then
                    v19:Destroy();
                end;

                v.Size = UDim2.fromScale(1, 1);
                task.wait(4 / v17);
            end;

            if v18[v17] then
                v18[v17]:Destroy();
            end;
        end);
    end,

    [350] = function(p20) -- Line: 186
        local StarFx = p20.vfx.HeadFx.StarFx;
        StarFx.Parent.Transparency = 1;

        for _, descendant in pairs(StarFx:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 193
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            end;
        end;

        if p20.cameraRig then
            for _, descendant in pairs(p20.cameraRig.CamPart.Fx.Emit1:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 203
                        -- upvalues: descendant (copy)
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end);
                end;
            end;
        end;
    end,

    [372] = function(u21) -- Line: 210
        -- upvalues: Emit (copy)
        for _, descendant in pairs(u21.vfx.RoarFx:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = true;
            end;
        end;

        Emit(u21.vfx.RoarFx.Debris);

        if u21.cameraRig then
            for _, descendant in pairs(u21.cameraRig.CamPart.Beams.M0:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                    descendant.Enabled = false;
                end;
            end;
        end;

        task.spawn(function() -- Line: 231
            -- upvalues: u21 (copy)
            local Seq_372 = u21.PreloadedImages.Seq_372;

            if not Seq_372 then
                return;
            end;

            local label = u21.vfx.Image.screen.label;
            local v22 = #Seq_372;
            local v23 = {};

            for i, v in ipairs(Seq_372) do
                v.Parent = label;
                v.BackgroundTransparency = 1;
                v.Position = UDim2.fromScale(0.5, 0.5);
                v.AnchorPoint = Vector2.new(0.5, 0.5);
                v.Size = UDim2.fromOffset(1, 1);
                v.ScaleType = Enum.ScaleType.Fit;
                v.ZIndex = 15;
                v.ImageColor3 = Color3.new(1, 0.313725, 0.313725);
                v23[i] = v;
            end;

            for i, v in ipairs(v23) do
                local v24 = v23[i - 1];

                if v24 then
                    v24:Destroy();
                end;

                v.Size = UDim2.fromScale(1, 1);
                task.wait(3 / v22);
            end;

            if v23[v22] then
                v23[v22]:Destroy();
            end;
        end);
    end,

    [388] = function(p25) -- Line: 265
        -- upvalues: Emit (copy)
        Emit(p25.vfx.Mesh.Roar);
        Emit(p25.vfx.RoarFx.Debris);

        for _, descendant in pairs(p25.vfx.HeadFx.Sweat:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = false;
            end;
        end;
    end,

    [408] = function(p26) -- Line: 286
        -- upvalues: Emit (copy)
        Emit(p26.vfx.RoarFx.Debris);
    end,

    [424] = function(p27) -- Line: 287
        -- upvalues: Emit (copy)
        Emit(p27.vfx.RoarFx.Debris);
    end,

    [439] = function(p28) -- Line: 288
        -- upvalues: Emit (copy)
        Emit(p28.vfx.RoarFx.Debris);
    end,

    [457] = function(p29) -- Line: 289
        -- upvalues: Emit (copy)
        Emit(p29.vfx.RoarFx.Debris);
    end,

    [473] = function(p30) -- Line: 290
        -- upvalues: Emit (copy)
        Emit(p30.vfx.RoarFx.Debris);
    end,

    [489] = function(p31) -- Line: 292
        for _, descendant in pairs(p31.vfx.RoarFx:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                descendant.Enabled = false;
            end;
        end;
    end,

    [490] = function(u32) -- Line: 301
        task.spawn(function() -- Line: 302
            -- upvalues: u32 (copy)
            local Seq_490 = u32.PreloadedImages.Seq_490;

            if not Seq_490 then
                return;
            end;

            local backgroundImage = u32.backgroundImage;
            local v33 = #Seq_490;
            local v34 = {};

            for i, v in ipairs(Seq_490) do
                v.Parent = backgroundImage;
                v.BackgroundTransparency = 1;
                v.Position = UDim2.fromScale(0.5, 0.5);
                v.AnchorPoint = Vector2.new(0.5, 0.5);
                v.Size = UDim2.fromOffset(1, 1);
                v.ScaleType = Enum.ScaleType.Crop;
                v.ZIndex = 2;
                v.ImageColor3 = Color3.new(1, 0.388235, 0.388235);
                v34[i] = v;
            end;

            for i, v in ipairs(v34) do
                local v35 = v34[i - 1];

                if v35 then
                    v35:Destroy();
                end;

                v.Size = UDim2.fromScale(1, 1);
                task.wait(2.125 / v33);
            end;

            if v34[v33] then
                v34[v33]:Destroy();
            end;
        end);
    end,

    [621] = function(p36) -- Line: 336
        for _, descendant in pairs(p36.vfx.AuraEmitFx:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 340
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            end;
        end;
    end
};
v1.fovKeyframes = {
    [0] = 70,
    [26] = 36.8276,
    [32] = 33.0732,
    [70] = 34,
    [144] = 34,
    [164] = 50,
    [184] = 41.3043,
    [190] = 40.7826,
    [210] = 46,
    [226] = 30,
    [227] = 26,
    [264] = 37,
    [283] = 22.3182,
    [289] = 18,
    [295] = 16.1519,
    [371] = 20,
    [379] = 30,
    [387] = 14,
    [413] = 40,
    [469] = 58.9831,
    [475] = 61.5789,
    [485] = 66.8421,
    [491] = 72.6721,
    [497] = 83.8462,
    [498] = 86.1538,
    [505] = 93.8462,
    [506] = 70,
    [625] = 70,
    [626] = 15.9483,
    [632] = 16.4615,
    [639] = 17.5385,
    [645] = 17.4375,
    [662] = 12
};
v1.brightnessKeyframes = {
    [376] = 0,
    [379] = 15,
    [388] = 2,
    [392] = 4,
    [395] = 0,
    [398] = 15,
    [407] = 2,
    [411] = 4,
    [414] = 0,
    [417] = 15,
    [426] = 2,
    [430] = 4,
    [434] = 0,
    [437] = 15,
    [446] = 2,
    [450] = 4,
    [454] = 0,
    [457] = 15,
    [466] = 2,
    [470] = 4,
    [489] = 4,
    [492] = 55,
    [497] = 0
};
v1.colorCorrectionKeyframes = {
    Brightness = {
        [0] = 0,
        [39] = -0.1,
        [352] = 0,
        [354] = 0.1,
        [370] = 0.1,
        [373] = 0.1,
        [494] = -0.3,
        [500] = -1,
        [540] = -1,
        [541] = 0,
        [626] = 0,
        [627] = 0.5,
        [644] = 0
    },
    Contrast = {
        [0] = 0,
        [39] = 0.5,
        [352] = 0,
        [354] = 0.5,
        [370] = 0.5,
        [373] = 0.7,
        [494] = 0.4,
        [496] = 1,
        [527] = 0,
        [626] = 0,
        [627] = -1,
        [640] = 0
    },
    Saturation = {
        [0] = 0,
        [39] = -0.2,
        [352] = 0,
        [354] = -0.2,
        [370] = -0.2,
        [373] = -0.4,
        [494] = -0.25,
        [496] = -0.25,
        [527] = 0,
        [626] = 0,
        [627] = 0
    },
    TintColor = {
        [0] = Color3.new(1, 1, 1),
        [39] = Color3.new(1, 1, 1),
        [352] = Color3.new(1, 1, 1),
        [354] = Color3.new(1, 1, 1),
        [370] = Color3.new(1, 1, 1),
        [373] = Color3.new(1, 1, 1),
        [494] = Color3.new(1, 1, 1),
        [496] = Color3.new(1, 0.305882, 0.305882),
        [512] = Color3.new(1, 0.305882, 0.305882),
        [527] = Color3.new(1, 1, 1),
        [626] = Color3.new(1, 1, 1),
        [627] = Color3.new(1, 0.0117647, 0.0117647),
        [634] = Color3.new(1, 0.0117647, 0.0117647),
        [657] = Color3.new(1, 1, 1)
    }
};
v1.transparencyKeyframes = {
    [364] = 1,
    [384] = 0.45,
    [516] = 0.45,
    [528] = 1
};
v1.imageTransparencyKeyframes = {
    [365] = 1,
    [384] = 0,
    [516] = 0,
    [528] = 1,
    [650] = 1,
    [657] = 0,
    [700] = 1
};
v1.transparencyKeyframes2 = {
    [374] = 1,
    [384] = 0,
    [516] = 0,
    [528] = 1
};
v1.ambientKeyframes = {
    Ambient = {
        [321] = Color3.new(0.27451, 0.27451, 0.27451),
        [346] = Color3.new(0.572549, 0.0943022, 0.0943022),
        [512] = Color3.new(0.572549, 0.0943022, 0.0943022),
        [531] = Color3.new(0.27451, 0.27451, 0.27451)
    },
    OutdoorAmbient = {
        [321] = Color3.new(0.27451, 0.27451, 0.27451),
        [346] = Color3.new(0.572549, 0.0943022, 0.0943022),
        [512] = Color3.new(0.572549, 0.0943022, 0.0943022),
        [531] = Color3.new(0.27451, 0.27451, 0.27451)
    }
};
v1.highlightKeyframes = {
    user = {
        Enabled = {
            [0] = true,
            [443] = true,
            [448] = true,
            [479] = true,
            [726] = true
        },
        OutlineTransparency = { 1 },
        OutlineColor = { Color3.new(1, 1, 1) },
        FillTransparency = {
            [0] = 1,
            [364] = 1,
            [380] = 0,
            [497] = 0,
            [503] = 1
        },
        FillColor = { Color3.new(0, 0, 0) }
    }
};
v1.imageKeyframes = {
    imagelabel = {
        ImageColor3 = {
            [0] = Color3.new(1, 1, 1),
            [16] = Color3.new(0, 0, 0),
            [52] = Color3.new(0, 0, 0),
            [62] = Color3.new(0, 0, 0),
            [436] = Color3.new(0, 0, 0),
            [649] = Color3.new(0, 0, 0),
            [659] = Color3.new(0, 0, 0)
        },
        ImageTransparency = {
            [0] = 1,
            [16] = 0,
            [52] = 0,
            [62] = 1,
            [365] = 1,
            [384] = 0,
            [436] = 1,
            [516] = 0,
            [528] = 1,
            [649] = 0,
            [657] = 0,
            [659] = 1,
            [700] = 1
        }
    }
};

return v1;