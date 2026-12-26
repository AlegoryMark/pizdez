-- ModuleScript: DemonSoul
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/DemonSoul

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local ContentProvider = game:GetService("ContentProvider");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local Kit = script:WaitForChild("Kit");
local CFrame_new_ret = CFrame.new(0, -50, -250);
local CFrame_Angles_ret = CFrame.Angles(0, 3.141592653589793, 0);
local u4 = {
    WORLD_FRAME = 101,
    RETURN_FRAME = 316.4,

    preload = function() -- Line: 29, Name: preload
        -- upvalues: Kit (copy)
        local v1 = {};

        for _, v in ipairs({ "Impact", "Impact2", "Transition" }) do
            local Frames = Kit[v].Frames;

            for i = 1, #Frames:GetChildren() do
                local v2 = Frames:FindFirstChild((tostring(i)));
                local v3;

                if v2 then
                    table.insert(v1, v2);
                    v3 = i;
                else
                    v3 = i;
                end;
            end;
        end;

        return v1;
    end
};
local u5 = false;

function u4.warm() -- Line: 42
    -- upvalues: u5 (ref), u4 (copy), ContentProvider (copy)
    if u5 then
        return;
    end;

    u5 = true;
    task.spawn(function() -- Line: 45
        -- upvalues: u4 (ref), ContentProvider (ref)
        local v6 = u4.preload();

        for i = 1, #v6, 10 do
            local _ = i;
            local v7 = {};

            for i2 = i, math.min(i + 9, #v6) do
                table.insert(v7, v6[i2]);
                local _ = i2;
            end;

            pcall(ContentProvider.PreloadAsync, ContentProvider, v7);
        end;

        u4.preloadAura();
    end);
end;

local u8 = setmetatable({}, {
    __mode = "k"
});
local u9 = {};

local function isReady(p10) -- Line: 59
    -- upvalues: u9 (copy), ContentProvider (copy)
    if p10 == "" then
        return false;
    end;

    if u9[p10] then
        return true;
    end;

    local success, result = pcall(ContentProvider.GetAssetFetchStatus, ContentProvider, p10);

    if not success or result ~= Enum.AssetFetchStatus.Success then
        return false;
    end;

    u9[p10] = true;

    return true;
end;

local function images(p11) -- Line: 70
    -- upvalues: Kit (copy)
    local Frames = Kit[p11].Frames;
    local v12 = {};

    for i = 1, #Frames:GetChildren() do
        local v13 = Frames:FindFirstChild((tostring(i)));
        v12[i] = v13 and v13.Image or "";
        local _ = i;
    end;

    return v12;
end;

local function indexAt(p14, p15, p16) -- Line: 80
    local v17 = math.floor((p14 - p15) / 1.8) + 1;

    if v17 >= 1 and v17 <= p16 then
        return v17;
    end;
end;

function u4.new(p18) -- Line: 85
    -- upvalues: images (copy), u4 (copy), u8 (copy), Players (copy), CFrame_Angles_ret (copy), CFrame_new_ret (copy), Kit (copy), TweenService (copy), u9 (copy), ContentProvider (copy), RunService (copy)
    local Root = p18.Root;
    local Performer = p18.Performer;
    local Char = p18.Char;
    local OnReturn = p18.OnReturn;
    local u19 = {};
    local u20 = true;
    local CFrame2 = Root.CFrame;
    local u21 = false;
    local u22 = false;
    local u23 = images("Impact");
    local u24 = images("Impact2");
    local u25 = images("Transition");
    local u26 = nil;
    local u27 = nil;
    local u28 = nil;
    local u29 = nil;
    local u30 = nil;
    local u31 = nil;
    local u32 = nil;
    local u33 = nil;
    local u34 = nil;
    local u35 = nil;
    local u36 = nil;
    local u37 = nil;
    local u38 = nil;
    local u39 = nil;
    local u40 = 1;
    local u41 = 1;
    local u42 = {};

    local function clearAtmosphere() -- Line: 96
        -- upvalues: u42 (copy)
        for _, child in ipairs(game:GetService("Lighting"):GetChildren()) do
            if child:IsA("Atmosphere") and child.Density > 0 then
                u42[child] = child.Density;
                child.Density = 0;
            end;
        end;
    end;

    local function restoreAtmosphere() -- Line: 105
        -- upvalues: u42 (copy)
        for i, v in pairs(u42) do
            if i.Density == 0 then
                i.Density = v;
            end;
        end;

        table.clear(u42);
    end;

    local function camera() -- Line: 112
        return workspace.CurrentCamera;
    end;

    if not Performer then
        u4.preloadAura();
    end;

    if Performer then
        u8[Char] = u19;
        u4.warm();
        u36 = Instance.new("ScreenGui");
        u36.Name = "DemonSoulPins";
        u36.ResetOnSpawn = false;
        u36.DisplayOrder = -1;

        for _, v in ipairs({ u23, u24, u25 }) do
            for _, v2 in ipairs(v) do
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Size = UDim2.fromOffset(2, 2);
                ImageLabel.ImageTransparency = 0.995;
                ImageLabel.Image = v2;
                ImageLabel.Parent = u36;
            end;
        end;

        u36.Parent = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
        u37 = Instance.new("ScreenGui");
        u37.Name = "DemonSoulDip";
        u37.IgnoreGuiInset = true;
        u37.ResetOnSpawn = false;
        u37.DisplayOrder = 999;
        u38 = Instance.new("Frame");
        u38.Size = UDim2.fromScale(1, 1);
        u38.BackgroundColor3 = Color3.new(0, 0, 0);
        u38.BackgroundTransparency = 1;
        u38.BorderSizePixel = 0;
        u38.Parent = u37;
        u37.Parent = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    local function updateDip(p43) -- Line: 151
        -- upvalues: u37 (ref), u38 (ref)
        if not u37 then
            return;
        end;

        if p43 >= 107 then
            u37:Destroy();
            u37 = nil;
            u38 = nil;

            return;
        end;

        local v44 = 0;

        if p43 >= 93 and p43 < 101 then
            v44 = (p43 - 93) / 8;
        elseif p43 >= 101 then
            v44 = 1 - (p43 - 101) / 6;
        end;

        local math_clamp_ret = math.clamp(v44, 0, 1);
        u38.BackgroundTransparency = 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    end;

    local function coverScale(p45) -- Line: 168
        -- upvalues: u39 (ref)
        local ViewportSize = p45.ViewportSize;

        if not (u39 and (ViewportSize.X > 0 and ViewportSize.Y > 0)) then
            return 1;
        end;

        local v46 = math.rad(p45.FieldOfView) / 2;
        local v47 = math.tan(v46) * 460;

        return math.max(1, v47 * ViewportSize.X / ViewportSize.Y / u39.X, v47 / u39.Y);
    end;

    local function placeBackdrop() -- Line: 176
        -- upvalues: u39 (ref), u27 (ref), u40 (ref), CFrame_Angles_ret (ref), u28 (ref), u41 (ref), CFrame_new_ret (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not workspace_CurrentCamera then
            return;
        end;

        local ViewportSize = workspace_CurrentCamera.ViewportSize;
        local v48;

        if u39 and (ViewportSize.X > 0 and ViewportSize.Y > 0) then
            local v49 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
            local v50 = math.tan(v49) * 460;
            v48 = math.max(1, v50 * ViewportSize.X / ViewportSize.Y / u39.X, v50 / u39.Y);
        else
            v48 = 1;
        end;

        if u27 then
            if math.abs(v48 - u40) > 0.001 then
                u40 = v48;
                u27.Size = Vector3.new(u39.X * v48, u39.Y * v48, u39.Z);
            end;

            u27.CFrame = workspace_CurrentCamera.CFrame * CFrame.new(0, 0, -230) * CFrame_Angles_ret;
        end;

        if u28 then
            if math.abs(v48 - u41) > 0.001 then
                u41 = v48;
                u28:ScaleTo(7 * v48);
            end;

            u28:PivotTo(workspace_CurrentCamera.CFrame * CFrame_new_ret * CFrame_Angles_ret);
        end;
    end;

    local function clearWorld() -- Line: 196
        -- upvalues: u35 (ref), u27 (ref), u29 (ref), u28 (ref)
        if u35 then
            u35:Disconnect();
            u35 = nil;
        end;

        if u27 then
            u27:Destroy();
            u27 = nil;
            u29 = nil;
        end;

        if u28 then
            u28:Destroy();
            u28 = nil;
        end;
    end;

    local function startWorld() -- Line: 202
        -- upvalues: u26 (ref), u27 (ref), Kit (ref), u39 (ref), u29 (ref), u28 (ref), placeBackdrop (copy), u35 (ref), clearAtmosphere (copy), u34 (ref), Char (copy), TweenService (ref), u33 (ref), Players (ref), u30 (ref), u31 (ref)
        u26 = Instance.new("Folder");
        u26.Name = "DemonSoulFX";
        u26.Parent = workspace:WaitForChild("Thrown");
        u27 = Kit.Backdrop:Clone();
        u27.Transparency = 1;
        local v51 = u27;
        v51.Size = v51.Size * 0.3;
        u39 = u27.Size;
        local SurfaceGui = Instance.new("SurfaceGui");
        SurfaceGui.LightInfluence = 0;
        SurfaceGui.Face = Enum.NormalId.Front;
        SurfaceGui.Parent = u27;
        u29 = Instance.new("ImageLabel");
        u29.Size = UDim2.fromScale(1, 1);
        u29.BackgroundTransparency = 1;
        u29.ScaleType = Enum.ScaleType.Stretch;
        u29.Visible = false;
        u29.Parent = SurfaceGui;
        u27.Parent = u26;
        u28 = Kit.BG2:Clone();
        u28:ScaleTo(7);
        u28.Parent = u26;
        placeBackdrop();
        u35 = workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(placeBackdrop);
        clearAtmosphere();
        u34 = Instance.new("Highlight");
        u34.FillTransparency = 0;
        u34.OutlineTransparency = 1;
        u34.DepthMode = Enum.HighlightDepthMode.Occluded;
        u34.FillColor = Color3.new(0.623529, 0.0352941, 0.0352941);
        u34.Parent = Char;
        TweenService:Create(u34, TweenInfo.new(3, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        u33 = Instance.new("BlurEffect");
        u33.Name = "DemonSoulBlur";
        u33.Size = 10;
        u33.Parent = workspace.CurrentCamera;
        TweenService:Create(u33, TweenInfo.new(3, Enum.EasingStyle.Sine), {
            Size = 0
        }):Play();
        local v52 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
        u30 = Instance.new("ScreenGui");
        u30.Name = "DemonSoulTransition";
        u30.IgnoreGuiInset = true;
        u30.ResetOnSpawn = false;
        u30.DisplayOrder = 1000;
        u31 = Instance.new("ImageLabel");
        u31.Size = UDim2.fromScale(1, 1);
        u31.BackgroundTransparency = 1;
        u31.ScaleType = Enum.ScaleType.Crop;
        u31.Visible = false;
        u31.Parent = u30;
        u30.Parent = v52;
    end;

    local function setImage(p53, p54, p55) -- Line: 257
        -- upvalues: u9 (ref), ContentProvider (ref)
        if not p53 then
            return;
        end;

        if p55 then
            local v56 = p54[p55];

            if p53.Image ~= v56 then
                local v57;

                if v56 == "" then
                    v57 = false;
                elseif u9[v56] then
                    v57 = true;
                else
                    local success, result = pcall(ContentProvider.GetAssetFetchStatus, ContentProvider, v56);

                    if success and result == Enum.AssetFetchStatus.Success then
                        u9[v56] = true;
                        v57 = true;
                    else
                        v57 = false;
                    end;
                end;

                if v57 then
                    p53.Image = v56;
                end;
            end;

            local v58 = table.find(p54, p53.Image) ~= nil;

            if p53.Visible ~= v58 then
                p53.Visible = v58;
            end;
        elseif p53.Visible then
            p53.Visible = false;
        end;
    end;

    local function pinRoot(p59) -- Line: 269
        -- upvalues: Root (copy)
        Root.CFrame = p59;
        Root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
        Root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    end;

    local function goBack() -- Line: 274
        -- upvalues: u21 (ref), u22 (ref), CFrame2 (ref), Root (copy)
        if u21 and not u22 then
            u22 = true;
            u21 = false;
            Root.CFrame = CFrame2;
            Root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            Root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        end;
    end;

    local function showTransition(p60, p61) -- Line: 282
        -- upvalues: setImage (copy), u25 (copy)
        setImage(p60, u25, p61);
        local v62 = p61 <= 3;
        p60.BackgroundColor3 = Color3.new(0, 0, 0);
        p60.BackgroundTransparency = v62 and 0 or 1;

        if v62 then
            p60.Visible = true;
        end;
    end;

    local function playTransition() -- Line: 290
        -- upvalues: u30 (ref), u31 (ref), u36 (ref), u25 (copy), u9 (ref), ContentProvider (ref), RunService (ref), setImage (copy)
        local u63 = u30;
        local u64 = u31;
        local u65 = u36;
        u30 = nil;
        u31 = nil;
        u36 = nil;

        if not (u63 and u64) then
            if u65 then
                u65:Destroy();
            end;

            return;
        end;

        local v66 = u25;

        if u64 then
            local v67 = v66[1];

            if u64.Image ~= v67 then
                local v68;

                if v67 == "" then
                    v68 = false;
                elseif u9[v67] then
                    v68 = true;
                else
                    local success, result = pcall(ContentProvider.GetAssetFetchStatus, ContentProvider, v67);

                    if success and result == Enum.AssetFetchStatus.Success then
                        u9[v67] = true;
                        v68 = true;
                    else
                        v68 = false;
                    end;
                end;

                if v68 then
                    u64.Image = v67;
                end;
            end;

            local v69 = table.find(v66, u64.Image) ~= nil;

            if u64.Visible ~= v69 then
                u64.Visible = v69;
            end;
        end;

        u64.BackgroundColor3 = Color3.new(0, 0, 0);
        u64.BackgroundTransparency = 0;
        u64.Visible = true;
        local os_clock_ret = os.clock();
        local u70 = nil;
        u70 = RunService.RenderStepped:Connect(function() -- Line: 300
            -- upvalues: os_clock_ret (copy), u25 (ref), u63 (copy), u70 (ref), u65 (copy), u64 (copy), setImage (ref)
            local v71 = (os.clock() - os_clock_ret) / 0.03;
            local v72 = math.floor(v71) + 1;

            if #u25 < v72 or not u63.Parent then
                u70:Disconnect();
                u63:Destroy();

                if u65 then
                    u65:Destroy();
                end;

                return;
            end;

            local v73 = u64;
            setImage(v73, u25, v72);
            local v74 = v72 <= 3;
            v73.BackgroundColor3 = Color3.new(0, 0, 0);
            v73.BackgroundTransparency = v74 and 0 or 1;

            if v74 then
                v73.Visible = true;
            end;
        end);
    end;

    local function handBack() -- Line: 312
        -- upvalues: u21 (ref), u22 (ref), CFrame2 (ref), Root (copy), u8 (ref), Char (copy), u19 (copy), u35 (ref), u27 (ref), u29 (ref), u28 (ref), u42 (copy), u32 (ref), u33 (ref), playTransition (copy), OnReturn (copy)
        if u21 and not u22 then
            u22 = true;
            u21 = false;
            Root.CFrame = CFrame2;
            Root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            Root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        end;

        if u8[Char] == u19 then
            u8[Char] = nil;
        end;

        if u35 then
            u35:Disconnect();
            u35 = nil;
        end;

        if u27 then
            u27:Destroy();
            u27 = nil;
            u29 = nil;
        end;

        if u28 then
            u28:Destroy();
            u28 = nil;
        end;

        for i, v in pairs(u42) do
            if i.Density == 0 then
                i.Density = v;
            end;
        end;

        table.clear(u42);

        if u32 then
            u32:Destroy();
            u32 = nil;
        end;

        if u33 then
            u33:Destroy();
            u33 = nil;
        end;

        playTransition();

        if OnReturn then
            task.spawn(OnReturn);
        end;
    end;

    function u19.update(p75) -- Line: 323
        -- upvalues: u20 (ref), Performer (copy), updateDip (copy), u26 (ref), CFrame2 (ref), Root (copy), u21 (ref), startWorld (copy), u22 (ref), handBack (copy), u23 (copy), u24 (copy), setImage (copy), u29 (ref), u32 (ref)
        if not (u20 and Performer) then
            return;
        end;

        updateDip(p75);

        if p75 >= 101 and not u26 then
            CFrame2 = Root.CFrame;
            u21 = true;
            startWorld();
        end;

        if u22 or not u26 then
            return;
        end;

        if p75 >= 316.4 then
            handBack();

            return;
        end;

        Root.CFrame = CFrame.new(CFrame2.Position + Vector3.new(0, 3000, 0)) * CFrame2.Rotation;
        Root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
        Root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        local v76 = math.floor((p75 - 119) / 1.8) + 1;

        if v76 < 1 or v76 > #u23 then
            v76 = nil;
        end;

        local v77 = math.floor((p75 - 273.2) / 1.8) + 1;

        if v77 < 1 or v77 > #u24 then
            v77 = nil;
        end;

        setImage(u29, u23, v76);

        if v77 then
            setImage(u29, u24, v77);
        end;

        if p75 >= 243.2 and p75 < 279.2 then
            if not u32 then
                u32 = Instance.new("ColorCorrectionEffect");
                u32.Name = "DemonSoulBlack";
                u32.Brightness = -100;
                u32.Parent = workspace.CurrentCamera;
            end;
        elseif u32 then
            u32:Destroy();
            u32 = nil;
        end;
    end;

    function u19.stop() -- Line: 354
        -- upvalues: u20 (ref), u21 (ref), u22 (ref), CFrame2 (ref), Root (copy), u8 (ref), Char (copy), u19 (copy), u35 (ref), u27 (ref), u29 (ref), u28 (ref), u42 (copy), u32 (ref), u33 (ref), u34 (ref), u30 (ref), u26 (ref), u36 (ref), u37 (ref), u38 (ref)
        if not u20 then
            return;
        end;

        u20 = false;

        if u21 and not u22 then
            u22 = true;
            u21 = false;
            Root.CFrame = CFrame2;
            Root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            Root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        end;

        if u8[Char] == u19 then
            u8[Char] = nil;
        end;

        if u35 then
            u35:Disconnect();
            u35 = nil;
        end;

        if u27 then
            u27:Destroy();
            u27 = nil;
            u29 = nil;
        end;

        if u28 then
            u28:Destroy();
            u28 = nil;
        end;

        for i, v in pairs(u42) do
            if i.Density == 0 then
                i.Density = v;
            end;
        end;

        table.clear(u42);

        if u32 then
            u32:Destroy();
            u32 = nil;
        end;

        if u33 then
            u33:Destroy();
            u33 = nil;
        end;

        if u34 then
            u34:Destroy();
            u34 = nil;
        end;

        if u30 then
            u30:Destroy();
            u30 = nil;
        end;

        if u26 then
            u26:Destroy();
            u26 = nil;
        end;

        if u36 then
            u36:Destroy();
            u36 = nil;
        end;

        if u37 then
            u37:Destroy();
            u37 = nil;
            u38 = nil;
        end;
    end;

    return u19;
end;

local u78 = {
    ["5"] = 0.5,
    ["2"] = 1
};
local u79 = {
    ["5"] = 0.7
};
local u80 = {
    LastM1Fire = true,
    LastSkill = true,
    LastDamage = true,
    LastDamageDone = true,
    BlockTime = true
};
local u81 = {
    animate1 = { 118152205250470, 75346188064003, 89523545744216, 118282632111366, 138578181334237, 109360901582815, 124831388950154, 138258389941683, 107822898772418, 88429347272340, 103096895740699, 84320950321197, 92739075115535, 112926137800937, 133700215094849, 122869542626886, 74177425015118, 107145049264318, 110124540784638, 140151387632160, 110545180815241, 84066491240342, 140635225132180, 106779142455231 },
    oouterf2 = { 115126996860130, 108367698207738, 133672156880646, 89786243149730, 104816862878428, 77478773890701, 90123926270539, 122696770645633, 102615617655786, 135842051713514, 126151734476520, 128517251017591, 109819340131419, 122298102726678, 107151091575999, 95872137103096, 93578584388622, 92810011703120, 83147970460332, 71416319551819, 107512781594096, 70616629631732, 100641229053033, 70682903073870, 91176448255693, 132302815339152, 101205904747263, 90806675243983, 111862517198264 }
};
local u82 = nil;
local u83 = {};
local u84 = nil;

local function framesFor(p85) -- Line: 419
    -- upvalues: u82 (ref), u81 (copy), ContentProvider (copy)
    if not u82 then
        u82 = {};
        local v86 = {};

        for i, v in pairs(u81) do
            local v87 = {};

            for i2, v2 in ipairs(v) do
                v87[i2] = "rbxassetid://" .. v2;
                table.insert(v86, v87[i2]);
            end;

            u82[i] = v87;
        end;

        task.spawn(pcall, ContentProvider.PreloadAsync, ContentProvider, v86);
    end;

    return u82[string.lower(p85)];
end;

function u4.preloadAura() -- Line: 436
    -- upvalues: RunService (copy), framesFor (copy)
    if RunService:IsClient() then
        framesFor("animate1");
    end;
end;

local NumberSequence_new_ret = NumberSequence.new(1);

local function loaded(p88) -- Line: 446
    -- upvalues: ContentProvider (copy)
    local success, result = pcall(ContentProvider.GetAssetFetchStatus, ContentProvider, p88);

    if success then
        success = result == Enum.AssetFetchStatus.Success;
    end;

    return success;
end;

local function buildLayers(p89, p90) -- Line: 451
    -- upvalues: NumberSequence_new_ret (copy)
    local v91 = {
        index = 0,
        beam = p89,
        frames = p90,
        layers = {},
        on = p89.Enabled,
        look = p89:GetAttribute("Look") or p89.Transparency,
        builtAt = os.clock()
    };

    for i, v in ipairs(p90) do
        local v92 = p89:Clone();
        v92.Name = p89.Name .. "Frame" .. i;
        v92.Texture = v;
        v92.Transparency = NumberSequence_new_ret;
        v92.Parent = p89.Parent;
        v91.layers[i] = v92;
    end;

    p89.Transparency = NumberSequence_new_ret;

    return v91;
end;

local function dropLayers(p93) -- Line: 468
    local v94;

    if p93.holder.Parent == p93.char then
        v94 = p93.holder:GetAttribute("EmoteAura") ~= nil;
    else
        v94 = false;
    end;

    for _, v in ipairs(p93.flipbooks) do
        local v95 = v;

        for _, v2 in ipairs(v.layers) do
            v2:Destroy();
        end;

        table.clear(v95.layers);

        if v94 and v95.beam.Parent then
            if v95.index > 0 then
                v95.beam.Texture = v95.frames[v95.index];
            end;

            v95.beam.Transparency = v95.look;
        end;
    end;
end;

local function smoothstep(p96) -- Line: 484
    local math_clamp_ret = math.clamp(p96, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function facingBasis(p97, p98) -- Line: 489
    local v99 = p97 - p98.CFrame.Position;
    local Vector3_new_ret = Vector3.new(v99.X, 0, v99.Z);

    if Vector3_new_ret.Magnitude < 0.001 then
        Vector3_new_ret = p98.CFrame.LookVector * Vector3.new(1, 0, 1);
    end;

    return CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit);
end;

local function loadTrack(p100, p101) -- Line: 501
    local Animation = Instance.new("Animation");
    Animation.AnimationId = p101;
    local success, result = pcall(p100.LoadAnimation, p100, Animation);

    if success then
        result.Looped = true;

        return result;
    end;
end;

local function stopCosmetic(p102) -- Line: 511
    -- upvalues: u83 (copy), dropLayers (copy), u84 (ref)
    if u83[p102.holder] ~= p102 then
        return;
    end;

    u83[p102.holder] = nil;
    dropLayers(p102);

    if p102.combatWatch then
        p102.combatWatch:Disconnect();
    end;

    if p102.idleTrack and p102.idleTrack.IsPlaying then
        p102.idleTrack:Stop(0.2);
    end;

    if not next(u83) and u84 then
        u84:Disconnect();
        u84 = nil;
    end;
end;

local function cosmeticAlive(p103) -- Line: 529
    local holder = p103.holder;
    local char = p103.char;
    local v104;

    if holder.Parent == char and holder:GetAttribute("EmoteAura") ~= nil then
        v104 = char:IsDescendantOf(workspace) and p103.hum.Health > 0;
    else
        v104 = false;
    end;

    return v104;
end;

local function updateAura(p105, p106, p107) -- Line: 534
    for _, v in ipairs(p105.points) do
        local Parent = v.att.Parent;

        if Parent and Parent:IsA("Attachment") then
            local WorldPosition = Parent.WorldPosition;
            local v108 = WorldPosition - p107.CFrame.Position;
            local Vector3_new_ret = Vector3.new(v108.X, 0, v108.Z);

            if Vector3_new_ret.Magnitude < 0.001 then
                Vector3_new_ret = p107.CFrame.LookVector * Vector3.new(1, 0, 1);
            end;

            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), (Vector3_new_ret.Magnitude < 0.001 and Vector3.new(0, 0, -1) or Vector3_new_ret).Unit);
            local v109 = WorldPosition + CFrame_lookAt_ret.RightVector * (v.base.X + v.x) + Vector3.new(0, 1, 0) * v.base.Y - CFrame_lookAt_ret.LookVector * v.base.Z;
            local v110, v111;

            if v.spring then
                v110 = v.pos or v109;
                local v112 = 90 / (v.drag * v.drag);
                local v113 = 7 / v.drag;
                local math_ceil_ret = math.ceil(p106 * 120);
                local math_max_ret = math.max(1, math_ceil_ret);
                local v114 = p106 / math_max_ret;
                v111 = v;

                for i = 1, math_max_ret do
                    v111.vel = v111.vel + ((v109 - v110) * v112 - v111.vel * v113) * v114;
                    v110 = v110 + v111.vel * v114;
                    local _ = i;
                end;

                local v115 = 3.5 * v111.drag;
                local v116 = v110 - v109;

                if v115 < v116.Magnitude then
                    v110 = v109 + v116.Unit * v115;
                end;

                v111.pos = v110;
            else
                v110 = v109;
                v111 = v;
            end;

            v111.att.WorldPosition = v110;
        end;
    end;
end;

local function updateFlipbooks(p117, p118) -- Line: 565
    -- upvalues: ContentProvider (copy), NumberSequence_new_ret (copy)
    p117.flipClock = p117.flipClock + p118;
    local math_floor_ret = math.floor(p117.flipClock * 35);
    local os_clock_ret = os.clock();

    for _, v in ipairs(p117.flipbooks) do
        local v119 = math_floor_ret % #v.frames + 1;
        local Enabled = v.beam.Enabled;
        local v120;

        if Enabled == v.on then
            v120 = v;
        else
            v.on = Enabled;
            v120 = v;

            for _, v2 in ipairs(v.layers) do
                v2.Enabled = Enabled;
            end;
        end;

        if not v120.started then
            local v121 = true;

            for _, v2 in ipairs(v120.frames) do
                local success, result = pcall(ContentProvider.GetAssetFetchStatus, ContentProvider, v2);

                if success then
                    success = result == Enum.AssetFetchStatus.Success;
                end;

                if not success then
                    v121 = false;
                    break;
                end;
            end;

            if v121 then
                if not v120.settled then
                    v120.settled = os_clock_ret;
                end;
            else
                v120.settled = nil;
            end;

            v120.started = v120.settled ~= nil and (os_clock_ret - v120.settled >= 0.15 and os_clock_ret - v120.builtAt >= 0.15) and true or os_clock_ret - v120.builtAt >= 5;
        end;

        if v120.started and (v119 ~= v120.index and v120.layers[v119]) then
            local success, result = pcall(ContentProvider.GetAssetFetchStatus, ContentProvider, v120.frames[v119]);

            if success then
                success = result == Enum.AssetFetchStatus.Success;
            end;

            if success then
                local v122 = v120.layers[v120.index];

                if v122 then
                    v122.Transparency = NumberSequence_new_ret;
                end;

                v120.layers[v119].Transparency = v120.look;
                v120.index = v119;
            end;
        end;
    end;
end;

local function weaponInHand(p123) -- Line: 605
    if p123:FindFirstChild("HideWeapon") then
        return false;
    end;

    if not p123:FindFirstChild("GrabWeapon") and p123:GetAttribute("WeaponHolding") ~= "Bat" then
        return false;
    end;

    local v124 = p123:FindFirstChild("Right Arm");
    local v125;

    if v124 then
        v125 = v124:FindFirstChild("WeaponHold");
    else
        v125 = v124;
    end;

    local v126;

    if v125 == nil then
        v126 = false;
    else
        v126 = v125:IsA("JointInstance");

        if v126 then
            if v125.Part0 == v124 then
                v126 = v125.Part1 ~= nil;
            else
                v126 = false;
            end;
        end;
    end;

    return v126;
end;

local function emoting(p127) -- Line: 619
    local v128 = p127.hum:FindFirstChildOfClass("Animator");

    if v128 then
        for _, v in ipairs(v128:GetPlayingAnimationTracks()) do
            if v.IsPlaying and (v.Animation and string.find(v.Animation.AnimationId, "70763061281627", 1, true)) then
                return v.Length <= 0 and true or v.TimePosition < v.Length - 0.25;
            end;
        end;
    end;

    return p127.char:FindFirstChild("DoingEmote") ~= nil;
end;

local function updateSwords(p129, p130, p131) -- Line: 631
    if p131 then
        p129.blend = math.min(1, p129.blend + p130 * 9);
    else
        p129.blend = math.max(0, p129.blend - p130 * 4);
    end;

    if #p129.swords == 0 then
        return;
    end;

    p129.clock = p129.clock + p130;
    local math_clamp_ret = math.clamp(p129.blend, 0, 1);
    local v132 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    local CFrame2 = p129.root.CFrame;
    local v133 = CFrame2:ToObjectSpace(p129.lastRoot);
    p129.lastRoot = CFrame2;
    local v134 = v133.Position.Magnitude > 20;

    for _, v in ipairs(p129.swords) do
        local back = v.back;
        local Position = back.Position;
        local v135 = math.sin(p129.clock * 2.2 + v.phase) * 0.15;
        local v136 = Position + Vector3.new(0, v135, 0);
        local v137;

        if v134 then
            v.pos = v136;
            v.vel = Vector3.new(0, 0, 0);
            v.rot = back.Rotation;
            v137 = v;
        else
            v.pos = (v133 * CFrame.new(v.pos)).Position;
            v.rot = v133.Rotation * v.rot;
            local math_ceil_ret = math.ceil(p130 * 120);
            local math_max_ret = math.max(1, math_ceil_ret);
            local v138 = p130 / math_max_ret;
            v137 = v;

            for i = 1, math_max_ret do
                v137.vel = v137.vel + ((v136 - v137.pos) * 900 - v137.vel * 35) * v138;
                v137.pos = v137.pos + v137.vel * v138;
                local _ = i;
            end;

            local v139 = v137.pos - v136;

            if v139.Magnitude > 1.5 then
                v137.pos = v136 + v139.Unit * 1.5;
            end;

            v137.rot = v137.rot:Lerp(back.Rotation, (math.clamp(p130 * 18, 0, 1)));
        end;

        if v132 <= 0 then
            if not v137.grip.Enabled then
                v137.grip.Enabled = true;
            end;

            if v137.float.Enabled then
                v137.float.Enabled = false;
            end;
        else
            local Part0 = v137.grip.Part0;

            if Part0 then
                local v140 = CFrame2:ToObjectSpace(Part0.CFrame * v137.grip.C0 * v137.grip.C1:Inverse());
                v137.float.C0 = v140:Lerp(CFrame.new(v137.pos) * v137.rot, v132);
            end;

            if not v137.float.Enabled then
                v137.float.Enabled = true;
            end;

            if v137.grip.Enabled then
                v137.grip.Enabled = false;
            end;
        end;
    end;
end;

local function stepCosmetics(p141) -- Line: 683
    -- upvalues: u83 (copy), stopCosmetic (copy), weaponInHand (copy), emoting (copy), updateFlipbooks (copy), updateAura (copy), updateSwords (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    for _, v in pairs(u83) do
        local holder = v.holder;
        local char = v.char;
        local v142;

        if holder.Parent == char and holder:GetAttribute("EmoteAura") ~= nil then
            v142 = char:IsDescendantOf(workspace) and v.hum.Health > 0;
        else
            v142 = false;
        end;

        if v142 then
            local os_clock_ret = os.clock();
            local AssemblyLinearVelocity = v.root.AssemblyLinearVelocity;
            local v143;

            if Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude > 2 then
                v143 = true;
            else
                v143 = v.mine and v.hum.MoveDirection.Magnitude > 0.1;
            end;

            local v144 = v143 or (os_clock_ret - v.combatAt < 5 and true or weaponInHand(v.char));

            if v.fresh and (v144 or not emoting(v)) then
                v.fresh = false;

                if not v144 then
                    v.idleSince = (-1 / 0);
                end;
            end;

            if v144 then
                v.idleSince = os_clock_ret;
            end;

            local v145 = not v.fresh and os_clock_ret - v.idleSince >= 3;
            updateFlipbooks(v, p141);
            updateAura(v, p141, workspace_CurrentCamera);
            updateSwords(v, p141, not v145);
            local idleTrack = v.idleTrack;

            if idleTrack then
                if v145 or not idleTrack.IsPlaying then
                    if v145 and not idleTrack.IsPlaying then
                        idleTrack:Play(0.25);
                    end;
                else
                    idleTrack:Stop(0.2);
                end;
            end;
        else
            stopCosmetic(v);
        end;
    end;
end;

local u146 = setmetatable({}, {
    __mode = "k"
});

local function startCosmetic(p147) -- Line: 724
    -- upvalues: u83 (copy), u146 (copy), u8 (copy), Players (copy), u78 (copy), u79 (copy), framesFor (copy), u80 (copy), buildLayers (copy), stopCosmetic (copy), u84 (ref), RunService (copy), stepCosmetics (copy)
    if u83[p147] or (u146[p147] or not p147:IsDescendantOf(workspace)) then
        return;
    end;

    u146[p147] = true;
    local v148 = p147:GetAttribute("Parts") or 0;
    local v149 = os.clock() + 10;

    while #p147:GetDescendants() < v148 and (os.clock() < v149 and p147:IsDescendantOf(workspace)) do
        task.wait();
    end;

    local Parent = p147.Parent;

    if Parent and u8[Parent] then
        local v150 = {};

        for _, descendant in ipairs(p147:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                v150[descendant] = descendant.Transparency;
                descendant.Transparency = 1;
            elseif (descendant:IsA("ParticleEmitter") or descendant:IsA("Beam")) and descendant.Enabled then
                v150[descendant] = true;
                descendant.Enabled = false;
            end;
        end;

        local v151 = os.clock() + 15;

        while u8[Parent] and (os.clock() < v151 and p147:IsDescendantOf(workspace)) do
            task.wait();
        end;

        if p147:GetAttribute("EmoteAura") then
            for i, v in pairs(v150) do
                if v == true then
                    i.Enabled = true;
                else
                    i.Transparency = v;
                end;
            end;
        end;
    end;

    u146[p147] = nil;

    if u83[p147] or not p147:IsDescendantOf(workspace) then
        return;
    end;

    local Parent2 = p147.Parent;
    local v152;

    if Parent2 then
        v152 = Parent2:FindFirstChildOfClass("Humanoid");
    else
        v152 = Parent2;
    end;

    local v153;

    if Parent2 then
        v153 = Parent2:FindFirstChild("HumanoidRootPart");
    else
        v153 = Parent2;
    end;

    if not (v152 and v153) then
        return;
    end;

    local u154 = {
        blend = 1,
        clock = 0,
        flipClock = 0,
        combatAt = (-1 / 0),
        fresh = true,
        holder = p147,
        char = Parent2,
        hum = v152,
        root = v153,
        mine = Players.LocalPlayer.Character == Parent2,
        points = {},
        flipbooks = {},
        swords = {},
        lastRoot = v153.CFrame,
        idleSince = os.clock()
    };
    local holder = u154.holder;
    local char = u154.char;
    local v155;

    if holder.Parent == char and holder:GetAttribute("EmoteAura") ~= nil then
        v155 = char:IsDescendantOf(workspace) and u154.hum.Health > 0;
    else
        v155 = false;
    end;

    if not v155 then
        return;
    end;

    local Wide = p147:FindFirstChild("Wide", true);

    if Wide then
        for _, descendant in ipairs(Wide:GetDescendants()) do
            if descendant:IsA("Attachment") and descendant.Parent:IsA("Attachment") then
                local v156 = u78[descendant.Name];
                table.insert(u154.points, {
                    vel = Vector3.new(0, 0, 0),
                    att = descendant,
                    base = descendant.Position,
                    spring = v156 ~= nil,
                    drag = v156 or 1,
                    x = u79[descendant.Name] or 0
                });
            end;
        end;
    end;

    for _, descendant in ipairs(p147:GetDescendants()) do
        if descendant:IsA("Beam") then
            local v157 = framesFor(descendant.Name);

            if v157 then
                table.insert(u154.flipbooks, {
                    beam = descendant,
                    frames = v157
                });
            elseif descendant:GetAttribute("Look") then
                descendant.Transparency = descendant:GetAttribute("Look");
            end;
        elseif descendant:IsA("Motor6D") and (descendant.Name == "Grip" and descendant.Part1) then
            local Float = descendant.Part1:FindFirstChild("Float");

            if Float and Float:IsA("Motor6D") then
                local v158 = Float:GetAttribute("Back") or Float.C0;
                table.insert(u154.swords, {
                    vel = Vector3.new(0, 0, 0),
                    grip = descendant,
                    float = Float,
                    back = v158,
                    pos = v158.Position,
                    rot = v158.Rotation,
                    phase = (#u154.swords + 1) * 1.7
                });
            end;
        end;
    end;

    local v159 = p147:FindFirstChild("asta wings");

    if v159 then
        v159 = v159:FindFirstChildWhichIsA("Animator", true);
    end;

    if v159 then
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://79090614563838";
        local success, result = pcall(v159.LoadAnimation, v159, Animation);

        if success then
            result.Looped = true;
        else
            result = nil;
        end;

        u154.wingTrack = result;

        if u154.wingTrack then
            u154.wingTrack:Play();
        end;
    end;

    if u154.mine then
        local v160 = v152:FindFirstChildOfClass("Animator");

        if v160 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://135256428686588";
            local v161;
            v161, v160 = pcall(v160.LoadAnimation, v160, Animation);

            if v161 then
                v160.Looped = true;
            else
                v160 = nil;
            end;
        end;

        u154.idleTrack = v160;

        if u154.idleTrack then
            u154.idleTrack.Priority = Enum.AnimationPriority.Idle;
        end;
    end;

    u154.combatWatch = Parent2.AttributeChanged:Connect(function(p162) -- Line: 827
        -- upvalues: u80 (ref), u154 (copy)
        if u80[p162] then
            u154.combatAt = os.clock();
        end;
    end);

    for i, v in ipairs(u154.flipbooks) do
        u154.flipbooks[i] = buildLayers(v.beam, v.frames);
    end;

    u83[p147] = u154;
    p147.Destroying:Once(function() -- Line: 836
        -- upvalues: stopCosmetic (ref), u154 (copy)
        stopCosmetic(u154);
    end);

    if not u84 then
        u84 = RunService.PreRender:Connect(stepCosmetics);
    end;
end;

local u163 = false;

function u4.watchCosmetics() -- Line: 845
    -- upvalues: u163 (ref), RunService (copy), CollectionService (copy), startCosmetic (copy)
    if u163 or not RunService:IsClient() then
        return;
    end;

    u163 = true;
    CollectionService:GetInstanceAddedSignal("DemonSoulCosmetic"):Connect(function(p164) -- Line: 850
        -- upvalues: startCosmetic (ref)
        task.defer(startCosmetic, p164);
    end);

    for _, v in ipairs(CollectionService:GetTagged("DemonSoulCosmetic")) do
        task.defer(startCosmetic, v);
    end;
end;

return u4;