-- ModuleScript: CosmicAura
-- Path: ReplicatedStorage/Resources/CosmicMods/CosmicAura

-- Decompiled with Potassium's decompiler.

local u1 = {};
local workspace_CurrentCamera = workspace.CurrentCamera;
local script_AuraAssets = script.AuraAssets;
game:GetService("CollectionService");
local AssetService = game:GetService("AssetService");

local function _() -- Line: 10
end;

local function _() -- Line: 13
end;

local u2 = {};

local function meshPartFromAssetId(u3: number) -- Line: 18
    -- upvalues: u2 (copy), AssetService (copy)
    if u2[u3] then
        return u2[u3]:Clone();
    end;

    local success, result = pcall(function() -- Line: 22
        -- upvalues: AssetService (ref), u3 (copy)
        return AssetService:CreateMeshPartAsync(Content.fromAssetId(u3), {
            RenderFidelity = Enum.RenderFidelity.Precise,
            CollisionFidelity = Enum.CollisionFidelity.Box,
            FluidFidelity = Enum.FluidFidelity.UseCollisionGeometry
        });
    end);

    if not (success and result) then
        return nil;
    end;

    u2[u3] = result;

    return result:Clone();
end;

Random.new();
game:GetService("RunService");
local library = require(game.ReplicatedStorage.library);
local PlayTween = library.PlayTween;
local _ = library.RaiseZIndex;
local u4 = {};

local function cleanupTask(u5) -- Line: 55
    if not u5 then
        return;
    end;

    if typeof(u5) == "RBXScriptConnection" then
        pcall(function() -- Line: 61
            -- upvalues: u5 (copy)
            u5:Disconnect();
        end);

        return;
    end;

    if type(u5) == "thread" then
        pcall(function() -- Line: 65
            -- upvalues: u5 (copy)
            task.cancel(u5);
        end);

        return;
    end;

    if typeof(u5) == "Instance" then
        pcall(function() -- Line: 69
            -- upvalues: u5 (copy)
            u5:Destroy();
        end);

        return;
    end;

    if type(u5) == "function" then
        pcall(u5);

        return;
    end;

    if type(u5) == "table" then
        if type(u5.Disconnect) == "function" then
            pcall(function() -- Line: 76
                -- upvalues: u5 (copy)
                u5:Disconnect();
            end);

            return;
        end;

        if type(u5.Destroy) == "function" then
            pcall(function() -- Line: 80
                -- upvalues: u5 (copy)
                u5:Destroy();
            end);
        end;
    end;
end;

local function cleanupState(p6) -- Line: 87
    -- upvalues: u4 (copy), cleanupTask (copy)
    if not p6 or p6.cleaned then
        return;
    end;

    p6.cleaned = true;
    p6.alive = false;

    if p6.character and u4[p6.character] == p6 then
        u4[p6.character] = nil;
    end;

    local clean = p6.clean;
    p6.clean = {};

    for _, v in pairs(clean) do
        cleanupTask(v);
    end;

    local weldCacheCleanup = p6.weldCacheCleanup;
    p6.weldCacheCleanup = nil;

    if not p6.weldUpdate then
        cleanupTask(weldCacheCleanup);

        return;
    end;

    local weldUpdate = p6.weldUpdate;
    p6.weldUpdate = nil;
    task.delay(1.1, function() -- Line: 115
        -- upvalues: weldUpdate (copy), cleanupTask (ref), weldCacheCleanup (copy)
        if weldUpdate then
            weldUpdate:Disconnect();
        end;

        cleanupTask(weldCacheCleanup);
    end);
end;

local function rememberCharacterState(p7, p8) -- Line: 124
    p7.basePartState = p7.basePartState or {};
    p7.decalState = p7.decalState or {};

    for i in pairs(p7.basePartState) do
        if i and i.Name == "HumanoidRootPart" then
            p7.basePartState[i] = nil;
        end;
    end;

    for _, descendant in ipairs(p8:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and p7.basePartState[descendant] == nil) then
            local u9 = nil;
            pcall(function() -- Line: 137
                -- upvalues: u9 (ref), descendant (copy)
                u9 = descendant.CollisionGroup;
            end);
            p7.basePartState[descendant] = {
                Transparency = descendant.Transparency,
                CanCollide = descendant.CanCollide,
                CanTouch = descendant.CanTouch,
                CanQuery = descendant.CanQuery,
                Massless = descendant.Massless,
                CollisionGroup = u9
            };
        elseif descendant:IsA("Decal") and p7.decalState[descendant] == nil then
            p7.decalState[descendant] = {
                Transparency = descendant.Transparency
            };
        end;
    end;
end;

local function restoreCharacterState(p10, p11) -- Line: 157
    if p10 and p10.basePartState then
        for i, v in pairs(p10.basePartState) do
            if i and i.Parent then
                i.Transparency = v.Transparency;
                i.CanCollide = v.CanCollide;
                i.CanTouch = v.CanTouch;
                i.CanQuery = v.CanQuery;
                i.Massless = v.Massless;

                if v.CollisionGroup then
                    pcall(function() -- Line: 168
                        -- upvalues: i (copy), v (copy)
                        i.CollisionGroup = v.CollisionGroup;
                    end);
                end;
            end;
        end;
    end;

    local v12;

    if p11 then
        v12 = p11:FindFirstChild("HumanoidRootPart");
    else
        v12 = p11;
    end;

    if v12 and v12:IsA("BasePart") then
        v12.Transparency = 1;
    end;

    if p10 and p10.decalState then
        for i, v in pairs(p10.decalState) do
            if i and i.Parent then
                i.Transparency = v.Transparency;
            end;
        end;

        return;
    end;

    local v13 = { "Left Arm", "Right Arm", "Left Leg", "Right Leg", "Torso" };

    for _, descendant in pairs(p11:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and not (string.match(string.lower(descendant.Name), "hitbox") or (tostring(descendant) == "FakeHead" or not table.find(v13, (tostring(descendant)))))) then
            descendant.Transparency = 0;
        end;
    end;

    local Head = p11:FindFirstChild("Head");

    if Head then
        for _, child in pairs(Head:GetChildren()) do
            if child:IsA("Decal") then
                child.Transparency = 0;
            end;
        end;
    end;
end;

local function applyNoPhysics(u14) -- Line: 215
    if u14 and u14:IsA("BasePart") then
        u14.CanCollide = false;
        u14.CanTouch = false;
        u14.CanQuery = false;
        u14.Massless = true;
        pcall(function() -- Line: 222
            -- upvalues: u14 (copy)
            u14.CollisionGroup = "nocol";
        end);
        pcall(function() -- Line: 225
            -- upvalues: u14 (copy)
            u14.RootPriority = -127;
        end);
    end;
end;

local function makeWeldSafe(p15) -- Line: 231
    -- upvalues: applyNoPhysics (copy)
    if p15 and p15:IsA("BasePart") then
        p15.Anchored = false;
        applyNoPhysics(p15);
    end;
end;

local function removeHighlightJoint(p16) -- Line: 238
    if not p16 or p16.Name == "HL_Weld" then
        return;
    end;

    if p16:IsA("JointInstance") or (p16:IsA("Constraint") or p16:IsA("WeldConstraint")) then
        p16:Destroy();
    end;
end;

local function makeHighlightWeldSafe(p17) -- Line: 248
    -- upvalues: applyNoPhysics (copy)
    if not p17 then
        return;
    end;

    if p17:IsA("BasePart") and (p17 and p17:IsA("BasePart")) then
        p17.Anchored = false;
        applyNoPhysics(p17);
    end;

    for _, descendant in ipairs(p17:GetDescendants()) do
        if descendant:IsA("BasePart") then
            if descendant and descendant:IsA("BasePart") then
                descendant.Anchored = false;
                applyNoPhysics(descendant);
            end;
        elseif descendant then
            if descendant.Name ~= "HL_Weld" then
                if descendant:IsA("JointInstance") or (descendant:IsA("Constraint") or descendant:IsA("WeldConstraint")) then
                    descendant:Destroy();
                end;
            end;
        end;
    end;
end;

local function GetAssetId(p18) -- Line: 267
    if not p18 then
        return nil;
    end;

    local v19 = 0;
    local v20 = nil;

    for i in tostring(p18):gmatch("%d+") do
        if v19 < #i then
            v19 = #i;
            v20 = i;
        end;
    end;

    return v20 and tonumber(v20) or nil;
end;

local function createHighlightRenderCache(p21, p22, u23) -- Line: 287
    local function watchBodyParts(u24) -- Line: 288
        -- upvalues: u23 (copy)
        local u25 = {};
        local u26 = true;
        local u27 = false;
        local u28 = {};
        local u32 = { u24.ChildAdded:Connect(function(p29) -- Line: 294, Name: watchChild
                -- upvalues: u27 (ref), u26 (ref), u28 (copy)
                if u27 then
                    return;
                end;

                u26 = true;

                if not u28[p29] then
                    u28[p29] = p29:GetPropertyChangedSignal("Name"):Connect(function() -- Line: 298
                        -- upvalues: u27 (ref), u26 (ref)
                        if not u27 then
                            u26 = true;
                        end;
                    end);
                end;
            end), u24.ChildRemoved:Connect(function(p30) -- Line: 304
                -- upvalues: u27 (ref), u26 (ref), u28 (copy)
                if u27 then
                    return;
                end;

                u26 = true;
                local v31 = u28[p30];

                if v31 then
                    v31:Disconnect();
                end;

                u28[p30] = nil;
            end) };

        for _, child in ipairs(u24:GetChildren()) do
            if not u27 then
                u26 = true;

                if not u28[child] then
                    u28[child] = child:GetPropertyChangedSignal("Name"):Connect(function() -- Line: 298
                        -- upvalues: u27 (ref), u26 (ref)
                        if not u27 then
                            u26 = true;
                        end;
                    end);
                end;
            end;
        end;

        return {
            get = function() -- Line: 313, Name: get
                -- upvalues: u26 (ref), u27 (ref), u25 (copy), u24 (copy), u23 (ref)
                if not (u26 or u27) then
                    for i, v in pairs(u25) do
                        if v.Parent ~= u24 or v.Name ~= u23[i] then
                            u26 = true;
                            break;
                        end;
                    end;
                end;

                if u26 and not u27 then
                    u26 = false;

                    for i, v in ipairs(u23) do
                        local v33 = u24:FindFirstChild(v);

                        if not (v33 and (v33:IsA("BasePart") and v33)) then
                            v33 = nil;
                        end;

                        u25[i] = v33;
                    end;
                end;

                return u25;
            end,

            destroy = function() -- Line: 333, Name: destroy
                -- upvalues: u27 (ref), u32 (copy), u28 (copy), u25 (copy)
                if u27 then
                    return;
                end;

                u27 = true;

                for _, v in ipairs(u32) do
                    v:Disconnect();
                end;

                for _, v in pairs(u28) do
                    v:Disconnect();
                end;

                table.clear(u32);
                table.clear(u28);
                table.clear(u25);
            end
        };
    end;

    local u34 = watchBodyParts(p21);
    local u35 = watchBodyParts(p22);
    local u36 = p21;
    local u37 = {};
    local u38 = {};
    local u39 = {};
    local u40 = false;

    local function removePart(p41) -- Line: 355
        -- upvalues: u40 (ref), u38 (copy), u37 (copy), u39 (copy)
        if u40 then
            return;
        end;

        local v42 = u38[p41];

        if not v42 then
            return;
        end;

        local v43 = u37[#u37];
        u37[v42] = v43;
        u38[v43] = v42;
        u37[#u37] = nil;
        u38[p41] = nil;
        u39[p41] = nil;
    end;

    local u45 = p22.DescendantAdded:Connect(function(p44) -- Line: 350, Name: addPart
        -- upvalues: u40 (ref), u38 (copy), u37 (copy)
        if u40 or (not p44:IsA("BasePart") or u38[p44]) then
            return;
        end;

        u37[#u37 + 1] = p44;
        u38[p44] = #u37;
    end);
    local u46 = p22.DescendantRemoving:Connect(removePart);

    for _, descendant in ipairs(p22:GetDescendants()) do
        if not u40 and descendant:IsA("BasePart") then
            if not u38[descendant] then
                u37[#u37 + 1] = descendant;
                u38[descendant] = #u37;
            end;
        end;
    end;

    return {
        parts = u37,
        welds = u39,

        getBodyParts = function(p47) -- Line: 373, Name: getBodyParts
            -- upvalues: u40 (ref), u36 (ref), u34 (ref), watchBodyParts (copy), u35 (copy)
            if not u40 and p47 ~= u36 then
                u34.destroy();
                u36 = p47;
                u34 = watchBodyParts(p47);
            end;

            return u34.get(), u35.get();
        end,

        destroy = function() -- Line: 381, Name: destroy
            -- upvalues: u40 (ref), u45 (copy), u46 (copy), u34 (ref), u35 (copy), u37 (copy), u38 (copy), u39 (copy)
            if u40 then
                return;
            end;

            u40 = true;
            u45:Disconnect();
            u46:Disconnect();
            u34.destroy();
            u35.destroy();
            table.clear(u37);
            table.clear(u38);
            table.clear(u39);
        end
    };
end;

function u1.On(p48) -- Line: 395
    -- upvalues: u4 (copy), u1 (copy), rememberCharacterState (copy), GetAssetId (copy), meshPartFromAssetId (copy), script_AuraAssets (copy), PlayTween (copy), makeHighlightWeldSafe (copy), applyNoPhysics (copy), workspace_CurrentCamera (copy), createHighlightRenderCache (copy)
    local Char = p48.Char;
    local HumanoidRootPart = Char:WaitForChild("HumanoidRootPart");
    local Humanoid = Char:WaitForChild("Humanoid");
    local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(Char);
    local v49 = u4[Char] and u4[Char].basePartState;
    local v50 = u4[Char] and u4[Char].decalState;

    if u4[Char] then
        u1.Off({
            Char = Char
        });
    end;

    local u51 = {
        alive = true,
        cleaned = false,
        character = Char,
        clean = {},
        basePartState = v49 or {},
        decalState = v50 or {}
    };
    u4[Char] = u51;
    rememberCharacterState(u51, Char);

    local function AuraOn() -- Line: 420
        -- upvalues: u51 (copy), u4 (ref), Char (ref), u1 (ref), GetAssetId (ref), meshPartFromAssetId (ref), script_AuraAssets (ref), HumanoidRootPart (copy), PlayTween (ref), makeHighlightWeldSafe (ref), applyNoPhysics (ref), workspace_CurrentCamera (ref), createHighlightRenderCache (ref), PlayerFromCharacter (copy), Humanoid (copy)
        local Folder = Instance.new("Folder");
        Folder.Name = "CosmicStuff";
        Folder.Parent = game.Workspace.Thrown;
        u51.folder = Folder;
        local task_delay_ret = task.delay(100, function() -- Line: 426
            -- upvalues: u4 (ref), Char (ref), u51 (ref), Folder (copy), u1 (ref)
            while u4[Char] == u51 and (Folder.Parent and (Char.Parent and Char:GetAttribute("Ulted"))) do
                task.wait(5);
            end;

            if u4[Char] == u51 and (Folder and Folder.Parent) then
                u1.Off({
                    Char = Char
                });
            end;
        end);
        local ObjectValue = Instance.new("ObjectValue");
        ObjectValue.Name = "CosmicValue";
        ObjectValue.Value = Folder;
        ObjectValue.Parent = Char;
        u51.cosmicValue = ObjectValue;
        local clean = u51.clean;
        table.insert(clean, task_delay_ret);
        local v52 = Folder:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 444
            -- upvalues: Folder (copy), u1 (ref), Char (ref)
            if not Folder.Parent then
                u1.Off({
                    Char = Char
                });
            end;
        end);
        table.insert(clean, v52);
        local Model = Instance.new("Model");
        Model.Name = "Accessories";
        Model.Parent = Folder;
        local ObjectValue2 = Instance.new("ObjectValue");

        local function sort(p53) -- Line: 457
            -- upvalues: u51 (ref), ObjectValue (copy), GetAssetId (ref), meshPartFromAssetId (ref), Model (copy), script_AuraAssets (ref)
            for _, child in pairs(p53:GetChildren()) do
                if child:IsA("BasePart") then
                    task.delay(0.9, function() -- Line: 460
                        -- upvalues: u51 (ref), ObjectValue (ref), child (copy)
                        if u51.alive and ObjectValue.Parent then
                            child.Transparency = 1;
                        end;
                    end);
                elseif child:IsA("Accessory") then
                    local Handle = child:FindFirstChild("Handle");

                    if Handle then
                        local v54 = Handle:FindFirstChildOfClass("SpecialMesh");

                        if v54 then
                            if u51.alive and ObjectValue.Parent then
                                Handle.Transparency = 1;
                            end;

                            local v55 = meshPartFromAssetId((GetAssetId(v54.MeshId)));

                            if v55 then
                                local X = v54.Scale.X;
                                v55.CanCollide = false;
                                v55.CanQuery = false;
                                v55.CanTouch = false;
                                v55.Anchored = false;
                                v55.Massless = true;
                                v55.CollisionGroup = "nocol";
                                v55.Size = v55.Size * X;
                                v55.Material = Enum.Material.Neon;
                                v55.Name = child.Name;
                                v55.Color = Color3.new(0, 0, 0);
                                v55.CFrame = Handle.CFrame;
                                v55.Parent = Model;
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = v55;
                                Weld.Part1 = Handle;
                                Weld.Parent = v55;
                                v55.Transparency = 0;

                                for _, child2 in pairs(script_AuraAssets.TextureList:GetChildren()) do
                                    local v56 = child2:Clone();
                                    v56.Parent = v55;

                                    if v56:IsA("Texture") then
                                        v56.Transparency = 0;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        sort(Char);
        local FakeHead = Char:FindFirstChild("FakeHead");

        if FakeHead then
            sort(FakeHead);
        end;

        for _, child in pairs(Char.Head:GetChildren()) do
            if child:IsA("Decal") then
                child.Transparency = 1;
            end;
        end;

        table.insert(clean, ObjectValue2);
        local v57 = {};
        local u58 = {};

        for _, child in pairs(Char:GetChildren()) do
            if child.Name == "CharacterMesh" then
                v57[string.split(tostring(child.BodyPart), ".")[3]] = tostring(child.MeshId);
            end;
        end;

        local v59 = {
            ["Right Arm"] = "RightArm",
            ["Left Arm"] = "LeftArm",
            ["Right Leg"] = "RightLeg",
            ["Left Leg"] = "LeftLeg",
            Torso = "Torso",
            Head = "Head"
        };
        local v60 = Char:WaitForChild("Head"):FindFirstChildOfClass("SpecialMesh");
        local v61 = v60.MeshId ~= "" and v60.MeshId ~= "0" and GetAssetId(v60.MeshId);

        if v61 then
            v57.Head = v61;
        end;

        local u62 = script_AuraAssets.BlackBody:Clone();
        local u63 = script_AuraAssets.Aura:Clone();

        for _, child in pairs(u62:GetChildren()) do
            local u64 = Char:FindFirstChild(child.Name);
            local v65;

            if u64 then
                local v66 = v59[child.Name];

                if v66 and (v57[v66] and v57[v66] ~= 0) then
                    v65 = meshPartFromAssetId(v57[v66]);

                    if v65 then
                        v65.Massless = true;
                        v65.CollisionGroup = "nocol";
                        v65.CanQuery = false;
                        v65.CanTouch = false;
                        v65.CanCollide = false;
                        v65.Anchored = true;
                        v65.Material = Enum.Material.Neon;
                        v65.Name = child.Name;
                        v65.Color = Color3.new(0, 0, 0);
                        v65.CFrame = HumanoidRootPart.CFrame;
                        v65.Parent = u62;

                        for _, child2 in pairs(child:GetChildren()) do
                            child2.Parent = v65;

                            if child2:IsA("Motor6D") then
                                child2.Part0 = v65;
                            else
                                child2:IsA("Texture");
                            end;
                        end;

                        local _ = v65.Name == "Head";

                        if v65.Name == "Torso" then
                            for _, child2 in pairs(u62:GetChildren()) do
                                if child2.Name == "Plane" then
                                    child2.Transparency = 1;
                                end;
                            end;

                            Folder:SetAttribute("NotR6", true);
                        end;

                        if v65.Name == "Head" then
                            u62.Head.Transparency = 0.99;
                        end;

                        if v65.Name == "Right Arm" then
                            u62["Cube.002"]:Destroy();
                        end;

                        if v65.Name == "Left Arm" then
                            u62["Cube.001"]:Destroy();
                        end;

                        child:Destroy();
                    else
                        v65 = child;
                    end;
                else
                    v65 = child;
                end;

                local Weld = Instance.new("Weld");
                Weld.Part0 = v65;
                Weld.C0 = CFrame.new(0, 0, 0);
                Weld.Part1 = u64;
                Weld.Parent = v65;
                v65.Material = Enum.Material.Neon;
                v65.Massless = true;
                v65.CanQuery = false;
                v65.CanTouch = false;
                v65.Anchored = false;
                v65.CanCollide = false;
                v65.CollisionGroup = "nocol";
                task.delay(0.9, function() -- Line: 652
                    -- upvalues: u51 (ref), ObjectValue (copy), u64 (copy)
                    if u51.alive and ObjectValue.Parent then
                        u64.Transparency = 1;
                    end;
                end);
            else
                v65 = child;
            end;

            for _, child2 in pairs(v65:GetChildren()) do
                child2:IsA("Texture");
            end;

            local _ = v65.Transparency == 1;
            task.delay(1.5, function() -- Line: 672
                -- upvalues: u51 (ref), Char (ref)
                if not u51.alive then
                    return;
                end;

                Char.Head.Transparency = 0.98;
                local v67 = Char.Head:FindFirstChildOfClass("Decal");

                if v67 then
                    v67.Transparency = 1;
                end;

                wait(0.5);

                if not u51.alive then
                    return;
                end;

                Char.Head.Transparency = 0.99;
            end);
        end;

        u62.Parent = Folder;
        task.spawn(function() -- Line: 694
            -- upvalues: u51 (ref), u63 (copy), Char (ref), HumanoidRootPart (ref), clean (copy), Folder (copy), PlayTween (ref)
            if not u51.alive then
                return;
            end;

            for _, child in pairs(u63:GetChildren()) do
                local v68 = Char:FindFirstChild(child.Name);

                if v68 and child:IsA("BasePart") then
                    child.CanCollide = false;
                    child.Massless = true;
                    child.CanQuery = false;
                    child.CanTouch = false;
                    child.CollisionGroup = "nocol";
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = child;
                    Weld.C0 = CFrame.new(0, 0, 0);
                    Weld.Part1 = v68;
                    Weld.Parent = child;
                end;
            end;

            local Weld = Instance.new("Weld");
            Weld.Part0 = HumanoidRootPart;
            Weld.C0 = CFrame.new(0, 0, 0);
            Weld.Part1 = u63.Wider;
            Weld.Parent = HumanoidRootPart;
            table.insert(clean, Weld);

            if not (u51.alive and Folder.Parent) then
                u63:Destroy();

                return;
            end;

            u63.Parent = Folder;

            for _, descendant in ipairs(u63:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant.TimeScale < 0.7 then
                    local TimeScale = descendant.TimeScale;
                    descendant.TimeScale = 0;
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(2), {
                        TimeScale = TimeScale
                    }):Play();
                elseif descendant:IsA("Beam") then
                    local Transparency = descendant.Transparency;
                    descendant.Transparency = NumberSequence.new(1);
                    PlayTween(descendant, {
                        Time = 1,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = Transparency
                        }
                    });
                end;
            end;
        end);
        task.spawn(function() -- Line: 746
            -- upvalues: u51 (ref), script_AuraAssets (ref), Char (ref), PlayTween (ref), Folder (copy), HumanoidRootPart (ref), u58 (copy)
            if not u51.alive then
                return;
            end;

            local u69 = script_AuraAssets.Constellations:Clone();

            for _, child in pairs(u69:GetChildren()) do
                local v70 = Char:FindFirstChild(child.Name);

                if v70 and child:IsA("BasePart") then
                    child.CanCollide = false;
                    child.Massless = true;
                    child.CanQuery = false;
                    child.CanTouch = false;
                    child.CollisionGroup = "nocol";
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = child;
                    Weld.C0 = CFrame.new(0, 0, 0);
                    Weld.Part1 = v70;
                    Weld.Parent = child;
                end;
            end;

            for _, descendant in pairs(u69:GetDescendants()) do
                if descendant:IsA("Beam") then
                    local Transparency = descendant.Transparency;
                    descendant.Transparency = NumberSequence.new(1);
                    PlayTween(descendant, {
                        Time = 1,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = Transparency
                        }
                    });
                end;
            end;

            if not (u51.alive and Folder.Parent) then
                u69:Destroy();

                return;
            end;

            u69.Parent = Folder;
            local u71 = {};

            for _, descendant in ipairs(u69:GetDescendants()) do
                if descendant.Name == "Constellation" then
                    local v72 = {
                        CurrentOffset = Vector3.new(0, 0, 0),
                        LagOffset = Vector3.new(0, 0, 0),
                        Attachment = descendant,
                        BasePosition = descendant.Position,
                        PhaseOffset = math.random() * 3.141592653589793 * 2
                    };
                    table.insert(u71, v72);
                end;
            end;

            local CFrame2 = HumanoidRootPart.CFrame;
            local Random_new_ret = Random.new();
            local u73 = 0;
            local u74 = 1;

            for _, v in ipairs(u71) do
                v.WobbleSpeed = 0.5 * (0.7 + Random_new_ret:NextNumber() * 0.6);
                v.WobbleAmplitude = 0.15 * (0.8 + Random_new_ret:NextNumber() * 0.4);
                v.XFreqMult = 0.4 + Random_new_ret:NextNumber() * 0.2;
                v.YFreqMult = 1.1 + Random_new_ret:NextNumber() * 0.4;
                v.ZFreqMult = 0.5 + Random_new_ret:NextNumber() * 0.4;
            end;

            table.insert(u58, function(p75) -- Line: 829
                -- upvalues: u51 (ref), u69 (copy), HumanoidRootPart (ref), CFrame2 (ref), u73 (ref), u74 (ref), u71 (copy)
                if not (u51.alive and u69.Parent) then
                    return;
                end;

                local v76 = tick();
                local CFrame3 = HumanoidRootPart.CFrame;
                local v77 = CFrame3.Position - CFrame2.Position;
                local v78 = CFrame3:VectorToObjectSpace(v77);
                local Vector3_new_ret = Vector3.new(v78.X * 0.15, v78.Y * 0.15 * 0.1, v78.Z * 0.15);
                local v79 = Vector3.new(v77.X, 0, v77.Z).Magnitude / p75;
                local v80 = v78.Z / p75;
                local v81, v82;

                if v80 < -1 then
                    v81 = 0.1;
                    v82 = 35;
                elseif v80 > 1 then
                    v81 = 0.05;
                    v82 = 25;
                else
                    v81 = 0.1;
                    v82 = 35;
                end;

                local v83 = 1 - math.exp(-p75 / v81);
                u73 = u73 + (v80 - u73) * v83;
                local v84 = 1 - math.exp(-p75 * 5);
                u74 = u74 + ((v79 < 2 and 1 or 0) - u74) * v84;

                for _, v in ipairs(u71) do
                    local Attachment = v.Attachment;
                    local BasePosition = v.BasePosition;

                    if Attachment then
                        v.LagOffset = v.LagOffset + Vector3_new_ret;

                        if v.LagOffset.Magnitude > 1 then
                            v.LagOffset = v.LagOffset.Unit * 1;
                        end;

                        local v85 = 1 - math.exp(-p75 * 10);
                        v.LagOffset = v.LagOffset:Lerp(Vector3.new(0, 0, 0), v85);
                        local v86 = v76 * v.WobbleSpeed + v.PhaseOffset;
                        local WobbleAmplitude = v.WobbleAmplitude;
                        local v87 = math.sin(v86 * v.XFreqMult) * WobbleAmplitude * 0.5;
                        local v88 = math.sin(v86 * v.YFreqMult) * WobbleAmplitude;
                        local v89 = math.cos(v86 * v.ZFreqMult) * WobbleAmplitude * 0.5;
                        local v90 = BasePosition + Vector3.new(v87, v88, v89) * u74 + v.LagOffset;
                        local v91 = 1 - math.exp(-p75 * v82);
                        v.CurrentOffset = v.CurrentOffset:Lerp(v90, v91);
                        Attachment.Position = v.CurrentOffset;
                    end;
                end;

                CFrame2 = CFrame3;
            end);
        end);
        local u92 = {};
        local u93 = {
            Front = {
                rx = 1,
                lz = 0,
                uy = -1,
                lzY = 0
            },
            Back = {
                rx = -1,
                lz = 0,
                uy = -1,
                lzY = 0
            },
            Left = {
                rx = 0,
                lz = -1,
                uy = -1,
                lzY = 0
            },
            Right = {
                rx = 0,
                lz = 1,
                uy = -1,
                lzY = 0
            },
            Top = {
                rx = 1,
                lz = 0,
                uy = 0,
                lzY = -1
            },
            Bottom = {
                rx = 1,
                lz = 0,
                uy = 0,
                lzY = 1
            }
        };

        local function registerTexture(p94) -- Line: 948
            -- upvalues: u92 (copy), u93 (copy)
            local v95 = p94:GetAttribute("Face") or tostring(p94.Face);
            local v96 = Enum.NormalId[v95];

            if not v96 then
                return;
            end;

            table.insert(u92, {
                texture = p94,
                map = u93[v96.Name],
                depth = 1 * p94.ZIndex
            });
        end;

        (function() -- Line: 961, Name: collectScrollTextures
            -- upvalues: u92 (copy), u62 (copy), Model (copy), registerTexture (copy)
            table.clear(u92);

            for _, descendant in pairs(u62:GetDescendants()) do
                if descendant:IsA("Texture") and (descendant:IsDescendantOf(u62) or descendant:IsDescendantOf(Model)) then
                    registerTexture(descendant);
                end;
            end;

            for _, descendant in pairs(Model:GetDescendants()) do
                if descendant:IsA("Texture") and (descendant:IsDescendantOf(u62) or descendant:IsDescendantOf(Model)) then
                    registerTexture(descendant);
                end;
            end;
        end)();
        local os_clock_ret = os.clock();
        local u97 = script_AuraAssets.HighLight:Clone();
        u97.Parent = Folder;
        u51.highlightModel = u97;
        makeHighlightWeldSafe(u97);
        table.insert(clean, u97.DescendantAdded:Connect(function(p98) -- Line: 997
            -- upvalues: applyNoPhysics (ref)
            if p98:IsA("BasePart") then
                if p98 and p98:IsA("BasePart") then
                    p98.Anchored = false;
                    applyNoPhysics(p98);
                end;
            elseif p98 then
                if p98.Name == "HL_Weld" then
                    return;
                end;

                if p98:IsA("JointInstance") or (p98:IsA("Constraint") or p98:IsA("WeldConstraint")) then
                    p98:Destroy();
                end;
            end;
        end));
        local u99 = {};
        local v100 = { "Glow", "fire3", "Debris", "Debris1" };
        local u101 = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" };
        local u102 = 0;
        local u103 = 0;
        local u104 = 0;

        for _, child in pairs(Model:GetChildren()) do
            local v105 = Char:FindFirstChild(child.Name);
            local v106 = child;

            for _, child2 in pairs(Char:GetChildren()) do
                if child2:IsA("Accessory") then
                    local Handle = child2:FindFirstChild("Handle");

                    if Handle then
                        local v107 = Handle:FindFirstChildOfClass("SpecialMesh");

                        if v107 and GetAssetId(v107.MeshId) == GetAssetId(v106.MeshId) then
                            v105 = child2;
                        end;
                    end;
                end;
            end;

            if FakeHead and not v105 then
                for _, child2 in pairs(FakeHead:GetChildren()) do
                    if child2:IsA("Accessory") then
                        local Handle = child2:FindFirstChild("Handle");

                        if Handle then
                            local v108 = Handle:FindFirstChildOfClass("SpecialMesh");

                            if v108 and GetAssetId(v108.MeshId) == GetAssetId(v106.MeshId) then
                                v105 = child2;
                            end;
                        end;
                    end;
                end;
            end;

            if v105 and v105:FindFirstChild("Handle") then
                local v109 = v106:Clone();
                v109:ClearAllChildren();
                v109.Anchored = false;
                v109.Color = Color3.new(1, 1, 1);
                v109.Parent = u97;
                v109.Size = v109.Size * 1.05;

                if v109 and v109:IsA("BasePart") then
                    v109.Anchored = false;
                    applyNoPhysics(v109);
                end;

                u99[v109] = v105.Handle;
            end;
        end;

        for _, child in u97:GetChildren() do
            local v110 = child:IsA("BasePart") and (child:FindFirstChildOfClass("SurfaceGui") or child:FindFirstChildOfClass("Decal"));

            if v110 then
                v110.ZOffset = -10;
            end;

            local v111 = child;
            local v112 = v59[v111.Name];

            if v112 and (v57[v112] and v57[v112] ~= 0) then
                local v113 = meshPartFromAssetId(v57[v112]);

                if v113 then
                    v113.CanCollide = false;
                    v113.Anchored = false;
                    v113.Massless = true;
                    v113.CanQuery = false;
                    v113.CanTouch = false;
                    v113.CollisionGroup = "nocol";
                    v113.Material = Enum.Material.Neon;
                    v113.Name = v111.Name;
                    v113.Color = Color3.new(1, 1, 1);
                    v113.CFrame = HumanoidRootPart.CFrame;
                    v113.Parent = u97;

                    for _, child2 in pairs(v111:GetChildren()) do
                        child2.Parent = v113;

                        if child2:IsA("Motor6D") then
                            child2.Part0 = v113;
                        end;
                    end;

                    makeHighlightWeldSafe(v113);

                    if v113.Name == "Torso" then
                        for _, child2 in pairs(u97:GetChildren()) do
                            if child2.Name == "Plane" then
                                child2.Transparency = 1;
                            end;
                        end;

                        Folder:SetAttribute("NotR6", true);
                    end;

                    if v113.Name == "Right Arm" then
                        u97["Cube.002"]:Destroy();

                        for _, descendant in pairs(u63["Right Arm"]:GetDescendants()) do
                            if table.find(v100, descendant.Name) then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;

                    if v113.Name == "Left Arm" then
                        u97["Cube.001"]:Destroy();

                        for _, descendant in pairs(u63["Left Arm"]:GetDescendants()) do
                            if table.find(v100, descendant.Name) then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;

                    v111:Destroy();
                end;
            end;
        end;

        for _, child in pairs(u97:GetChildren()) do
            if child:IsA("BasePart") and (child and child:IsA("BasePart")) then
                child.Anchored = false;
                applyNoPhysics(child);
            end;
        end;

        table.insert(u58, function() -- Line: 1128
            -- upvalues: os_clock_ret (ref), workspace_CurrentCamera (ref), HumanoidRootPart (ref), u104 (ref), u102 (ref), u103 (ref), u92 (copy)
            local os_clock_ret2 = os.clock();
            local v114 = os_clock_ret2 - os_clock_ret;
            os_clock_ret = os_clock_ret2;
            local CFrame2 = workspace_CurrentCamera.CFrame;
            local X = CFrame2.RightVector.X;
            local Z = CFrame2.LookVector.Z;
            local Y = CFrame2.UpVector.Y;
            local math_clamp_ret = math.clamp(((workspace_CurrentCamera.CFrame.Position - HumanoidRootPart.Position).Magnitude - 2) / 13, 0, 1);
            local v115 = math_clamp_ret * -2 + 8;
            local v116 = (math_clamp_ret * 0.9 + 0.1) * 0.1;
            u104 = u104 + v116 * v114;
            u102 = u102 + v116 * v114 * 0.5;

            if math.abs(v115 - u103) > 0.03 then
                u103 = v115;

                for _, v in ipairs(u92) do
                    v.texture.StudsPerTileU = v115;
                    v.texture.StudsPerTileV = v115;
                end;
            end;

            for _, v in ipairs(u92) do
                local texture = v.texture;
                local map = v.map;
                local depth = v.depth;
                texture.OffsetStudsU = u104 + (map.rx * X + map.lz * Z) * depth;
                texture.OffsetStudsV = u102 + (map.uy * Y + map.lzY * Z) * depth;
            end;
        end);
        local u117 = createHighlightRenderCache(Char, u97, u101);
        local CFrame_new_ret = CFrame.new();

        local function computeDesiredHighlightCF(p118: userdata, p119: vector, p120: number, p121: number) -- Line: 1176
            local v122 = p118.Position - p119;
            local Unit = (v122.Magnitude < 1e-6 and Vector3.new(0, 0, 1) or v122).Unit;
            local v123 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), p120):VectorToWorldSpace(Unit);

            return CFrame.new(p118.Position + v123 * p121) * (p118.CFrame - p118.Position);
        end;

        local function getOrCreateHighlightWeld(p124: userdata, p125: userdata) -- Line: 1199
            -- upvalues: applyNoPhysics (ref), u117 (copy), CFrame_new_ret (copy)
            if (p124.Anchored or (p124.CanCollide or (p124.CanTouch or (p124.CanQuery or not (p124.Massless and (p124.CollisionGroup == "nocol" and p124.RootPriority == -127)))))) and (p124 and p124:IsA("BasePart")) then
                p124.Anchored = false;
                applyNoPhysics(p124);
            end;

            local v126 = u117.welds[p124];

            if not (v126 and (v126.Parent == p124 and v126.Name == "HL_Weld")) then
                v126 = p124:FindFirstChild("HL_Weld");

                if not (v126 and v126:IsA("Weld")) then
                    v126 = Instance.new("Weld");
                    v126.Name = "HL_Weld";
                    v126.Part0 = p125;
                    v126.Part1 = p124;
                    v126.C0 = CFrame_new_ret;
                    v126.C1 = CFrame_new_ret;
                    v126.Parent = p124;
                end;

                u117.welds[p124] = v126;
            end;

            if v126.Part0 ~= p125 then
                v126.Part0 = p125;
            end;

            if v126.Part1 ~= p124 then
                v126.Part1 = p124;
            end;

            if v126.C1 ~= CFrame_new_ret then
                v126.C1 = CFrame_new_ret;
            end;

            return v126;
        end;

        local function updateHighlightViaWeld(p127: userdata, p128: userdata, p129: vector, p130: number, p131: number) -- Line: 1228
            -- upvalues: getOrCreateHighlightWeld (copy), computeDesiredHighlightCF (copy)
            if not (p127.Parent and p128.Parent) then
                return;
            end;

            local v132 = getOrCreateHighlightWeld(p127, p128);
            local v133 = computeDesiredHighlightCF(p128, p129, p130, p131);
            local v134 = p128.CFrame:ToObjectSpace(v133);

            if v132.C0 ~= v134 then
                v132.C0 = v134;
            end;
        end;

        local _ = Enum.RenderPriority.Last.Value;

        local function flatUnit(p135: vector) -- Line: 1255
            local Vector3_new_ret = Vector3.new(p135.X, 0, p135.Z);

            return Vector3_new_ret.Magnitude < 1e-6 and Vector3.new(0, 0, 1) or Vector3_new_ret.Unit;
        end;

        local function expAlpha(p136: number, p137: number) -- Line: 1263
            return 1 - math.exp(-p137 * p136);
        end;

        local function smoothstep(p138: number) -- Line: 1267
            return p138 * p138 * (3 - p138 * 2);
        end;

        local u139 = nil;
        local u140 = 0;
        local u141 = {};

        local function ensureBase(p142: userdata) -- Line: 1288
            -- upvalues: u141 (copy)
            if u141[p142] == nil then
                u141[p142] = p142.LocalTransparencyModifier;
            end;
        end;

        local function applyFadeToPart(p143: userdata, p144: number) -- Line: 1295
            -- upvalues: u141 (copy)
            if u141[p143] == nil then
                u141[p143] = p143.LocalTransparencyModifier;
            end;

            local math_clamp_ret = math.clamp(u141[p143] + p144, 0, 1);

            if p143.LocalTransparencyModifier ~= math_clamp_ret then
                p143.LocalTransparencyModifier = math_clamp_ret;
            end;
        end;

        local _ = game:GetService("Players").LocalPlayer;
        local u145 = true;
        local u146 = 0;
        local u147 = 0;
        local u162 = game:GetService("RunService").RenderStepped:Connect(function(p148) -- Line: 1314
            -- upvalues: u97 (copy), Char (ref), PlayerFromCharacter (ref), u147 (ref), u146 (ref), u145 (ref), HumanoidRootPart (ref), u51 (ref), workspace_CurrentCamera (ref), u117 (copy), u101 (copy), updateHighlightViaWeld (copy), u99 (copy), u139 (ref), u140 (ref), u141 (copy), u58 (copy)
            if not u97.Parent then
                return;
            end;

            if not (Char and Char.Parent) then
                Char = PlayerFromCharacter and PlayerFromCharacter.Character;

                if not Char then
                    return;
                end;
            end;

            u147 = u147 + p148;
            local os_clock_ret2 = os.clock();

            if u146 <= os_clock_ret2 then
                u145 = not shared.cull or shared.cull.work(HumanoidRootPart.Position, 40);
                u146 = os_clock_ret2 + 0.1;
            end;

            if not u145 and u51.alive then
                return;
            end;

            local v149 = u147;
            u147 = 0;
            local CFrame2 = workspace_CurrentCamera.CFrame;
            local Position = CFrame2.Position;
            local BodyParts, v150 = u117.getBodyParts(Char);

            for i = 1, #u101 do
                local v151 = BodyParts[i];
                local v152 = v150[i];
                local v153;

                if v151 and v152 then
                    updateHighlightViaWeld(v152, v151, Position, 0.08726646259971647, 0.6);
                    v153 = i;
                else
                    v153 = i;
                end;
            end;

            for i, v in pairs(u99) do
                if i and (v and (i:IsA("BasePart") and v:IsA("BasePart"))) then
                    updateHighlightViaWeld(i, v, Position, 0.08726646259971647, 0.6);
                end;
            end;

            if u51.alive then
                local LookVector = CFrame2.LookVector;
                local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                local v154 = Vector3_new_ret.Magnitude < 1e-6 and Vector3.new(0, 0, 1) or Vector3_new_ret.Unit;

                if u139 then
                    local v155 = u139:Dot(v154);
                    local math_clamp_ret = math.clamp(v155, -1, 1);
                    local v156 = math.acos(math_clamp_ret) / math.max(v149, 0.004166666666666667);
                    local v157 = 1 - math.exp(v149 * -25);
                    u140 = u140 + (v156 - u140) * v157;
                else
                    u140 = 0;
                end;

                u139 = v154;
                local math_clamp_ret = math.clamp((u140 - 9.42477796076938) / 37.69911184307752, 0, 1);
                local v158 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                local v159 = u51.highlightFade or 0;
                local v160 = 1 - math.exp(-(v159 < v158 and 40 or 1) * v149);
                local v161 = v159 + (v158 - v159) * v160;
                u51.highlightFade = v161;

                for _, v in ipairs(u117.parts) do
                    local Parent = v.Parent;

                    if Parent == u97 or Parent and v:IsDescendantOf(u97) then
                        if u141[v] == nil then
                            u141[v] = v.LocalTransparencyModifier;
                        end;

                        local math_clamp_ret2 = math.clamp(u141[v] + v161, 0, 1);

                        if v.LocalTransparencyModifier ~= math_clamp_ret2 then
                            v.LocalTransparencyModifier = math_clamp_ret2;
                        end;
                    end;
                end;

                for _, v in pairs(u58) do
                    v(v149);
                end;
            end;
        end);

        if u51.cleaned then
            task.delay(1.1, function() -- Line: 1403
                -- upvalues: u162 (ref), u117 (copy)
                u162:Disconnect();
                u117.destroy();
            end);
        else
            u51.weldUpdate = u162;
            u51.weldCacheCleanup = u117.destroy;
        end;

        local v163 = Char:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1412
            -- upvalues: Char (ref), u1 (ref)
            if not Char.Parent then
                u1.Off({
                    Char = Char
                });
            end;
        end);
        table.insert(clean, v163);
        local v164 = Humanoid:GetPropertyChangedSignal("Health"):Connect(function() -- Line: 1419
            -- upvalues: Humanoid (ref), u1 (ref), Char (ref)
            if Humanoid.Health <= 0 then
                u1.Off({
                    Char = Char
                });
            end;
        end);
        table.insert(clean, v164);
    end;

    shared.sfx({
        SoundId = "rbxassetid://120982287598800",
        Volume = 0.2,
        RollOffMaxDistance = 85,
        Looped = true,
        Name = "aurasfxcosmic",
        Parent = Char.Torso,
        RollOffMode = Enum.RollOffMode.InverseTapered
    }):Play();
    AuraOn(Char);
    Char.Head.Transparency = 0.98;
    local v165 = Char.Head:FindFirstChildOfClass("Decal");

    if v165 then
        v165.Transparency = 1;
    end;

    if u4[Char] ~= u51 then
        return;
    end;

    local v167 = Char.ChildAdded:Connect(function(p166) -- Line: 1450
        -- upvalues: u1 (ref), Char (ref)
        if tostring(p166) == "CancelUltimate" then
            u1.Off({
                Char = Char
            });
        end;
    end);
    table.insert(u51.clean, v167);
end;

function u1.Off(p168) -- Line: 1458
    -- upvalues: u4 (copy), cleanupState (copy), restoreCharacterState (copy), PlayTween (copy)
    local Char = p168.Char;
    (function() -- Line: 1463, Name: AuraOff
        -- upvalues: u4 (ref), Char (copy), cleanupState (ref), restoreCharacterState (ref), PlayTween (ref)
        local u169 = u4[Char];
        local CosmicValue = Char:FindFirstChild("CosmicValue");
        u169 = u169;
        local u170;

        if u169 then
            u170 = u169.folder;
        end;

        cleanupState(u169);

        for _, descendant in pairs(Char:GetDescendants()) do
            if descendant:IsA("Sound") and descendant.Name == "aurasfxcosmic" then
                game:GetService("TweenService"):Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Volume = 0
                }):Play();
                game.Debris:AddItem(descendant, 2);
            end;
        end;

        if CosmicValue then
            u170 = CosmicValue.Value or u170;
            CosmicValue:Destroy();
        end;

        local function doRestore() -- Line: 1483
            -- upvalues: Char (ref), u4 (ref), u169 (copy), restoreCharacterState (ref)
            if not Char then
                return;
            end;

            local v171 = u4[Char];

            if v171 and v171 ~= u169 then
                return;
            end;

            restoreCharacterState(u169, Char);
        end;

        if u170 and u170.Parent then
            for _, descendant in pairs(u170:GetDescendants()) do
                if descendant:IsA("BasePart") or (descendant:IsA("Texture") or descendant:IsA("Decal")) then
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                elseif descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        TimeScale = 1
                    }):Play();
                elseif descendant:IsA("Beam") then
                    PlayTween(descendant, {
                        Time = 1,
                        EasingStyle = "Sine",
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                    game.Debris:AddItem(descendant, 1);
                end;
            end;

            task.delay(1.1, function() -- Line: 1503
                -- upvalues: u170 (ref), Char (ref), u4 (ref), u169 (copy), restoreCharacterState (ref)
                if u170 and u170.Parent then
                    u170:Destroy();
                end;

                if not Char then
                    return;
                end;

                local v172 = u4[Char];

                if v172 and v172 ~= u169 then
                    return;
                end;

                restoreCharacterState(u169, Char);
            end);
        else
            task.delay(0.06, doRestore);
        end;
    end)(Char);
end;

return u1;