-- ModuleScript: WhiffSkill
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/WhiffSkill

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Haki = require(script_Parent:WaitForChild("Haki"));
local VoidEmitter = require(script_Parent:WaitForChild("VoidEmitter"));
local v1 = {};
local LocalPlayer = Players.LocalPlayer;
local u2 = {};
local u3 = {};
local u4 = nil;

local function Distance(p5) -- Line: 16
    -- upvalues: Config (copy)
    local math_clamp_ret = math.clamp(p5 - Config.DashStart, 0, #Config.Path - 1);
    local math_floor_ret = math.floor(math_clamp_ret);
    local v6 = Config.Path[math_floor_ret + 1];

    return v6 + (Config.Path[math.min(math_floor_ret + 2, #Config.Path)] - v6) * (math_clamp_ret - math_floor_ret);
end;

local function RootAt(p7) -- Line: 24
    -- upvalues: Config (copy)
    local Origin = Config.Origin;
    local CFrame_new = CFrame.new;
    local math_clamp_ret = math.clamp(p7 - Config.DashStart, 0, #Config.Path - 1);
    local math_floor_ret = math.floor(math_clamp_ret);
    local v8 = Config.Path[math_floor_ret + 1];

    return Origin * CFrame_new(0, 0, -(v8 + (Config.Path[math.min(math_floor_ret + 2, #Config.Path)] - v8) * (math_clamp_ret - math_floor_ret)));
end;

local function Flat(p9) -- Line: 28
    local v10 = p9.CFrame.LookVector * Vector3.new(1, 0, 1);

    return CFrame.lookAt(p9.Position, p9.Position + (v10.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v10).Unit);
end;

local function Emit(p11) -- Line: 36
    -- upvalues: VoidEmitter (copy)
    if not (p11 and p11.Parent) then
        return;
    end;

    local success, result = pcall(VoidEmitter.emit, p11);

    if not success then
        warn("CutThroughFX emit failed:", result);
    end;
end;

local function Later(u12, p13) -- Line: 46
    task.delay(p13, function() -- Line: 47
        -- upvalues: u12 (copy)
        if u12.Parent then
            u12:Destroy();
        end;
    end);
end;

local function Prepare(p14, p15, p16) -- Line: 54
    -- upvalues: Config (copy)
    if not p14 then
        return nil;
    end;

    local u17 = p14:Clone();
    local Descendants = u17:GetDescendants();
    table.insert(Descendants, u17);

    for _, v in Descendants do
        if v:IsA("BasePart") then
            v.Anchored = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;
        elseif v:IsA("ObjectValue") and v.Name == "FilterScene" then
            v.Value = p15;
        elseif v:IsA("ParticleEmitter") and (v:GetAttribute("EmitCount") == nil and (v:GetAttribute("EmitDuration") ~= nil or v:GetAttribute("EmitDelay") ~= nil)) then
            v:SetAttribute("EmitCount", 1);
        end;
    end;

    if not p16 then
        u17.Parent = workspace.Thrown;
    end;

    task.delay(Config.Lifetime, function() -- Line: 47
        -- upvalues: u17 (copy)
        if u17.Parent then
            u17:Destroy();
        end;
    end);

    return u17;
end;

local function Solid(p18) -- Line: 80
    local v19 = {};

    for _, descendant in p18:GetDescendants() do
        if descendant:IsA("PVInstance") then
            table.insert(v19, descendant);
        end;
    end;

    table.insert(v19, p18);

    return v19;
end;

local function Shift(p20, p21, p22) -- Line: 91
    -- upvalues: Solid (copy)
    for _, v in p22 or Solid(p20) do
        if v:IsA("BasePart") then
            v.CFrame = p21 * v.CFrame;
        elseif v:IsA("Model") and not v.PrimaryPart then
            v.WorldPivot = p21 * v.WorldPivot;
        end;
    end;
end;

local function Template(p23) -- Line: 101
    local v24 = p23:FindFirstChildWhichIsA("Attachment");

    if v24 then
        v24 = v24:FindFirstChild("Lines");
    end;

    if v24 then
        v24 = v24:FindFirstChildWhichIsA("BasePart");
    end;

    return v24;
end;

local function Find(p25, p26, p27) -- Line: 107
    for i = p27, #p26 do
        if p25 then
            p25 = p25:FindFirstChild(p26[i]);
        end;

        local _ = i;
    end;

    return p25;
end;

local function Shakes(p28) -- Line: 114
    if p28:HasTag("CameraShake") then
        return true;
    end;

    for _, descendant in p28:GetDescendants() do
        if descendant:HasTag("CameraShake") then
            return true;
        end;
    end;

    return false;
end;

local function Names(p29, p30) -- Line: 126
    local v31 = {};

    while true do
        local string_match_ret, v32 = string.match(p29, "^%[%s*\"([^\"]*)\"%s*%]()", p30);

        if not string_match_ret then
            string_match_ret, v32 = string.match(p29, "^%[%s*\'([^\']*)\'%s*%]()", p30);
        end;

        if not string_match_ret then
            string_match_ret, v32 = string.match(p29, "^:%a+%(%s*\"([^\"]*)\"[^%)]*%)()", p30);
        end;

        if string_match_ret then
            p30 = v32;
        else
            string_match_ret, p30 = string.match(p29, "^%.([%a_][%w_]*)()", p30);
        end;

        if not string_match_ret then
            return v31;
        end;

        table.insert(v31, string_match_ret);
    end;
end;

local function Spans(p33, p34) -- Line: 147
    local v35 = 1;
    local v36 = {};

    while true do
        local _, v37 = string.find(p33, p34, v35);

        if not v37 then
            break;
        end;

        v35 = v37 + 1;
        local v38 = 1;

        while v35 <= #p33 and v38 > 0 do
            local string_sub_ret = string.sub(p33, v35, v35);

            if string_sub_ret == "(" then
                v38 = v38 + 1;
            elseif string_sub_ret == ")" then
                v38 = v38 - 1;
            end;

            v35 = v35 + 1;
        end;

        local string_sub_ret = string.sub(p33, v37 + 1, v35 - 2);
        table.insert(v36, string_sub_ret);
    end;

    return v36;
end;

local function Split(p39) -- Line: 170
    local v40 = 0;

    for i = 1, #p39 do
        local string_sub_ret = string.sub(p39, i, i);
        local v41;

        if string_sub_ret == "(" or (string_sub_ret == "{" or string_sub_ret == "[") then
            v40 = v40 + 1;
            v41 = i;
        elseif string_sub_ret == ")" or (string_sub_ret == "}" or string_sub_ret == "]") then
            v40 = v40 - 1;
            v41 = i;
        else
            if string_sub_ret == "," and v40 == 0 then
                return string.sub(p39, 1, i - 1), string.sub(p39, i + 1);
            end;

            v41 = i;
        end;
    end;

    return p39, "";
end;

local function Options(p42) -- Line: 185
    local v43 = {};

    for i, v, v2 in string.gmatch(p42, "([%a_][%w_]*)%s*=%s*NumberRange%.new%(%s*(%-?[%d%.]+)%s*,?%s*(%-?[%d%.]*)%s*%)") do
        local v44 = tonumber(v);
        local v45 = tonumber(v2) or v44;

        if v44 then
            v43[i] = NumberRange.new(math.min(v44, v45), (math.max(v44, v45)));
        end;
    end;

    for i, v in string.gmatch(p42, "([%a_][%w_]*)%s*=%s*(%-?[%d%.]+)%s*[,}]") do
        if v43[i] == nil then
            v43[i] = tonumber(v);
        end;
    end;

    return v43;
end;

local function ScenePaths(p46, p47) -- Line: 202
    -- upvalues: Names (copy)
    local v48 = 1;
    local v49 = {};

    while true do
        local _, v50 = string.find(p46, "[Ww]orkspace", v48);

        if not v50 then
            break;
        end;

        local v51 = Names(p46, v50 + 1);

        if v51[1] == p47 and #v51 > 1 then
            table.remove(v51, 1);
            table.insert(v49, v51);
        end;

        v48 = v50 + 1;
    end;

    return v49;
end;

local function Calls(p52, p53) -- Line: 219
    local v54;

    if string.find(p52, "Haki", 1, true) == nil then
        v54 = false;
    else
        v54 = string.find(p52, "%." .. p53 .. "%s*%(") ~= nil;
    end;

    return v54;
end;

local function Parse(p55, p56) -- Line: 223
    -- upvalues: Spans (copy), ScenePaths (copy), Split (copy), Options (copy)
    local v57 = {};

    for _, v in p55 do
        local v58 = tonumber(v.Frame);
        local Code = v.Code;

        if v58 and type(Code) == "string" then
            local v59;

            if string.find(Code, "Haki", 1, true) == nil then
                v59 = false;
            else
                v59 = string.find(Code, "%.Play%s*%(") ~= nil;
            end;

            if v59 then
                table.insert(v57, {
                    Kind = "Haki",
                    Frame = v58
                });
            end;

            local v60;

            if string.find(Code, "Haki", 1, true) == nil then
                v60 = false;
            else
                v60 = string.find(Code, "%.Release%s*%(") ~= nil;
            end;

            if v60 then
                table.insert(v57, {
                    Kind = "HakiOff",
                    Frame = v58
                });
            end;

            for _, v2 in Spans(Code, "vfx%.emit%s*%(") do
                for _, v3 in ScenePaths(v2, p56) do
                    table.insert(v57, {
                        Kind = "Emit",
                        Frame = v58,
                        Path = v3
                    });
                end;
            end;

            for _, v2 in Spans(Code, "%.Fling%s*%(") do
                local v61, v62 = Split(v2);
                local v63 = ScenePaths(v61, p56)[1];

                if v63 then
                    local v64 = {
                        Kind = "Fling",
                        Frame = v58,
                        Path = v63,
                        Options = Options(v62)
                    };
                    table.insert(v57, v64);
                end;
            end;
        end;
    end;

    return v57;
end;

local function Timeline(p65, p66, p67) -- Line: 253
    -- upvalues: script_Parent (copy), u2 (copy), HttpService (copy), Parse (copy)
    local Attribute = script_Parent:GetAttribute(p65);

    if type(Attribute) ~= "string" then
        Attribute = nil;
    end;

    local v68 = u2[p65];

    if v68 and v68.From == Attribute then
        return v68.Actions;
    end;

    local v69 = nil;
    local v70;

    if Attribute then
        local v71;
        v71, v70 = pcall(HttpService.JSONDecode, HttpService, Attribute);

        if v71 then
            if type(v70) ~= "table" then
                v70 = v69;
            end;
        else
            v70 = v69;
        end;
    else
        v70 = v69;
    end;

    local v72 = Parse(v70 or (p66 or {}), p67);
    u2[p65] = {
        From = Attribute,
        Actions = v72
    };

    return v72;
end;

local function Flinger() -- Line: 274
    -- upvalues: u4 (ref), script_Parent (copy)
    if u4 == nil then
        local RockFling = script_Parent:FindFirstChild("RockFling");
        local v73;

        if RockFling then
            v73 = require(RockFling);
        else
            v73 = false;
        end;

        u4 = v73;
    end;

    return u4 or nil;
end;

function v1.Effects(u74, p75) -- Line: 282
    -- upvalues: script_Parent (copy), Timeline (copy), Config (copy), LocalPlayer (copy), Shift (copy), VoidEmitter (copy), Haki (copy), Prepare (copy), u4 (ref), Shakes (copy), RunService (copy), u3 (copy), Solid (copy)
    local u76 = p75 or {};
    local Whiff = script_Parent:FindFirstChild("Whiff");
    local u77;

    if u74 then
        u77 = u74:FindFirstChild("HumanoidRootPart");
    else
        u77 = u74;
    end;

    if not (Whiff and u77) then
        return nil;
    end;

    local v78 = u76.From or (-1 / 0);
    local v79 = u76.To or (1 / 0);
    local Bind = u76.Bind;
    local u80 = u76.Level or 0;
    local u81 = u80 > 0;
    local v82 = {};

    for _, v in Timeline("Timeline", Config.Timeline, Config.Scene) do
        if v78 <= v.Frame and (v.Frame < v79 and (u80 < 2 or (v.Path and v.Path[1]) ~= "Follow")) then
            table.insert(v82, v);
        end;
    end;

    local u83 = u74 == LocalPlayer.Character;
    local u84 = {};
    local u85 = {};
    local u86 = {};
    local u87 = {};
    local u88;

    if u76.Dash then
        u88 = os.clock() - Config.DashStart / 60;
    else
        u88 = os.clock();
    end;

    local v89;

    if Config.DashStart < v79 then
        v89 = v78 < Config.End;
    else
        v89 = false;
    end;

    local u90 = nil;
    local u91 = nil;

    local function Live() -- Line: 311
        -- upvalues: u77 (copy), Bind (copy)
        local v92;

        if u77.Parent == nil then
            v92 = false;
        else
            v92 = not Bind or Bind.Parent ~= nil;
        end;

        return v92;
    end;

    local v93 = Whiff:FindFirstChild("meshes n beams");

    if v93 then
        v93 = v93:FindFirstChild("Rocka");
    end;

    if v89 and not u81 then
        for _, v in Config.Trails do
            local v94;

            if v93 then
                v94 = v93:FindFirstChild(v);
            else
                v94 = v93;
            end;

            local v95;

            if v94 then
                v95 = v94:FindFirstChildWhichIsA("Attachment");
            else
                v95 = v94;
            end;

            if v95 then
                local v96 = v94:FindFirstChildWhichIsA("Attachment");
                local v97 = v96 and v96:FindFirstChild("Lines");

                if v97 then
                    v97 = v97:FindFirstChildWhichIsA("BasePart");
                end;

                if v97 then
                    local Origin = Config.Origin;
                    local CFrame_new = CFrame.new;
                    local math_clamp_ret = math.clamp(Config.DashStart - Config.DashStart, 0, #Config.Path - 1);
                    local math_floor_ret = math.floor(math_clamp_ret);
                    local v98 = Config.Path[math_floor_ret + 1];
                    local v99 = Origin * CFrame_new(0, 0, -(v98 + (Config.Path[math.min(math_floor_ret + 2, #Config.Path)] - v98) * (math_clamp_ret - math_floor_ret)));
                    local v100 = v99:PointToObjectSpace(v95.WorldPosition);
                    local v101 = {
                        Source = v94,
                        Offset = CFrame.new(-v100.X, 0, -v100.Z) * v99:ToObjectSpace(v94.CFrame)
                    };
                    table.insert(u86, v101);
                end;
            end;
        end;
    end;

    local function Strip(p102) -- Line: 329
        -- upvalues: Config (ref), u80 (copy)
        local Rocka = p102:FindFirstChild("Rocka");

        for _, v in Config.Trails do
            local v103;

            if Rocka then
                v103 = Rocka:FindFirstChild(v);
            else
                v103 = Rocka;
            end;

            if v103 then
                v103:Destroy();
            end;
        end;

        if u80 >= 2 then
            for _, descendant in p102:GetDescendants() do
                if descendant.Name == "Rocka" or descendant:HasTag("RockBurst") then
                    descendant:Destroy();
                end;
            end;
        end;
    end;

    local function Place(p104, p105) -- Line: 346
        -- upvalues: Shift (ref), u77 (copy), Config (ref)
        if p104 then
            local v106 = u77;
            local v107 = v106.CFrame.LookVector * Vector3.new(1, 0, 1);
            local CFrame_lookAt_ret = CFrame.lookAt(v106.Position, v106.Position + (v107.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v107).Unit);
            local Origin = Config.Origin;
            local CFrame_new = CFrame.new;
            local math_clamp_ret = math.clamp(p105 - Config.DashStart, 0, #Config.Path - 1);
            local math_floor_ret = math.floor(math_clamp_ret);
            local v108 = Config.Path[math_floor_ret + 1];
            Shift(p104, CFrame_lookAt_ret * (Origin * CFrame_new(0, 0, -(v108 + (Config.Path[math.min(math_floor_ret + 2, #Config.Path)] - v108) * (math_clamp_ret - math_floor_ret)))):Inverse());
        end;
    end;

    local function Attach(p109, p110) -- Line: 352
        -- upvalues: u77 (copy), Shift (ref), u85 (copy)
        if p109 then
            local v111 = u77;
            local v112 = v111.CFrame.LookVector * Vector3.new(1, 0, 1);
            local v113 = CFrame.lookAt(v111.Position, v111.Position + (v112.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v112).Unit) * p110;
            Shift(p109, v113 * p109.CFrame:Inverse());
            local u114 = {
                Copy = p109,
                Offset = p110,
                Current = v113
            };

            local function Changed() -- Line: 357
                -- upvalues: u114 (copy)
                u114.Items = nil;
            end;

            p109.DescendantAdded:Connect(Changed);
            p109.DescendantRemoving:Connect(Changed);
            table.insert(u85, u114);
        end;
    end;

    local function Scatter(p115) -- Line: 366
        -- upvalues: u87 (copy), u77 (copy), VoidEmitter (ref)
        local Descendants = p115:GetDescendants();
        table.insert(Descendants, p115);

        for _, v in Descendants do
            local u116 = v:IsA("BasePart") and v:FindFirstChild("Position Attach");

            if u116 then
                local v117 = tonumber(u116:GetAttribute("EmitCount")) or 1;
                local math_floor_ret = math.floor(v117);
                local math_clamp_ret = math.clamp(math_floor_ret, 1, 20);
                local Attribute = u116:GetAttribute("Duration");
                local v118;

                if typeof(Attribute) == "NumberRange" then
                    v118 = Attribute.Max;
                else
                    v118 = type(Attribute) ~= "number" and 1 or Attribute;
                end;

                local u119 = v;

                for i = 1, math_clamp_ret - 1 do
                    table.insert(u87, task.delay(v118 * i / math_clamp_ret, function() -- Line: 378
                        -- upvalues: u119 (copy), u77 (ref), u116 (copy), VoidEmitter (ref)
                        if not (u119.Parent and u77.Parent) then
                            return;
                        end;

                        for _, child in u119:GetChildren() do
                            if child ~= u116 and child then
                                if child.Parent then
                                    local success, result = pcall(VoidEmitter.emit, child);

                                    if not success then
                                        warn("CutThroughFX emit failed:", result);
                                    end;
                                end;
                            end;
                        end;
                    end));
                    local _ = i;
                end;
            end;
        end;
    end;

    local function Run(p120) -- Line: 392
        -- upvalues: Haki (ref), u74 (copy), u77 (copy), Bind (copy), u76 (ref), u84 (copy), Prepare (ref), Whiff (copy), Strip (copy), Attach (copy), Config (ref), Shift (ref), u4 (ref), script_Parent (ref), u83 (copy), Shakes (ref), VoidEmitter (ref), u81 (copy), Scatter (copy)
        if p120.Kind == "HakiOff" then
            pcall(Haki.Release, u74);

            return;
        end;

        local v121;

        if u77.Parent == nil then
            v121 = false;
        else
            v121 = not Bind or Bind.Parent ~= nil;
        end;

        if not v121 then
            return;
        end;

        if p120.Kind == "Haki" then
            pcall(Haki.Play, u74);

            return;
        end;

        local Path = p120.Path;
        local v122 = Path[1];
        local v123;

        if v122 == "User" then
            v123 = u76.User and u76.User(Path);
        else
            v123 = u84[v122];

            if v123 == nil then
                v123 = Prepare(Whiff:FindFirstChild(v122), u74) or false;
                u84[v122] = v123;

                if v123 then
                    if v122 == "meshes n beams" then
                        Strip(v123);
                    end;

                    if v122 == "Follow" then
                        Attach(v123, Config.Follow);
                    else
                        local Frame = p120.Frame;

                        if v123 then
                            local v124 = u77;
                            local v125 = v124.CFrame.LookVector * Vector3.new(1, 0, 1);
                            local CFrame_lookAt_ret = CFrame.lookAt(v124.Position, v124.Position + (v125.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v125).Unit);
                            local Origin = Config.Origin;
                            local CFrame_new = CFrame.new;
                            local math_clamp_ret = math.clamp(Frame - Config.DashStart, 0, #Config.Path - 1);
                            local math_floor_ret = math.floor(math_clamp_ret);
                            local v126 = Config.Path[math_floor_ret + 1];
                            Shift(v123, CFrame_lookAt_ret * (Origin * CFrame_new(0, 0, -(v126 + (Config.Path[math.min(math_floor_ret + 2, #Config.Path)] - v126) * (math_clamp_ret - math_floor_ret)))):Inverse());
                        end;
                    end;
                end;
            end;

            if not v123 then
                return;
            end;

            for i = 2, #Path do
                if v123 then
                    v123 = v123:FindFirstChild(Path[i]);
                end;

                local _ = i;
            end;
        end;

        if not v123 then
            return;
        end;

        if p120.Kind == "Fling" then
            if u4 == nil then
                local RockFling = script_Parent:FindFirstChild("RockFling");
                local v127;

                if RockFling then
                    v127 = require(RockFling);
                else
                    v127 = false;
                end;

                u4 = v127;
            end;

            local v128 = u4 or nil;

            if v128 then
                pcall(v128.Fling, v123, p120.Options);
            end;
        elseif u83 or not Shakes(v123) then
            if v123 and v123.Parent then
                local success, result = pcall(VoidEmitter.emit, v123);

                if not success then
                    warn("CutThroughFX emit failed:", result);
                end;
            end;

            if v122 == "Follow" and not u81 then
                Scatter(v123);
            end;
        end;
    end;

    local function Drop(p129, p130, p131) -- Line: 446
        -- upvalues: Prepare (ref), u74 (copy), Config (ref), Shift (ref), VoidEmitter (ref)
        local v132 = Prepare(p129.Source, u74, true);
        local v133;

        if v132 then
            v133 = v132:FindFirstChildWhichIsA("Attachment");

            if v133 then
                v133 = v133:FindFirstChild("Lines");
            end;

            if v133 then
                v133 = v133:FindFirstChildWhichIsA("BasePart");
            end;
        else
            v133 = v132;
        end;

        if not v133 then
            if v132 then
                v132.Parent = workspace.Thrown;
            end;

            return;
        end;

        local Attribute = v133:GetAttribute("Scale_Start");
        local Attribute2 = v133:GetAttribute("Scale_End");

        if typeof(Attribute) == "number" and typeof(Attribute2) == "number" then
            local v134 = Attribute + (Attribute2 - Attribute) * math.clamp(p131 / Config.Path[#Config.Path], 0, 1);
            v133:SetAttribute("Scale_Start", v134);
            v133:SetAttribute("Scale_End", v134);
        end;

        v133:SetAttribute("FixedAmount", 1);
        v133:SetAttribute("Duration", 0.001);
        v133:SetAttribute("SyncPosition", false);
        v133:SetAttribute("Length", 0);
        Shift(v132, p130 * p129.Offset * v132.CFrame:Inverse());
        v132.Parent = workspace.Thrown;

        if v132 then
            if not v132.Parent then
                return;
            end;

            local success, result = pcall(VoidEmitter.emit, v132);

            if not success then
                warn("CutThroughFX emit failed:", result);
            end;
        end;
    end;

    if v89 then
        local math_max_ret = math.max(Config.TrailSpacing or 5, 0.5);
        local math_max_ret2 = math.max(Config.TrailScatter or 0, 0);
        local math_floor_ret = math.floor(Config.TrailCluster or 1);
        local math_max_ret3 = math.max(math_floor_ret, 1);
        local Random_new_ret = Random.new();
        local u135 = 0;
        local u136 = 0;
        local u137 = nil;
        u90 = RunService.Heartbeat:Connect(function() -- Line: 479
            -- upvalues: u88 (copy), u77 (copy), Config (ref), u90 (ref), u3 (ref), u74 (copy), u91 (ref), u85 (copy), Solid (ref), Shift (ref), u86 (copy), Bind (copy), u137 (ref), u136 (ref), u135 (ref), Random_new_ret (copy), math_max_ret2 (copy), math_max_ret3 (copy), Drop (copy), math_max_ret (copy)
            local v138 = (os.clock() - u88) * 60;

            if not u77.Parent or Config.End + 30 < v138 then
                u90:Disconnect();

                if u3[u74] == u91 then
                    u3[u74] = nil;
                end;

                return;
            end;

            local v139 = u77;
            local v140 = v139.CFrame.LookVector * Vector3.new(1, 0, 1);
            local CFrame_lookAt_ret = CFrame.lookAt(v139.Position, v139.Position + (v140.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v140).Unit);

            for _, v in u85 do
                if v.Copy.Parent then
                    local v141 = CFrame_lookAt_ret * v.Offset;
                    v.Items = v.Items or Solid(v.Copy);
                    Shift(v.Copy, v141 * v.Current:Inverse(), v.Items);
                    v.Current = v141;
                end;
            end;

            if #u86 > 0 and (Config.DashStart <= v138 and v138 < Config.End) then
                local v142;

                if u77.Parent == nil then
                    v142 = false;
                else
                    v142 = not Bind or Bind.Parent ~= nil;
                end;

                if v142 then
                    local Position = u77.Position;
                    local v143 = u137 or Position;
                    local Magnitude = ((Position - v143) * Vector3.new(1, 0, 1)).Magnitude;

                    while u136 <= u135 + Magnitude do
                        local v144;

                        if Magnitude > 0 then
                            v144 = v143:Lerp(Position, (u136 - u135) / Magnitude);
                        else
                            v144 = Position;
                        end;

                        local v145 = CFrame.lookAt(v144, v144 + CFrame_lookAt_ret.LookVector) * CFrame.new((Random_new_ret:NextNumber() - Random_new_ret:NextNumber()) * math_max_ret2, 0, 1.2);

                        for i = 1, Random_new_ret:NextInteger(1, math_max_ret3) do
                            local v146 = Random_new_ret:NextNumber(0, 6.283185307179586);
                            local v147 = Random_new_ret:NextNumber(0, 1.2);
                            Drop(u86[Random_new_ret:NextInteger(1, #u86)], v145 * CFrame.new(math.cos(v146) * v147, 0, math.sin(v146) * v147), u136);
                            local _ = i;
                        end;

                        u136 = u136 + math_max_ret * Random_new_ret:NextNumber(0.6, 1.4);
                    end;

                    u135 = u135 + Magnitude;
                    u137 = Position;
                end;
            end;
        end);
    end;

    for _, v in v82 do
        local task_delay = task.delay;
        local v148 = v.Frame / 60 - (os.clock() - u88);
        local math_max_ret = math.max(v148, 0);
        table.insert(u87, task_delay(math_max_ret, Run, v));
    end;

    u91 = function() -- Line: 521
        -- upvalues: u90 (ref), u87 (copy), u85 (copy), VoidEmitter (ref), u84 (copy), u3 (ref), u74 (copy), u91 (ref)
        if u90 then
            u90:Disconnect();
        end;

        for _, v in u87 do
            pcall(task.cancel, v);
        end;

        for _, v in u85 do
            pcall(VoidEmitter.disable, v.Copy);
            v.Copy:Destroy();
        end;

        table.clear(u85);

        if u84.Follow then
            u84.Follow:Destroy();
        end;

        if u3[u74] == u91 then
            u3[u74] = nil;
        end;
    end;

    if v89 or u3[u74] == nil then
        u3[u74] = u91;
    end;

    return u91;
end;

function v1.Cancel(p149) -- Line: 546
    -- upvalues: u3 (copy)
    local v150 = u3[p149];

    if v150 then
        v150();
    end;
end;

return v1;