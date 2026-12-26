-- ModuleScript: Particles
-- Path: ReplicatedStorage/Resources/CosmicUtils/Part_Icles/Particles

-- Decompiled with Potassium's decompiler.

local u1 = {};

local function alive(p2) -- Line: 3
    local v3 = p2 and p2.Parent and p2:IsDescendantOf(game);

    return v3;
end;

local function delay_for(u4, p5, u6) -- Line: 7
    task.delay(p5 or 0.001, function() -- Line: 8
        -- upvalues: u4 (copy), u6 (copy)
        local v7 = u4;
        local v8 = v7 and v7.Parent and v7:IsDescendantOf(game);

        if v8 then
            u6();
        end;
    end);
end;

local function emit_one(u9) -- Line: 15
    if u9:IsA("ParticleEmitter") and u9:GetAttribute("EmitCount") then
        local Attribute = u9:GetAttribute("EmitDelay");

        local function u10() -- Line: 17
            -- upvalues: u9 (copy)
            u9:Emit(u9:GetAttribute("EmitCount"));
        end;

        task.delay(Attribute or 0.001, function() -- Line: 8
            -- upvalues: u9 (copy), u10 (copy)
            local v11 = u9;
            local v12 = v11 and v11.Parent and v11:IsDescendantOf(game);

            if v12 then
                u10();
            end;
        end);
    end;
end;

local function enable_for_duration(u13) -- Line: 23
    local Attribute = u13:GetAttribute("EmitDuration");

    if Attribute then
        local Attribute2 = u13:GetAttribute("EmitDelay");

        local function u16() -- Line: 26
            -- upvalues: u13 (copy), Attribute (copy)
            u13.Enabled = true;
            task.wait(Attribute);
            local v14 = u13;
            local v15 = v14 and v14.Parent and v14:IsDescendantOf(game);

            if v15 then
                u13.Enabled = false;
            end;
        end;

        task.delay(Attribute2 or 0.001, function() -- Line: 8
            -- upvalues: u13 (copy), u16 (copy)
            local v17 = u13;
            local v18 = v17 and v17.Parent and v17:IsDescendantOf(game);

            if v18 then
                u16();
            end;
        end);
    end;
end;

function u1.Emit(p19: userdata) -- Line: 36
    -- upvalues: emit_one (copy)
    local v20 = p19 and p19.Parent and p19:IsDescendantOf(game);

    if not v20 then
        return;
    end;

    for _, descendant in p19:GetDescendants() do
        emit_one(descendant);
    end;
end;

function u1.EnableEmit(u21) -- Line: 45
    -- upvalues: emit_one (copy)
    task.spawn(function() -- Line: 46
        -- upvalues: u21 (copy), emit_one (ref)
        local v22 = u21;
        local v23 = v22 and v22.Parent and v22:IsDescendantOf(game);

        if not v23 then
            return;
        end;

        for _, descendant in u21:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                emit_one(descendant);
                local Attribute = descendant:GetAttribute("EmitDuration");

                if Attribute then
                    local Attribute2 = descendant:GetAttribute("EmitDelay");

                    local function u26() -- Line: 26
                        -- upvalues: descendant (copy), Attribute (copy)
                        descendant.Enabled = true;
                        task.wait(Attribute);
                        local v24 = descendant;
                        local v25 = v24 and v24.Parent and v24:IsDescendantOf(game);

                        if v25 then
                            descendant.Enabled = false;
                        end;
                    end;

                    task.delay(Attribute2 or 0.001, function() -- Line: 8
                        -- upvalues: descendant (copy), u26 (copy)
                        local v27 = descendant;
                        local v28 = v27 and v27.Parent and v27:IsDescendantOf(game);

                        if v28 then
                            u26();
                        end;
                    end);
                end;
            elseif descendant:IsA("Trail") then
                local Attribute = descendant:GetAttribute("EmitDuration");

                if Attribute then
                    local Attribute2 = descendant:GetAttribute("EmitDelay");

                    local function u31() -- Line: 26
                        -- upvalues: descendant (copy), Attribute (copy)
                        descendant.Enabled = true;
                        task.wait(Attribute);
                        local v29 = descendant;
                        local v30 = v29 and v29.Parent and v29:IsDescendantOf(game);

                        if v30 then
                            descendant.Enabled = false;
                        end;
                    end;

                    task.delay(Attribute2 or 0.001, function() -- Line: 8
                        -- upvalues: descendant (copy), u31 (copy)
                        local v32 = descendant;
                        local v33 = v32 and v32.Parent and v32:IsDescendantOf(game);

                        if v33 then
                            u31();
                        end;
                    end);
                end;
            end;
        end;
    end);
end;

function u1.EmitTrail(u34: userdata) -- Line: 61
    local Attribute = u34:GetAttribute("EmitDuration");

    if Attribute then
        local Attribute2 = u34:GetAttribute("EmitDelay");

        local function u37() -- Line: 26
            -- upvalues: u34 (copy), Attribute (copy)
            u34.Enabled = true;
            task.wait(Attribute);
            local v35 = u34;
            local v36 = v35 and v35.Parent and v35:IsDescendantOf(game);

            if v36 then
                u34.Enabled = false;
            end;
        end;

        task.delay(Attribute2 or 0.001, function() -- Line: 8
            -- upvalues: u34 (copy), u37 (copy)
            local v38 = u34;
            local v39 = v38 and v38.Parent and v38:IsDescendantOf(game);

            if v39 then
                u37();
            end;
        end);
    end;
end;

function u1.EnableEmitSingle(u40: userdata) -- Line: 65
    -- upvalues: emit_one (copy)
    task.spawn(function() -- Line: 66
        -- upvalues: u40 (copy), emit_one (ref)
        local v41 = u40;
        local v42 = v41 and v41.Parent and v41:IsDescendantOf(game);

        if not v42 then
            return;
        end;

        if u40:IsA("Trail") then
            local u43 = u40;
            local Attribute = u43:GetAttribute("EmitDuration");

            if Attribute then
                local Attribute2 = u43:GetAttribute("EmitDelay");

                local function u46() -- Line: 26
                    -- upvalues: u43 (copy), Attribute (copy)
                    u43.Enabled = true;
                    task.wait(Attribute);
                    local v44 = u43;
                    local v45 = v44 and v44.Parent and v44:IsDescendantOf(game);

                    if v45 then
                        u43.Enabled = false;
                    end;
                end;

                task.delay(Attribute2 or 0.001, function() -- Line: 8
                    -- upvalues: u43 (copy), u46 (copy)
                    local v47 = u43;
                    local v48 = v47 and v47.Parent and v47:IsDescendantOf(game);

                    if v48 then
                        u46();
                    end;
                end);
            end;
        elseif u40:IsA("ParticleEmitter") then
            emit_one(u40);
            local u49 = u40;
            local Attribute = u49:GetAttribute("EmitDuration");

            if Attribute then
                local Attribute2 = u49:GetAttribute("EmitDelay");

                local function u52() -- Line: 26
                    -- upvalues: u49 (copy), Attribute (copy)
                    u49.Enabled = true;
                    task.wait(Attribute);
                    local v50 = u49;
                    local v51 = v50 and v50.Parent and v50:IsDescendantOf(game);

                    if v51 then
                        u49.Enabled = false;
                    end;
                end;

                task.delay(Attribute2 or 0.001, function() -- Line: 8
                    -- upvalues: u49 (copy), u52 (copy)
                    local v53 = u49;
                    local v54 = v53 and v53.Parent and v53:IsDescendantOf(game);

                    if v54 then
                        u52();
                    end;
                end);
            end;
        end;
    end);
end;

function u1.EnableEmitChildrenAndRepeatForAttachments(u55) -- Line: 79
    -- upvalues: u1 (copy)
    task.spawn(function() -- Line: 80
        -- upvalues: u55 (copy), u1 (ref)
        local v56 = u55;
        local v57 = v56 and v56.Parent and v56:IsDescendantOf(game);

        if not v57 then
            return;
        end;

        for _, child in u55:GetChildren() do
            u1.EnableEmitSingle(child);

            if child:IsA("Attachment") then
                u1.EnableEmitChildrenAndRepeatForAttachments(child);
            end;
        end;
    end);
end;

return u1;