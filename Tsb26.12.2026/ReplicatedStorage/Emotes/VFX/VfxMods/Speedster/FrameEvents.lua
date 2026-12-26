-- ModuleScript: FrameEvents
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Speedster/FrameEvents

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local v1 = {
    frame_events = {},
    fov_keyframes = {},
    fov_eases = {},
    brightness_keyframes = {},
    image_keyframes = {
        imagelabel = {
            ImageTransparency = {}
        }
    }
};

local function add_cleanup_task(p2: table?, p3: any) -- Line: 61
    if not (p2 and p3) then
        return p3;
    end;

    local cleanup_tasks = p2.cleanup_tasks;

    if cleanup_tasks then
        table.insert(cleanup_tasks, p3);
    end;

    return p3;
end;

local function remove_cleanup_task(p4: table?, p5: any) -- Line: 70
    if p4 then
        p4 = p4.cleanup_tasks;
    end;

    if not p4 then
        return;
    end;

    local table_find_ret = table.find(p4, p5);

    if table_find_ret then
        table.remove(p4, table_find_ret);
    end;
end;

local function delay_task(u6: table?, p7: number, u8: function) -- Line: 79
    local u9 = nil;
    u9 = task.delay(p7, function() -- Line: 81
        -- upvalues: u6 (copy), u9 (ref), u8 (copy)
        local v10 = u6;

        if v10 then
            v10 = v10.cleanup_tasks;
        end;

        local v11 = v10 and table.find(v10, u9);

        if v11 then
            table.remove(v10, v11);
        end;

        u8();
    end);
    local v12 = u9;
    local v13 = u6 and v12 and u6.cleanup_tasks;

    if v13 then
        table.insert(v13, v12);
    end;

    return u9;
end;

local function _(p14: number, u15: userdata?, u16: table?) -- Line: 89
    if not u15 then
        return;
    end;

    local function u17() -- Line: 91
        -- upvalues: u15 (copy)
        if u15.Parent then
            u15:Destroy();
        end;
    end;

    local u18 = nil;
    u18 = task.delay(p14, function() -- Line: 81
        -- upvalues: u16 (copy), u18 (ref), u17 (copy)
        local v19 = u16;

        if v19 then
            v19 = v19.cleanup_tasks;
        end;

        local v20 = v19 and table.find(v19, u18);

        if v20 then
            table.remove(v19, v20);
        end;

        u17();
    end);
    local v21 = u18;
    local v22 = u16 and (v21 and u16.cleanup_tasks);

    if v22 then
        table.insert(v22, v21);
    end;
end;

local function _(p23: number, u24: userdata?, u25: table?) -- Line: 98
    if not u24 then
        return;
    end;

    local function u26() -- Line: 100
        -- upvalues: u24 (copy)
        if u24.Connected then
            u24:Disconnect();
        end;
    end;

    local u27 = nil;
    u27 = task.delay(p23, function() -- Line: 81
        -- upvalues: u25 (copy), u27 (ref), u26 (copy)
        local v28 = u25;

        if v28 then
            v28 = v28.cleanup_tasks;
        end;

        local v29 = v28 and table.find(v28, u27);

        if v29 then
            table.remove(v28, v29);
        end;

        u26();
    end);
    local v30 = u27;
    local v31 = u25 and (v30 and u25.cleanup_tasks);

    if v31 then
        table.insert(v31, v30);
    end;
end;

local function repeat_delayed(u32: table, p33: number, p34: number, u35: function) -- Line: 107
    for i = 0, p33 - 1 do
        local function u36() -- Line: 109
            -- upvalues: u32 (copy), u35 (copy)
            local run_context = u32.run_context;

            if not run_context or run_context.running then
                u35();
            end;
        end;

        local u37 = nil;
        u37 = task.delay(i * p34, function() -- Line: 81
            -- upvalues: u32 (copy), u37 (ref), u36 (copy)
            local v38 = u32;

            if v38 then
                v38 = v38.cleanup_tasks;
            end;

            local v39 = v38 and table.find(v38, u37);

            if v39 then
                table.remove(v38, v39);
            end;

            u36();
        end);
        local v40 = u37;
        local v41 = u32 and v40 and u32.cleanup_tasks;

        if v41 then
            table.insert(v41, v40);
        end;

        local _ = i;
    end;
end;

local u42 = nil;

local function get_vfx_util() -- Line: 119
    -- upvalues: u42 (ref)
    if not u42 then
        u42 = require(script.Parent.VFXUtil);
    end;

    return u42;
end;

local function is_cutscene_active(p43: table) -- Line: 126
    local run_context = p43.run_context;

    return not run_context or run_context.running;
end;

local function track_cleanup_object(u44: table, u45: any) -- Line: 131
    if typeof(u45) ~= "Instance" then
        return;
    end;

    local cleanup_objects = u44.cleanup_objects;

    if cleanup_objects then
        table.insert(cleanup_objects, u45);
    end;

    if not u45 then
        return;
    end;

    local function u46() -- Line: 91
        -- upvalues: u45 (copy)
        if u45.Parent then
            u45:Destroy();
        end;
    end;

    local u47 = nil;
    u47 = task.delay(15, function() -- Line: 81
        -- upvalues: u44 (copy), u47 (ref), u46 (copy)
        local v48 = u44;

        if v48 then
            v48 = v48.cleanup_tasks;
        end;

        local v49 = v48 and table.find(v48, u47);

        if v49 then
            table.remove(v48, v49);
        end;

        u46();
    end);
    local v50 = u47;
    local v51 = u44 and (v50 and u44.cleanup_tasks);

    if v51 then
        table.insert(v51, v50);
    end;
end;

local function color_correction(u52: table, p53: any) -- Line: 141
    -- upvalues: u42 (ref)
    local run_context = u52.run_context;

    if run_context and not run_context.running or u52.isme == false then
        return;
    end;

    p53.cleanup_tasks = u52.cleanup_tasks;

    if not u42 then
        u42 = require(script.Parent.VFXUtil);
    end;

    local u54 = u42.ColorCorrection(p53);

    if typeof(u54) ~= "Instance" then
        return;
    end;

    local cleanup_objects = u52.cleanup_objects;

    if cleanup_objects then
        table.insert(cleanup_objects, u54);
    end;

    if not u54 then
        return;
    end;

    local function u55() -- Line: 91
        -- upvalues: u54 (copy)
        if u54.Parent then
            u54:Destroy();
        end;
    end;

    local u56 = nil;
    u56 = task.delay(15, function() -- Line: 81
        -- upvalues: u52 (copy), u56 (ref), u55 (copy)
        local v57 = u52;

        if v57 then
            v57 = v57.cleanup_tasks;
        end;

        local v58 = v57 and table.find(v57, u56);

        if v58 then
            table.remove(v57, v58);
        end;

        u55();
    end);
    local v59 = u56;
    local v60 = u52 and (v59 and u52.cleanup_tasks);

    if v60 then
        table.insert(v60, v59);
    end;
end;

local function screen_pulse(u61: table, p62: any) -- Line: 147
    -- upvalues: u42 (ref)
    local run_context = u61.run_context;

    if run_context and not run_context.running or u61.isme == false then
        return;
    end;

    p62.cleanup_tasks = u61.cleanup_tasks;

    if not u42 then
        u42 = require(script.Parent.VFXUtil);
    end;

    local u63 = u42.ScreenPulse(p62);

    if typeof(u63) ~= "Instance" then
        return;
    end;

    local cleanup_objects = u61.cleanup_objects;

    if cleanup_objects then
        table.insert(cleanup_objects, u63);
    end;

    if not u63 then
        return;
    end;

    local function u64() -- Line: 91
        -- upvalues: u63 (copy)
        if u63.Parent then
            u63:Destroy();
        end;
    end;

    local u65 = nil;
    u65 = task.delay(15, function() -- Line: 81
        -- upvalues: u61 (copy), u65 (ref), u64 (copy)
        local v66 = u61;

        if v66 then
            v66 = v66.cleanup_tasks;
        end;

        local v67 = v66 and table.find(v66, u65);

        if v67 then
            table.remove(v66, v67);
        end;

        u64();
    end);
    local v68 = u65;
    local v69 = u61 and (v68 and u61.cleanup_tasks);

    if v69 then
        table.insert(v69, v68);
    end;
end;

local function get_number_attribute(p70: userdata, p71: string, p72: number) -- Line: 153
    local Attribute = p70:GetAttribute(p71);

    if typeof(Attribute) == "number" then
        return Attribute;
    end;

    return p72;
end;

local function get_effect_duration(p73: userdata, p74: number) -- Line: 158
    local Attribute = p73:GetAttribute("EffectDuration");

    if typeof(Attribute) == "NumberRange" then
        return math.max(Attribute.Min, Attribute.Max);
    end;

    local Attribute2 = p73:GetAttribute("Duration");

    if typeof(Attribute2) == "number" then
        p74 = Attribute2;
    end;

    local Attribute3 = p73:GetAttribute("EmitDuration");

    if typeof(Attribute3) == "number" then
        return Attribute3;
    end;

    return p74;
end;

local function collect_emit_refs(p75: table, p76: any) -- Line: 167
    -- upvalues: collect_emit_refs (copy)
    if typeof(p76) == "Instance" then
        table.insert(p75, p76);

        return;
    end;

    if type(p76) == "table" then
        for _, v in pairs(p76) do
            collect_emit_refs(p75, v);
        end;
    end;
end;

local function collect_emit_targets(p77: table, p78: userdata) -- Line: 177
    if p78:IsA("ParticleEmitter") or (p78:IsA("Beam") or p78:IsA("Trail")) then
        table.insert(p77, p78);
    end;

    for _, descendant in ipairs(p78:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
            table.insert(p77, descendant);
        end;
    end;
end;

local function direct_emit_target(u79: table, u80: userdata) -- Line: 189
    local Attribute = u80:GetAttribute("EmitDelay");
    local v81 = typeof(Attribute) ~= "number" and 0 or Attribute;

    local function u103() -- Line: 191
        -- upvalues: u80 (copy), u79 (copy)
        if not u80.Parent then
            return;
        end;

        if u80:IsA("ParticleEmitter") then
            if u80.Enabled then
                u80.Enabled = false;
            end;

            local v82 = tonumber(u80.Name) or 1;
            local Attribute2 = u80:GetAttribute("EmitCount");

            if typeof(Attribute2) ~= "number" then
                Attribute2 = v82;
            end;

            local v83 = u80;
            local Attribute3 = v83:GetAttribute("EffectDuration");
            local v84;

            if typeof(Attribute3) == "NumberRange" then
                v84 = math.max(Attribute3.Min, Attribute3.Max);
            else
                local Attribute4 = v83:GetAttribute("Duration");
                local v85 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
                v84 = v83:GetAttribute("EmitDuration");

                if typeof(v84) ~= "number" then
                    v84 = v85;
                end;
            end;

            if v84 > 0 then
                u80.Enabled = true;
            end;

            if Attribute2 > 0 then
                u80:Emit(Attribute2);
            end;

            if v84 > 0 then
                local u86 = u79;

                local function u87() -- Line: 208
                    -- upvalues: u80 (ref)
                    if u80.Parent then
                        u80.Enabled = false;
                    end;
                end;

                local u88 = nil;
                u88 = task.delay(v84, function() -- Line: 81
                    -- upvalues: u86 (copy), u88 (ref), u87 (copy)
                    local v89 = u86;

                    if v89 then
                        v89 = v89.cleanup_tasks;
                    end;

                    local v90 = v89 and table.find(v89, u88);

                    if v90 then
                        table.remove(v89, v90);
                    end;

                    u87();
                end);
                local v91 = u88;
                local v92 = u86 and (v91 and u86.cleanup_tasks);

                if v92 then
                    table.insert(v92, v91);
                end;
            end;
        elseif u80:IsA("Beam") or u80:IsA("Trail") then
            local v93 = u80;
            local Attribute2 = v93:GetAttribute("EffectDuration");
            local v94;

            if typeof(Attribute2) == "NumberRange" then
                v94 = math.max(Attribute2.Min, Attribute2.Max);
            else
                local Attribute3 = v93:GetAttribute("Duration");
                local v95 = typeof(Attribute3) ~= "number" and 1 or Attribute3;
                v94 = v93:GetAttribute("EmitDuration");

                if typeof(v94) ~= "number" then
                    v94 = v95;
                end;
            end;

            u80.Enabled = true;
            local u96 = u79;

            local function u97() -- Line: 217
                -- upvalues: u80 (ref)
                if u80.Parent then
                    u80.Enabled = false;
                end;
            end;

            local u98 = nil;
            u98 = task.delay(v94, function() -- Line: 81
                -- upvalues: u96 (copy), u98 (ref), u97 (copy)
                local v99 = u96;

                if v99 then
                    v99 = v99.cleanup_tasks;
                end;

                local v100 = v99 and table.find(v99, u98);

                if v100 then
                    table.remove(v99, v100);
                end;

                u97();
            end);
            local v101 = u98;
            local v102 = u96 and (v101 and u96.cleanup_tasks);

            if v102 then
                table.insert(v102, v101);
            end;
        end;
    end;

    local u104 = nil;
    u104 = task.delay(v81, function() -- Line: 81
        -- upvalues: u79 (copy), u104 (ref), u103 (copy)
        local v105 = u79;

        if v105 then
            v105 = v105.cleanup_tasks;
        end;

        local v106 = v105 and table.find(v105, u104);

        if v106 then
            table.remove(v105, v106);
        end;

        u103();
    end);
    local v107 = u104;
    local v108 = u79 and (v107 and u79.cleanup_tasks);

    if v108 then
        table.insert(v108, v107);
    end;
end;

local function emit_vfx(u109: table, ...) -- Line: 226
    -- upvalues: collect_emit_refs (copy), collect_emit_targets (copy)
    local v110 = {};

    for i = 1, select("#", ...) do
        collect_emit_refs(v110, select(i, ...));
        local _ = i;
    end;

    if #v110 == 0 then
        return;
    end;

    local v111 = {};

    for _, v in ipairs(v110) do
        collect_emit_targets(v111, v);
    end;

    if #v111 > 0 then
        for _, v in ipairs(v111) do
            local Attribute = v:GetAttribute("EmitDelay");
            local v112 = typeof(Attribute) ~= "number" and 0 or Attribute;

            local function u134() -- Line: 191
                -- upvalues: v (copy), u109 (copy)
                if not v.Parent then
                    return;
                end;

                if v:IsA("ParticleEmitter") then
                    if v.Enabled then
                        v.Enabled = false;
                    end;

                    local v113 = tonumber(v.Name) or 1;
                    local Attribute2 = v:GetAttribute("EmitCount");

                    if typeof(Attribute2) ~= "number" then
                        Attribute2 = v113;
                    end;

                    local v114 = v;
                    local Attribute3 = v114:GetAttribute("EffectDuration");
                    local v115;

                    if typeof(Attribute3) == "NumberRange" then
                        v115 = math.max(Attribute3.Min, Attribute3.Max);
                    else
                        local Attribute4 = v114:GetAttribute("Duration");
                        local v116 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
                        v115 = v114:GetAttribute("EmitDuration");

                        if typeof(v115) ~= "number" then
                            v115 = v116;
                        end;
                    end;

                    if v115 > 0 then
                        v.Enabled = true;
                    end;

                    if Attribute2 > 0 then
                        v:Emit(Attribute2);
                    end;

                    if v115 > 0 then
                        local u117 = u109;

                        local function u118() -- Line: 208
                            -- upvalues: v (ref)
                            if v.Parent then
                                v.Enabled = false;
                            end;
                        end;

                        local u119 = nil;
                        u119 = task.delay(v115, function() -- Line: 81
                            -- upvalues: u117 (copy), u119 (ref), u118 (copy)
                            local v120 = u117;

                            if v120 then
                                v120 = v120.cleanup_tasks;
                            end;

                            local v121 = v120 and table.find(v120, u119);

                            if v121 then
                                table.remove(v120, v121);
                            end;

                            u118();
                        end);
                        local v122 = u119;
                        local v123 = u117 and (v122 and u117.cleanup_tasks);

                        if v123 then
                            table.insert(v123, v122);
                        end;
                    end;
                elseif v:IsA("Beam") or v:IsA("Trail") then
                    local v124 = v;
                    local Attribute2 = v124:GetAttribute("EffectDuration");
                    local v125;

                    if typeof(Attribute2) == "NumberRange" then
                        v125 = math.max(Attribute2.Min, Attribute2.Max);
                    else
                        local Attribute3 = v124:GetAttribute("Duration");
                        local v126 = typeof(Attribute3) ~= "number" and 1 or Attribute3;
                        v125 = v124:GetAttribute("EmitDuration");

                        if typeof(v125) ~= "number" then
                            v125 = v126;
                        end;
                    end;

                    v.Enabled = true;
                    local u127 = u109;

                    local function u128() -- Line: 217
                        -- upvalues: v (ref)
                        if v.Parent then
                            v.Enabled = false;
                        end;
                    end;

                    local u129 = nil;
                    u129 = task.delay(v125, function() -- Line: 81
                        -- upvalues: u127 (copy), u129 (ref), u128 (copy)
                        local v130 = u127;

                        if v130 then
                            v130 = v130.cleanup_tasks;
                        end;

                        local v131 = v130 and table.find(v130, u129);

                        if v131 then
                            table.remove(v130, v131);
                        end;

                        u128();
                    end);
                    local v132 = u129;
                    local v133 = u127 and (v132 and u127.cleanup_tasks);

                    if v133 then
                        table.insert(v133, v132);
                    end;
                end;
            end;

            local u135 = nil;
            u135 = task.delay(v112, function() -- Line: 81
                -- upvalues: u109 (copy), u135 (ref), u134 (copy)
                local v136 = u109;

                if v136 then
                    v136 = v136.cleanup_tasks;
                end;

                local v137 = v136 and table.find(v136, u135);

                if v137 then
                    table.remove(v136, v137);
                end;

                u134();
            end);
            local v138 = u135;
            local v139 = u109 and v138 and u109.cleanup_tasks;

            if v139 then
                table.insert(v139, v138);
            end;
        end;

        return;
    end;

    local l_shared = shared;

    if l_shared.vfx and l_shared.vfx.emit then
        l_shared.vfx.emit(table.unpack(v110));
    end;
end;

local function get_character_vfx(p140: table) -- Line: 252
    return p140.character_vfx or p140.characterVFX;
end;

local function emit_limb_effects(p141: table, p142: table) -- Line: 256
    -- upvalues: emit_vfx (copy)
    local v143 = p141.character_vfx or p141.characterVFX;

    if not v143 then
        return;
    end;

    local v144 = {};

    for _, v in ipairs(p142) do
        local v145 = v143[v];

        if v145 then
            for _, v2 in ipairs(v145.all) do
                table.insert(v144, v2);
            end;
        end;
    end;

    emit_vfx(p141, table.unpack(v144));
end;

local function emit_named_limb_effects(p146: table, p147: string, p148: table) -- Line: 272
    -- upvalues: emit_vfx (copy)
    local v149 = p146.character_vfx or p146.characterVFX;

    if v149 then
        v149 = v149[p147];
    end;

    if not v149 then
        return;
    end;

    local v150 = {};
    local v151 = {};

    for _, v in ipairs(p148) do
        local v152 = v149.byName[v];

        if v152 then
            for _, v2 in ipairs(v152) do
                if not v150[v2] then
                    v150[v2] = true;
                    table.insert(v151, v2);
                end;
            end;
        end;
    end;

    emit_vfx(p146, table.unpack(v151));
end;

local function set_model_visible(p153: userdata?, p154: boolean) -- Line: 293
    if not p153 then
        return;
    end;

    for _, descendant in ipairs(p153:GetDescendants()) do
        if descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture")) then
            if p154 then
                local Attribute = descendant:GetAttribute("CutsceneOriginalTransparency");
                descendant.Transparency = typeof(Attribute) ~= "number" and 0 or Attribute;
            else
                if descendant:GetAttribute("CutsceneOriginalTransparency") == nil then
                    descendant:SetAttribute("CutsceneOriginalTransparency", descendant.Transparency);
                end;

                descendant.Transparency = 1;
            end;
        end;
    end;
end;

local function play_mask_spawn(p155: table) -- Line: 311
    -- upvalues: set_model_visible (copy)
    set_model_visible(p155.mask, true);
end;

v1.frame_events = {
    [0] = function(u156: table) -- Line: 316
        -- upvalues: emit_vfx (copy), emit_named_limb_effects (copy), u42 (ref)
        local vfx = u156.vfx;
        local camera_rig = u156.camera_rig;

        if camera_rig then
            camera_rig = camera_rig:FindFirstChild("Camera");
        end;

        task.spawn(function() -- Line: 321
            -- upvalues: vfx (copy), u156 (copy)
            local v157 = tick();

            while tick() - v157 < 5 do
                task.wait(0.1);

                if vfx.Parent then
                    vfx:PivotTo(u156.character.HumanoidRootPart:GetPivot() * CFrame.Angles(0, 3.141592653589793, 0));
                end;
            end;
        end);
        emit_vfx(u156, vfx.Handler.calm);

        if camera_rig then
            emit_vfx(u156, camera_rig:FindFirstChild("blackstart"));
        end;

        emit_named_limb_effects(u156, "Head", { "eye" });
        local v158 = {
            fadeOut = 7,
            easingStyle = "Smoother",
            easingDirection = "Out",
            brightness = 0,
            contrast = 0.4,
            saturation = -0.8,
            tint = Color3.fromRGB(255, 255, 255)
        };
        local run_context = u156.run_context;

        if not run_context or run_context.running then
            if u156.isme == false then
                return;
            end;

            v158.cleanup_tasks = u156.cleanup_tasks;

            if not u42 then
                u42 = require(script.Parent.VFXUtil);
            end;

            local u159 = u42.ColorCorrection(v158);

            if typeof(u159) ~= "Instance" then
                return;
            end;

            local cleanup_objects = u156.cleanup_objects;

            if cleanup_objects then
                table.insert(cleanup_objects, u159);
            end;

            if not u159 then
                return;
            end;

            local function u160() -- Line: 91
                -- upvalues: u159 (copy)
                if u159.Parent then
                    u159:Destroy();
                end;
            end;

            local u161 = nil;
            u161 = task.delay(15, function() -- Line: 81
                -- upvalues: u156 (copy), u161 (ref), u160 (copy)
                local v162 = u156;

                if v162 then
                    v162 = v162.cleanup_tasks;
                end;

                local v163 = v162 and table.find(v162, u161);

                if v163 then
                    table.remove(v162, v163);
                end;

                u160();
            end);
            local v164 = u161;
            local v165 = u156 and (v164 and u156.cleanup_tasks);

            if v165 then
                table.insert(v165, v164);
            end;
        end;
    end,

    [173] = function(p166: table) -- Line: 348
        -- upvalues: emit_vfx (copy)
        emit_vfx(p166, p166.vfx.Handler.aura);
    end,

    [215] = function(u167: table) -- Line: 353
        -- upvalues: repeat_delayed (copy), u42 (ref)
        repeat_delayed(u167, 10, 0.3, function() -- Line: 356
            -- upvalues: u167 (copy), u42 (ref)
            local u168 = u167;
            local v169 = {
                fadeOut = 1,
                easingStyle = "Smoother",
                easingDirection = "Out",
                brightness = 0.2,
                contrast = 0.3,
                saturation = 0,
                tint = Color3.fromRGB(255, 255, 255)
            };
            local run_context = u168.run_context;

            if not run_context or run_context.running then
                if u168.isme == false then
                    return;
                end;

                v169.cleanup_tasks = u168.cleanup_tasks;

                if not u42 then
                    u42 = require(script.Parent.VFXUtil);
                end;

                local u170 = u42.ColorCorrection(v169);

                if typeof(u170) ~= "Instance" then
                    return;
                end;

                local cleanup_objects = u168.cleanup_objects;

                if cleanup_objects then
                    table.insert(cleanup_objects, u170);
                end;

                if not u170 then
                    return;
                end;

                local function u171() -- Line: 91
                    -- upvalues: u170 (copy)
                    if u170.Parent then
                        u170:Destroy();
                    end;
                end;

                local u172 = nil;
                u172 = task.delay(15, function() -- Line: 81
                    -- upvalues: u168 (copy), u172 (ref), u171 (copy)
                    local v173 = u168;

                    if v173 then
                        v173 = v173.cleanup_tasks;
                    end;

                    local v174 = v173 and table.find(v173, u172);

                    if v174 then
                        table.remove(v173, v174);
                    end;

                    u171();
                end);
                local v175 = u172;
                local v176 = u168 and (v175 and u168.cleanup_tasks);

                if v176 then
                    table.insert(v176, v175);
                end;
            end;
        end);
    end,

    [313] = function(u177: table) -- Line: 369
        -- upvalues: u42 (ref)
        local v178 = {
            fadeOut = 3,
            brightness = -1,
            saturation = -0.2,
            contrast = 25,
            tint = Color3.fromRGB(255, 0, 0)
        };
        local run_context = u177.run_context;

        if not run_context or run_context.running then
            if u177.isme == false then
                return;
            end;

            v178.cleanup_tasks = u177.cleanup_tasks;

            if not u42 then
                u42 = require(script.Parent.VFXUtil);
            end;

            local u179 = u42.ColorCorrection(v178);

            if typeof(u179) ~= "Instance" then
                return;
            end;

            local cleanup_objects = u177.cleanup_objects;

            if cleanup_objects then
                table.insert(cleanup_objects, u179);
            end;

            if not u179 then
                return;
            end;

            local function u180() -- Line: 91
                -- upvalues: u179 (copy)
                if u179.Parent then
                    u179:Destroy();
                end;
            end;

            local u181 = nil;
            u181 = task.delay(15, function() -- Line: 81
                -- upvalues: u177 (copy), u181 (ref), u180 (copy)
                local v182 = u177;

                if v182 then
                    v182 = v182.cleanup_tasks;
                end;

                local v183 = v182 and table.find(v182, u181);

                if v183 then
                    table.remove(v182, v183);
                end;

                u180();
            end);
            local v184 = u181;
            local v185 = u177 and (v184 and u177.cleanup_tasks);

            if v185 then
                table.insert(v185, v184);
            end;
        end;
    end,

    [316] = function(p186: table) -- Line: 379
        -- upvalues: emit_vfx (copy)
        emit_vfx(p186, p186.vfx.Handler.red);
    end,

    [326] = function(p187: table) -- Line: 384
        -- upvalues: emit_limb_effects (copy), emit_named_limb_effects (copy)
        emit_limb_effects(p187, { "Left Leg", "Right Arm", "Right Leg", "Torso", "Left Arm" });
        emit_named_limb_effects(p187, "Head", { "blackspec", "blackfire", "wave2", "wave", "static", "splat", "specs", "spec", "smoke", "redfire", "lighting", "glow", "fire", "eyeflare" });
    end,

    [357] = function(u188: table) -- Line: 404
        -- upvalues: repeat_delayed (copy), u42 (ref)
        repeat_delayed(u188, 10, 0.5, function() -- Line: 407
            -- upvalues: u188 (copy), u42 (ref)
            local u189 = u188;
            local v190 = {
                fadeOut = 1,
                easingStyle = "Smoother",
                easingDirection = "Out",
                brightness = 0.2,
                contrast = 0.7,
                saturation = 0,
                tint = Color3.fromRGB(255, 195, 195)
            };
            local run_context = u189.run_context;

            if not run_context or run_context.running then
                if u189.isme == false then
                    return;
                end;

                v190.cleanup_tasks = u189.cleanup_tasks;

                if not u42 then
                    u42 = require(script.Parent.VFXUtil);
                end;

                local u191 = u42.ColorCorrection(v190);

                if typeof(u191) ~= "Instance" then
                    return;
                end;

                local cleanup_objects = u189.cleanup_objects;

                if cleanup_objects then
                    table.insert(cleanup_objects, u191);
                end;

                if not u191 then
                    return;
                end;

                local function u192() -- Line: 91
                    -- upvalues: u191 (copy)
                    if u191.Parent then
                        u191:Destroy();
                    end;
                end;

                local u193 = nil;
                u193 = task.delay(15, function() -- Line: 81
                    -- upvalues: u189 (copy), u193 (ref), u192 (copy)
                    local v194 = u189;

                    if v194 then
                        v194 = v194.cleanup_tasks;
                    end;

                    local v195 = v194 and table.find(v194, u193);

                    if v195 then
                        table.remove(v194, v195);
                    end;

                    u192();
                end);
                local v196 = u193;
                local v197 = u189 and (v196 and u189.cleanup_tasks);

                if v197 then
                    table.insert(v197, v196);
                end;
            end;
        end);
    end,

    [576] = function(p198: table) -- Line: 420
        -- upvalues: set_model_visible (copy)
        set_model_visible(p198.mask, true);
    end,

    [703] = function(p199: table) -- Line: 424
        -- upvalues: emit_vfx (copy)
        emit_vfx(p199, p199.vfx.Handler.b0);
    end,

    [742] = function(u200: table) -- Line: 429
        -- upvalues: u42 (ref)
        local v201 = {
            fadeIn = 0.1,
            fadeOut = 2,
            pulseTransparency = 0.5,
            delayTime = 0.1,
            pulseColor = Color3.fromRGB(255, 43, 43)
        };
        local run_context = u200.run_context;

        if not run_context or run_context.running then
            if u200.isme == false then
                return;
            end;

            v201.cleanup_tasks = u200.cleanup_tasks;

            if not u42 then
                u42 = require(script.Parent.VFXUtil);
            end;

            local u202 = u42.ScreenPulse(v201);

            if typeof(u202) ~= "Instance" then
                return;
            end;

            local cleanup_objects = u200.cleanup_objects;

            if cleanup_objects then
                table.insert(cleanup_objects, u202);
            end;

            if not u202 then
                return;
            end;

            local function u203() -- Line: 91
                -- upvalues: u202 (copy)
                if u202.Parent then
                    u202:Destroy();
                end;
            end;

            local u204 = nil;
            u204 = task.delay(15, function() -- Line: 81
                -- upvalues: u200 (copy), u204 (ref), u203 (copy)
                local v205 = u200;

                if v205 then
                    v205 = v205.cleanup_tasks;
                end;

                local v206 = v205 and table.find(v205, u204);

                if v206 then
                    table.remove(v205, v206);
                end;

                u203();
            end);
            local v207 = u204;
            local v208 = u200 and (v207 and u200.cleanup_tasks);

            if v208 then
                table.insert(v208, v207);
            end;
        end;
    end
};
v1.fov_keyframes = {
    [0] = 30,
    [63] = 70,
    [122] = 70,
    [203] = 50,
    [310] = 50,
    [332] = 70,
    [421] = 70,
    [493] = 40,
    [579] = 70,
    [597] = 70,
    [627] = 40,
    [704] = 40,
    [741] = 70
};
v1.fov_eases = {
    [0] = {
        Type = "Circ",
        Direction = "Out"
    },
    [122] = {
        Type = "Cubic",
        Direction = "InOut"
    },
    [421] = {
        Type = "Quad",
        Direction = "InOut"
    },
    [493] = {
        Type = "Constant"
    },
    [597] = {
        Type = "Circ",
        Direction = "Out"
    },
    [704] = {
        Type = "Back",
        Direction = "In"
    },
    [741] = {
        Type = "Back",
        Direction = "Out"
    }
};
v1.image_keyframes.imagelabel.ImageTransparency = {
    [0] = 1,
    [12] = 0.19,
    [90] = 0.19,
    [898] = 0.19,
    [987] = 1
};
v1.brightness_keyframes = {
    [0] = 0,
    [835] = 0,
    [849] = -1,
    [891] = 0
};

return v1;