-- ModuleScript: DevastationCutscene
-- Path: ReplicatedStorage/Resources/Zombie/DevastationCutscene

-- Decompiled with Potassium's decompiler.

local Lighting = game:GetService("Lighting");
local HttpService = game:GetService("HttpService");
local Debris = game:GetService("Debris");
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.Zombie.VFXCoreEmitter);
local VoidEmitter = require(game.ReplicatedStorage.Resources.VoidEmitter);
local Scene = script:WaitForChild("Scene");
local Templates = script:WaitForChild("Templates");
local u1 = { { 2.1, 1 }, { 2.39, 1.28 }, { 2.67, 1.55 }, { 3.2, 2.25 }, { 3.56, 2.95 }, { 4, 4.25 }, { 4.5, 7.25 } };
local u2 = { "Ambient", "OutdoorAmbient", "FogColor", "ColorShift_Top", "ColorShift_Bottom", "Brightness", "ClockTime", "FogStart", "FogEnd", "GeographicLatitude", "ExposureCompensation", "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ShadowSoftness", "GlobalShadows" };
local u3 = 0;
local JSONDecode = HttpService.JSONDecode;
local v4 = Scene:GetAttribute("MeshEmitterEvents") or "[]";
local success, result = pcall(JSONDecode, HttpService, v4);
local u5 = (not success or type(result) ~= "table") and {} or result;
local JSONDecode2 = HttpService.JSONDecode;
local v6 = Scene:GetAttribute("MeshEmitterExternal") or "{}";
local success2, result2 = pcall(JSONDecode2, HttpService, v6);

if success2 and type(result2) == "table" then
    for _, v in ipairs(result2.Lighting or {}) do
        for _, v2 in pairs(v.Tracks or {}) do
            local v7 = v2[#v2];

            if v7 and (v7.Time and u3 < v7.Time) then
                u3 = v7.Time;
            end;
        end;
    end;
end;

local function parsePath(p8) -- Line: 42
    local v9, v10 = p8:match("^%s*([%a_][%w_]*)(.-)%s*$");

    if v9 ~= "workspace" then
        return nil;
    end;

    local v11 = {};

    while v10 ~= "" do
        local v12, v13 = v10:match("^%.([%a_][%w_]*)(.*)$");

        if not v12 then
            v12, v13 = v10:match("^%[%s*\"(.-)\"%s*%](.*)$");
        end;

        if v12 then
            v10 = v13;
        else
            v12, v10 = v10:match("^%[%s*\'(.-)\'%s*%](.*)$");
        end;

        if not v12 then
            return nil;
        end;

        table.insert(v11, v12);
    end;

    return v11;
end;

local function emitPaths(p14) -- Line: 65
    -- upvalues: parsePath (copy)
    local v15 = {};

    for i in p14:gmatch("shared%.vfx%.emit%((.-)%)") do
        local v16 = parsePath(i);

        if v16 then
            table.insert(v15, v16);
        end;
    end;

    return v15;
end;

local function findTemplate(p17) -- Line: 76
    -- upvalues: Templates (copy)
    for _, child in ipairs(Templates:GetChildren()) do
        if child:GetAttribute("SourcePath") == p17 then
            return child, false;
        end;
    end;

    local World = Templates:FindFirstChild("World");

    if World then
        for _, child in ipairs(World:GetChildren()) do
            if child:GetAttribute("SourcePath") == p17 then
                return child, true;
            end;
        end;
    end;

    return nil;
end;

local function sanitize(p18) -- Line: 93
    local Descendants = p18:GetDescendants();
    table.insert(Descendants, p18);

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            v.CanCollide = false;
            v.CanTouch = false;
            v.CanQuery = false;

            if not v.Anchored and #v:GetJoints() == 0 then
                v.Anchored = true;
            end;
        end;
    end;

    return p18;
end;

local function emit(p19) -- Line: 109
    -- upvalues: VoidEmitter (copy)
    local success3, result3 = pcall(VoidEmitter.emit, p19);

    if not success3 then
        warn("DevastationCutscene emit failed on " .. p19:GetFullName() .. ": " .. tostring(result3));
    end;
end;

local function emitMounted(p20, p21) -- Line: 116
    -- upvalues: sanitize (copy), VoidEmitter (copy), Debris (copy)
    for i in tostring(p21:GetAttribute("Mount")):gmatch("[^/]+") do
        if p20 then
            p20 = p20:FindFirstChild(i);
        end;
    end;

    if not p20 then
        return;
    end;

    local v22 = sanitize(p21:Clone());
    v22.Parent = p20;
    local success3, result3 = pcall(VoidEmitter.emit, v22);

    if not success3 then
        warn("DevastationCutscene emit failed on " .. v22:GetFullName() .. ": " .. tostring(result3));
    end;

    Debris:AddItem(v22, 6);
end;

local function backgroundScale() -- Line: 130
    -- upvalues: u1 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.ViewportSize;
    end;

    local v23 = workspace_CurrentCamera and (workspace_CurrentCamera.Y > 0 and workspace_CurrentCamera.X / workspace_CurrentCamera.Y) or 0;
    local v24 = u1[1];

    if v23 <= v24[1] then
        return 1;
    end;

    for i = 2, #u1 do
        local v25 = u1[i];

        if v23 <= v25[1] then
            return v24[2] + (v25[2] - v24[2]) * (v23 - v24[1]) / (v25[1] - v24[1]);
        end;

        v24 = v25;
        local _ = i;
    end;

    return v24[2];
end;

local function widenBackground(p26) -- Line: 148
    -- upvalues: backgroundScale (copy), HttpService (copy)
    local MeshAnimating = p26:FindFirstChild("MeshAnimating");

    if MeshAnimating then
        MeshAnimating = MeshAnimating:FindFirstChild("Background");
    end;

    local v27 = backgroundScale();

    if not MeshAnimating or v27 <= 1 then
        return;
    end;

    local JSONDecode3 = HttpService.JSONDecode;
    local v28 = MeshAnimating:GetAttribute("MeshEmitter") or "";
    local success3, result3 = pcall(JSONDecode3, HttpService, v28);

    if not (success3 and (type(result3) == "table" and type(result3.Size) == "table")) then
        return;
    end;

    for _, v in ipairs(result3.Size) do
        local v29, v30, v31 = tostring(v.Value):match("^%s*([^,]+),%s*([^,]+),%s*([^,]+)%s*$");
        local v32 = tonumber(v29);
        local v33 = tonumber(v30);
        local v34 = tonumber(v31);

        if v32 and (v33 and v34) then
            v.Value = string.format("%f, %f, %f", v32, v33 * v27, v34 * v27);
        end;
    end;

    MeshAnimating:SetAttribute("MeshEmitter", HttpService:JSONEncode(result3));
end;

return {
    outsider = function(u35, u36) -- Line: 171, Name: outsider
        -- upvalues: u5 (ref), emitPaths (copy), findTemplate (copy), emitMounted (copy)
        for _, v in ipairs(u5) do
            local v37 = v;

            for _, v2 in ipairs((emitPaths((tostring(v.String or ""))))) do
                local u38 = findTemplate("Workspace." .. table.concat(v2, "."));

                if u38 and u38:GetAttribute("Mount") then
                    task.delay(tonumber(v37.Time) or 0, function() -- Line: 176
                        -- upvalues: u35 (copy), u36 (copy), emitMounted (ref), u38 (copy)
                        if u35.Parent and (not u36 or u36.Parent) then
                            emitMounted(u35, u38);
                        end;
                    end);
                end;
            end;
        end;
    end,

    view = function(u39) -- Line: 186, Name: view
        -- upvalues: sanitize (copy), Scene (copy), widenBackground (copy), Templates (copy), u2 (copy), Lighting (copy), VFXCoreEmitter (copy), findTemplate (copy), emitPaths (copy), emitMounted (copy), VoidEmitter (copy), u3 (ref), Debris (copy)
        local u40;

        if u39 then
            u40 = u39:FindFirstChild("HumanoidRootPart");
        else
            u40 = u39;
        end;

        if not u40 then
            return nil;
        end;

        local Folder = Instance.new("Folder");
        Folder.Name = "DevastationCutsceneFX";
        Folder.Parent = workspace:FindFirstChild("Thrown") or workspace;
        local u41 = sanitize(Scene:Clone());
        widenBackground(u41);
        local Box3 = u41:FindFirstChild("Box3", true);
        local l_require = require;
        local Cutscenes = game.ReplicatedStorage:WaitForChild("Cutscenes");
        local success3, result3 = pcall(l_require, Cutscenes:WaitForChild("Devastation"));

        if not success3 or type(result3) ~= "table" then
            result3 = nil;
        end;

        u41:PivotTo(u40.CFrame * u41:GetAttribute("Offset"):Inverse());
        u41.Parent = Folder;
        local u42 = sanitize(Templates.World:Clone());
        u42:PivotTo(u40.CFrame);
        u42.Parent = Folder;
        local u43 = Templates.CasterHighlight:Clone();
        u43.Parent = u39;
        local u44 = {};
        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local v45 = LocalPlayer and LocalPlayer:GetAttribute("S_DayNight") and not workspace:GetAttribute("FixedLighting");

        for _, v in ipairs(u2) do
            if not v45 or v ~= "ClockTime" then
                local v46 = shared.oglightning and shared.oglightning.props;

                if v46 and v46[v] ~= nil then
                    u44[v] = v46[v];
                else
                    u44[v] = Lighting[v];
                end;
            end;
        end;

        local u47 = VFXCoreEmitter.new(u41);

        if v45 then
            u47:StopTime();
        end;

        local function resolve(p48) -- Line: 225
            -- upvalues: findTemplate (ref), u42 (copy), u41 (copy)
            local v49, v50 = findTemplate("Workspace." .. table.concat(p48, "."));

            if v49 then
                if v49:GetAttribute("Mount") then
                    return "mount", v49;
                end;

                if v50 then
                    return "inst", u42:FindFirstChild(v49.Name);
                end;

                return "clone", v49;
            end;

            local v51 = u41;

            for _, v in ipairs(p48) do
                if v51 then
                    v51 = v51:FindFirstChild(v);
                end;
            end;

            return v51 and "inst" or nil, v51;
        end;

        u47:OnEvent(function(p52) -- Line: 241
            -- upvalues: emitPaths (ref), resolve (copy), emitMounted (ref), u39 (copy), sanitize (ref), Folder (copy), VoidEmitter (ref)
            for _, v in ipairs((emitPaths((tostring(p52.String or ""))))) do
                local v53, v54 = resolve(v);

                if v53 == "mount" then
                    emitMounted(u39, v54);
                elseif v53 == "clone" then
                    local v55 = sanitize(v54:Clone());
                    v55.Parent = Folder;
                    local success4, result4 = pcall(VoidEmitter.emit, v55);

                    if not success4 then
                        warn("DevastationCutscene emit failed on " .. v55:GetFullName() .. ": " .. tostring(result4));
                    end;
                elseif v53 == "inst" and v54 then
                    local success4, result4 = pcall(VoidEmitter.emit, v54);

                    if not success4 then
                        warn("DevastationCutscene emit failed on " .. v54:GetFullName() .. ": " .. tostring(result4));
                    end;
                end;
            end;
        end);
        u47:AssignExternal("Lighting", Lighting);
        u47:AssignExternal("game<DataModel> > Workspace<Workspace> > User2<Model> > Highlight<Highlight>", u43);
        u47:AddLighting();
        u47:_spawnRuntimeVisualsIfNeeded();
        local u56 = -1;
        local u57 = false;
        local u58 = false;
        local u59 = false;

        local function restore() -- Line: 261
            -- upvalues: u57 (ref), u47 (copy), u44 (copy), Lighting (ref)
            if u57 then
                return;
            end;

            u57 = true;
            u47:AssignExternal("Lighting", nil);

            for i, v in pairs(u44) do
                pcall(function() -- Line: 268
                    -- upvalues: Lighting (ref), i (copy), v (copy)
                    Lighting[i] = v;
                end);
            end;
        end;

        local v66 = {
            step = function(p60) -- Line: 274, Name: step
                -- upvalues: u58 (ref), u56 (ref), u47 (copy), Box3 (copy), result3 (ref), u40 (copy), u3 (ref), restore (copy), u59 (ref), Folder (copy)
                if u58 or p60 <= u56 then
                    return;
                end;

                u47._t = p60;
                u47:_evalAndApplyAt(p60, u56);
                u56 = p60;

                if Box3 and (Box3:IsA("BasePart") and (result3 and #result3 > 0)) then
                    local v61 = math.floor(p60 * 60 + 0.5) + 1;
                    local v62 = result3[math.clamp(v61, 1, #result3)];
                    local v63;

                    if v62 and (typeof(v62.cframe) == "CFrame" and u40.Parent) then
                        local v64 = Box3.CFrame:PointToObjectSpace((u40.CFrame * v62.cframe).Position);
                        local v65 = Box3.Size / 2;

                        if math.abs(v64.X) <= v65.X and math.abs(v64.Y) <= v65.Y then
                            v63 = math.abs(v64.Z) <= v65.Z;
                        else
                            v63 = false;
                        end;
                    else
                        v63 = false;
                    end;

                    Box3.LocalTransparencyModifier = v63 and 0 or 1;
                end;

                if u3 < p60 then
                    restore();
                end;

                if not u59 and p60 >= 3.5 then
                    u59 = true;

                    for _, descendant in ipairs(Folder:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CastShadow = false;
                        end;
                    end;
                end;
            end,

            stop = function() -- Line: 303, Name: stop
                -- upvalues: u58 (ref), restore (copy), u47 (copy), u43 (copy), u41 (copy), Debris (ref), Folder (copy)
                if u58 then
                    return;
                end;

                u58 = true;
                restore();
                u47:Destroy();

                if u43.Parent then
                    u43:Destroy();
                end;

                u41:Destroy();
                Debris:AddItem(Folder, 6);
            end
        };
        task.delay(25, v66.stop);

        return v66;
    end
};