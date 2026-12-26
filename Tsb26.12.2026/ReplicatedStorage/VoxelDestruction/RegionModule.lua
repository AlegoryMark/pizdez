-- ModuleScript: RegionModule
-- Path: ReplicatedStorage/VoxelDestruction/RegionModule

-- Decompiled with Potassium's decompiler.

local v1 = {};
local pointToObjectSpace = CFrame.new().pointToObjectSpace;

local function BoxPointCollision(p2, p3, p4) -- Line: 72
    -- upvalues: pointToObjectSpace (copy)
    local v5 = pointToObjectSpace(p2, p4);
    local v6 = p3.x / 2;
    local _ = p3.y / 2;
    local _ = p3.z / 2;
    local x = v5.x;
    local _ = v5.y;
    local _ = v5.z;
    local v7;

    if x * x < v6 * v6 and x * x < v6 * v6 then
        v7 = x * x < v6 * v6;
    else
        v7 = false;
    end;

    return v7;
end;

local pointToObjectSpace2 = CFrame.new().pointToObjectSpace;

local function BoxSphereCollision(p8, p9, p10, p11) -- Line: 84
    -- upvalues: pointToObjectSpace2 (copy)
    local v12 = pointToObjectSpace2(p8, p10);
    local v13 = p9.x / 2;
    local v14 = p9.y / 2;
    local v15 = p9.z / 2;
    local x = v12.x;
    local y = v12.y;
    local z = v12.z;
    local v16 = v13 < x and x - v13 or (x < -v13 and x + v13 or 0);
    local v17 = v14 < y and y - v14 or (y < -v14 and y + v14 or 0);
    local v18 = v15 < z and z - v15 or (z < -v15 and z + v15 or 0);

    return v16 * v16 + v17 * v17 + v18 * v18 < p11 * p11;
end;

local components = CFrame.new().components;

local function BoxCollision(p19, p20, p21, p22, p23) -- Line: 110
    -- upvalues: components (copy)
    local v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35 = components(p19);
    local v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47 = components(p21);
    local v48 = p20.x / 2;
    local v49 = p20.y / 2;
    local v50 = p20.z / 2;
    local v51 = p22.x / 2;
    local v52 = p22.y / 2;
    local v53 = p22.z / 2;
    local v54 = v36 - v24;
    local v55 = v37 - v25;
    local v56 = v38 - v26;
    local v57 = v27 * v54 + v30 * v55 + v33 * v56;
    local v58 = v28 * v54 + v31 * v55 + v34 * v56;
    local v59 = v29 * v54 + v32 * v55 + v35 * v56;
    local v60 = v39 * v54 + v42 * v55 + v45 * v56;
    local v61 = v40 * v54 + v43 * v55 + v46 * v56;
    local v62 = v41 * v54 + v44 * v55 + v47 * v56;
    local v63 = v51 < v60 and v60 - v51 or (v60 < -v51 and (v60 + v51 or 0) or 0);
    local v64 = v52 < v61 and v61 - v52 or (v61 < -v52 and (v61 + v52 or 0) or 0);
    local v65 = v53 < v62 and v62 - v53 or (v62 < -v53 and (v62 + v53 or 0) or 0);
    local v66 = v48 < v57 and v57 - v48 or (v57 < -v48 and (v57 + v48 or 0) or 0);
    local v67 = v49 < v58 and v58 - v49 or (v58 < -v49 and (v58 + v49 or 0) or 0);
    local v68 = v50 < v59 and v59 - v50 or (v59 < -v50 and (v59 + v50 or 0) or 0);
    local v69 = v63 * v63 + v64 * v64 + v65 * v65;
    local v70 = v66 * v66 + v67 * v67 + v68 * v68;
    local v71;

    if v48 < v49 then
        if v48 < v50 and v48 then
            v71 = v48;
        elseif v50 then
            v71 = v50;
        else
            v71 = v49 < v50 and v49 and v49 or v50;
        end;
    else
        v71 = v49 < v50 and v49 and v49 or v50;
    end;

    local v72;

    if v51 < v52 then
        if v51 < v53 and v51 then
            v72 = v51;
        elseif v53 then
            v72 = v53;
        else
            v72 = v52 < v53 and v52 and v52 or v53;
        end;
    else
        v72 = v52 < v53 and v52 and v52 or v53;
    end;

    if v69 < v71 * v71 or v70 < v72 * v72 then
        return true;
    end;

    if v48 * v48 + v49 * v49 + v50 * v50 < v69 or v51 * v51 + v52 * v52 + v53 * v53 < v70 then
        return false;
    end;

    if p23 ~= nil then
        return p23;
    end;

    local v73 = v27 * v39 + v30 * v42 + v33 * v45;
    local v74 = v27 * v40 + v30 * v43 + v33 * v46;
    local v75 = v27 * v41 + v30 * v44 + v33 * v47;
    local v76 = v28 * v39 + v31 * v42 + v34 * v45;
    local v77 = v28 * v40 + v31 * v43 + v34 * v46;
    local v78 = v28 * v41 + v31 * v44 + v34 * v47;
    local v79 = v29 * v39 + v32 * v42 + v35 * v45;
    local v80 = v29 * v40 + v32 * v43 + v35 * v46;
    local v81 = v29 * v41 + v32 * v44 + v35 * v47;
    local v82 = v53 * v53;
    local v83 = v51 * v51;
    local v84 = v52 * v52;
    local v85 = v48 * v73;
    local v86 = v49 * v76;
    local v87 = v50 * v79;
    local v88 = v48 * v74;
    local v89 = v49 * v77;
    local v90 = v50 * v80;
    local v91 = v48 * v75;
    local v92 = v49 * v78;
    local v93 = v50 * v81;
    local v94 = v85 + v86 + v87 - v60;

    if v94 * v94 < v83 then
        local v95 = v88 + v89 + v90 - v61;

        if v95 * v95 < v84 then
            local v96 = v91 + v92 + v93 - v62;

            if v96 * v96 < v82 then
                return true;
            end;
        end;
    end;

    local v97 = -v85 + v86 + v87 - v60;

    if v97 * v97 < v83 then
        local v98 = -v88 + v89 + v90 - v61;

        if v98 * v98 < v84 then
            local v99 = -v91 + v92 + v93 - v62;

            if v99 * v99 < v82 then
                return true;
            end;
        end;
    end;

    local v100 = v85 - v86 + v87 - v60;

    if v100 * v100 < v83 then
        local v101 = v88 - v89 + v90 - v61;

        if v101 * v101 < v84 then
            local v102 = v91 - v92 + v93 - v62;

            if v102 * v102 < v82 then
                return true;
            end;
        end;
    end;

    local v103 = -v85 - v86 + v87 - v60;

    if v103 * v103 < v83 then
        local v104 = -v88 - v89 + v90 - v61;

        if v104 * v104 < v84 then
            local v105 = -v91 - v92 + v93 - v62;

            if v105 * v105 < v82 then
                return true;
            end;
        end;
    end;

    local v106 = v85 + v86 - v87 - v60;

    if v106 * v106 < v83 then
        local v107 = v88 + v89 - v90 - v61;

        if v107 * v107 < v84 then
            local v108 = v91 + v92 - v93 - v62;

            if v108 * v108 < v82 then
                return true;
            end;
        end;
    end;

    local v109 = -v85 + v86 - v87 - v60;

    if v109 * v109 < v83 then
        local v110 = -v88 + v89 - v90 - v61;

        if v110 * v110 < v84 then
            local v111 = -v91 + v92 - v93 - v62;

            if v111 * v111 < v82 then
                return true;
            end;
        end;
    end;

    local v112 = v85 - v86 - v87 - v60;

    if v112 * v112 < v83 then
        local v113 = v88 - v89 - v90 - v61;

        if v113 * v113 < v84 then
            local v114 = v91 - v92 - v93 - v62;

            if v114 * v114 < v82 then
                return true;
            end;
        end;
    end;

    local v115 = -v85 - v86 - v87 - v60;

    if v115 * v115 < v83 then
        local v116 = -v88 - v89 - v90 - v61;

        if v116 * v116 < v84 then
            local v117 = -v91 - v92 - v93 - v62;

            if v117 * v117 < v82 then
                return true;
            end;
        end;
    end;

    local v118 = v48 * v48;
    local v119 = v49 * v49;
    local v120 = v50 * v50;
    local v121 = v51 * v79;
    local v122 = v52 * v80;
    local v123 = v51 * v73;
    local v124 = v52 * v74;
    local v125 = v51 * v76;
    local v126 = v52 * v77;
    local v127 = v53 * v81;
    local v128 = v53 * v75;
    local v129 = v53 * v78;
    local v130 = (v59 - v50 + v121 + v122) / v81;

    if v130 * v130 < v82 then
        local v131 = v57 + v123 + v124 - v130 * v75;

        if v131 * v131 < v118 then
            local v132 = v58 + v125 + v126 - v130 * v78;

            if v132 * v132 < v119 then
                return true;
            end;
        end;
    end;

    local v133 = (v59 + v50 + v121 + v122) / v81;

    if v133 * v133 < v82 then
        local v134 = v57 + v123 + v124 - v133 * v75;

        if v134 * v134 < v118 then
            local v135 = v58 + v125 + v126 - v133 * v78;

            if v135 * v135 < v119 then
                return true;
            end;
        end;
    end;

    local v136 = (v59 - v50 - v121 + v122) / v81;

    if v136 * v136 < v82 then
        local v137 = v57 - v123 + v124 - v136 * v75;

        if v137 * v137 < v118 then
            local v138 = v58 - v125 + v126 - v136 * v78;

            if v138 * v138 < v119 then
                return true;
            end;
        end;
    end;

    local v139 = (v59 + v50 - v121 + v122) / v81;

    if v139 * v139 < v82 then
        local v140 = v57 - v123 + v124 - v139 * v75;

        if v140 * v140 < v118 then
            local v141 = v58 - v125 + v126 - v139 * v78;

            if v141 * v141 < v119 then
                return true;
            end;
        end;
    end;

    local v142 = (v59 - v50 + v121 - v122) / v81;

    if v142 * v142 < v82 then
        local v143 = v57 + v123 - v124 - v142 * v75;

        if v143 * v143 < v118 then
            local v144 = v58 + v125 - v126 - v142 * v78;

            if v144 * v144 < v119 then
                return true;
            end;
        end;
    end;

    local v145 = (v59 + v50 + v121 - v122) / v81;

    if v145 * v145 < v82 then
        local v146 = v57 + v123 - v124 - v145 * v75;

        if v146 * v146 < v118 then
            local v147 = v58 + v125 - v126 - v145 * v78;

            if v147 * v147 < v119 then
                return true;
            end;
        end;
    end;

    local v148 = (v59 - v50 - v121 - v122) / v81;

    if v148 * v148 < v82 then
        local v149 = v57 - v123 - v124 - v148 * v75;

        if v149 * v149 < v118 then
            local v150 = v58 - v125 - v126 - v148 * v78;

            if v150 * v150 < v119 then
                return true;
            end;
        end;
    end;

    local v151 = (v59 + v50 - v121 - v122) / v81;

    if v151 * v151 < v82 then
        local v152 = v57 - v123 - v124 - v151 * v75;

        if v152 * v152 < v118 then
            local v153 = v58 - v125 - v126 - v151 * v78;

            if v153 * v153 < v119 then
                return true;
            end;
        end;
    end;

    local v154 = (v57 - v48 + v123 + v124) / v75;

    if v154 * v154 < v82 then
        local v155 = v58 + v125 + v126 - v154 * v78;

        if v155 * v155 < v119 then
            local v156 = v59 + v121 + v122 - v154 * v81;

            if v156 * v156 < v120 then
                return true;
            end;
        end;
    end;

    local v157 = (v57 + v48 + v123 + v124) / v75;

    if v157 * v157 < v82 then
        local v158 = v58 + v125 + v126 - v157 * v78;

        if v158 * v158 < v119 then
            local v159 = v59 + v121 + v122 - v157 * v81;

            if v159 * v159 < v120 then
                return true;
            end;
        end;
    end;

    local v160 = (v57 - v48 - v123 + v124) / v75;

    if v160 * v160 < v82 then
        local v161 = v58 - v125 + v126 - v160 * v78;

        if v161 * v161 < v119 then
            local v162 = v59 - v121 + v122 - v160 * v81;

            if v162 * v162 < v120 then
                return true;
            end;
        end;
    end;

    local v163 = (v57 + v48 - v123 + v124) / v75;

    if v163 * v163 < v82 then
        local v164 = v58 - v125 + v126 - v163 * v78;

        if v164 * v164 < v119 then
            local v165 = v59 - v121 + v122 - v163 * v81;

            if v165 * v165 < v120 then
                return true;
            end;
        end;
    end;

    local v166 = (v57 - v48 + v123 - v124) / v75;

    if v166 * v166 < v82 then
        local v167 = v58 + v125 - v126 - v166 * v78;

        if v167 * v167 < v119 then
            local v168 = v59 + v121 - v122 - v166 * v81;

            if v168 * v168 < v120 then
                return true;
            end;
        end;
    end;

    local v169 = (v57 + v48 + v123 - v124) / v75;

    if v169 * v169 < v82 then
        local v170 = v58 + v125 - v126 - v169 * v78;

        if v170 * v170 < v119 then
            local v171 = v59 + v121 - v122 - v169 * v81;

            if v171 * v171 < v120 then
                return true;
            end;
        end;
    end;

    local v172 = (v57 - v48 - v123 - v124) / v75;

    if v172 * v172 < v82 then
        local v173 = v58 - v125 - v126 - v172 * v78;

        if v173 * v173 < v119 then
            local v174 = v59 - v121 - v122 - v172 * v81;

            if v174 * v174 < v120 then
                return true;
            end;
        end;
    end;

    local v175 = (v57 + v48 - v123 - v124) / v75;

    if v175 * v175 < v82 then
        local v176 = v58 - v125 - v126 - v175 * v78;

        if v176 * v176 < v119 then
            local v177 = v59 - v121 - v122 - v175 * v81;

            if v177 * v177 < v120 then
                return true;
            end;
        end;
    end;

    local v178 = (v58 - v49 + v125 + v126) / v78;

    if v178 * v178 < v82 then
        local v179 = v59 + v121 + v122 - v178 * v81;

        if v179 * v179 < v120 then
            local v180 = v57 + v123 + v124 - v178 * v75;

            if v180 * v180 < v118 then
                return true;
            end;
        end;
    end;

    local v181 = (v58 + v49 + v125 + v126) / v78;

    if v181 * v181 < v82 then
        local v182 = v59 + v121 + v122 - v181 * v81;

        if v182 * v182 < v120 then
            local v183 = v57 + v123 + v124 - v181 * v75;

            if v183 * v183 < v118 then
                return true;
            end;
        end;
    end;

    local v184 = (v58 - v49 - v125 + v126) / v78;

    if v184 * v184 < v82 then
        local v185 = v59 - v121 + v122 - v184 * v81;

        if v185 * v185 < v120 then
            local v186 = v57 - v123 + v124 - v184 * v75;

            if v186 * v186 < v118 then
                return true;
            end;
        end;
    end;

    local v187 = (v58 + v49 - v125 + v126) / v78;

    if v187 * v187 < v82 then
        local v188 = v59 - v121 + v122 - v187 * v81;

        if v188 * v188 < v120 then
            local v189 = v57 - v123 + v124 - v187 * v75;

            if v189 * v189 < v118 then
                return true;
            end;
        end;
    end;

    local v190 = (v58 - v49 + v125 - v126) / v78;

    if v190 * v190 < v82 then
        local v191 = v59 + v121 - v122 - v190 * v81;

        if v191 * v191 < v120 then
            local v192 = v57 + v123 - v124 - v190 * v75;

            if v192 * v192 < v118 then
                return true;
            end;
        end;
    end;

    local v193 = (v58 + v49 + v125 - v126) / v78;

    if v193 * v193 < v82 then
        local v194 = v59 + v121 - v122 - v193 * v81;

        if v194 * v194 < v120 then
            local v195 = v57 + v123 - v124 - v193 * v75;

            if v195 * v195 < v118 then
                return true;
            end;
        end;
    end;

    local v196 = (v58 - v49 - v125 - v126) / v78;

    if v196 * v196 < v82 then
        local v197 = v59 - v121 - v122 - v196 * v81;

        if v197 * v197 < v120 then
            local v198 = v57 - v123 - v124 - v196 * v75;

            if v198 * v198 < v118 then
                return true;
            end;
        end;
    end;

    local v199 = (v58 + v49 - v125 - v126) / v78;

    if v199 * v199 < v82 then
        local v200 = v59 - v121 - v122 - v199 * v81;

        if v200 * v200 < v120 then
            local v201 = v57 - v123 - v124 - v199 * v75;

            if v201 * v201 < v118 then
                return true;
            end;
        end;
    end;

    local v202 = (v59 - v50 + v122 + v127) / v79;

    if v202 * v202 < v83 then
        local v203 = v57 + v124 + v128 - v202 * v73;

        if v203 * v203 < v118 then
            local v204 = v58 + v126 + v129 - v202 * v76;

            if v204 * v204 < v119 then
                return true;
            end;
        end;
    end;

    local v205 = (v59 + v50 + v122 + v127) / v79;

    if v205 * v205 < v83 then
        local v206 = v57 + v124 + v128 - v205 * v73;

        if v206 * v206 < v118 then
            local v207 = v58 + v126 + v129 - v205 * v76;

            if v207 * v207 < v119 then
                return true;
            end;
        end;
    end;

    local v208 = (v59 - v50 - v122 + v127) / v79;

    if v208 * v208 < v83 then
        local v209 = v57 - v124 + v128 - v208 * v73;

        if v209 * v209 < v118 then
            local v210 = v58 - v126 + v129 - v208 * v76;

            if v210 * v210 < v119 then
                return true;
            end;
        end;
    end;

    local v211 = (v59 + v50 - v122 + v127) / v79;

    if v211 * v211 < v83 then
        local v212 = v57 - v124 + v128 - v211 * v73;

        if v212 * v212 < v118 then
            local v213 = v58 - v126 + v129 - v211 * v76;

            if v213 * v213 < v119 then
                return true;
            end;
        end;
    end;

    local v214 = (v59 - v50 + v122 - v127) / v79;

    if v214 * v214 < v83 then
        local v215 = v57 + v124 - v128 - v214 * v73;

        if v215 * v215 < v118 then
            local v216 = v58 + v126 - v129 - v214 * v76;

            if v216 * v216 < v119 then
                return true;
            end;
        end;
    end;

    local v217 = (v59 + v50 + v122 - v127) / v79;

    if v217 * v217 < v83 then
        local v218 = v57 + v124 - v128 - v217 * v73;

        if v218 * v218 < v118 then
            local v219 = v58 + v126 - v129 - v217 * v76;

            if v219 * v219 < v119 then
                return true;
            end;
        end;
    end;

    local v220 = (v59 - v50 - v122 - v127) / v79;

    if v220 * v220 < v83 then
        local v221 = v57 - v124 - v128 - v220 * v73;

        if v221 * v221 < v118 then
            local v222 = v58 - v126 - v129 - v220 * v76;

            if v222 * v222 < v119 then
                return true;
            end;
        end;
    end;

    local v223 = (v59 + v50 - v122 - v127) / v79;

    if v223 * v223 < v83 then
        local v224 = v57 - v124 - v128 - v223 * v73;

        if v224 * v224 < v118 then
            local v225 = v58 - v126 - v129 - v223 * v76;

            if v225 * v225 < v119 then
                return true;
            end;
        end;
    end;

    local v226 = (v57 - v48 + v124 + v128) / v73;

    if v226 * v226 < v83 then
        local v227 = v58 + v126 + v129 - v226 * v76;

        if v227 * v227 < v119 then
            local v228 = v59 + v122 + v127 - v226 * v79;

            if v228 * v228 < v120 then
                return true;
            end;
        end;
    end;

    local v229 = (v57 + v48 + v124 + v128) / v73;

    if v229 * v229 < v83 then
        local v230 = v58 + v126 + v129 - v229 * v76;

        if v230 * v230 < v119 then
            local v231 = v59 + v122 + v127 - v229 * v79;

            if v231 * v231 < v120 then
                return true;
            end;
        end;
    end;

    local v232 = (v57 - v48 - v124 + v128) / v73;

    if v232 * v232 < v83 then
        local v233 = v58 - v126 + v129 - v232 * v76;

        if v233 * v233 < v119 then
            local v234 = v59 - v122 + v127 - v232 * v79;

            if v234 * v234 < v120 then
                return true;
            end;
        end;
    end;

    local v235 = (v57 + v48 - v124 + v128) / v73;

    if v235 * v235 < v83 then
        local v236 = v58 - v126 + v129 - v235 * v76;

        if v236 * v236 < v119 then
            local v237 = v59 - v122 + v127 - v235 * v79;

            if v237 * v237 < v120 then
                return true;
            end;
        end;
    end;

    local v238 = (v57 - v48 + v124 - v128) / v73;

    if v238 * v238 < v83 then
        local v239 = v58 + v126 - v129 - v238 * v76;

        if v239 * v239 < v119 then
            local v240 = v59 + v122 - v127 - v238 * v79;

            if v240 * v240 < v120 then
                return true;
            end;
        end;
    end;

    local v241 = (v57 + v48 + v124 - v128) / v73;

    if v241 * v241 < v83 then
        local v242 = v58 + v126 - v129 - v241 * v76;

        if v242 * v242 < v119 then
            local v243 = v59 + v122 - v127 - v241 * v79;

            if v243 * v243 < v120 then
                return true;
            end;
        end;
    end;

    local v244 = (v57 - v48 - v124 - v128) / v73;

    if v244 * v244 < v83 then
        local v245 = v58 - v126 - v129 - v244 * v76;

        if v245 * v245 < v119 then
            local v246 = v59 - v122 - v127 - v244 * v79;

            if v246 * v246 < v120 then
                return true;
            end;
        end;
    end;

    local v247 = (v57 + v48 - v124 - v128) / v73;

    if v247 * v247 < v83 then
        local v248 = v58 - v126 - v129 - v247 * v76;

        if v248 * v248 < v119 then
            local v249 = v59 - v122 - v127 - v247 * v79;

            if v249 * v249 < v120 then
                return true;
            end;
        end;
    end;

    local v250 = (v58 - v49 + v126 + v129) / v76;

    if v250 * v250 < v83 then
        local v251 = v59 + v122 + v127 - v250 * v79;

        if v251 * v251 < v120 then
            local v252 = v57 + v124 + v128 - v250 * v73;

            if v252 * v252 < v118 then
                return true;
            end;
        end;
    end;

    local v253 = (v58 + v49 + v126 + v129) / v76;

    if v253 * v253 < v83 then
        local v254 = v59 + v122 + v127 - v253 * v79;

        if v254 * v254 < v120 then
            local v255 = v57 + v124 + v128 - v253 * v73;

            if v255 * v255 < v118 then
                return true;
            end;
        end;
    end;

    local v256 = (v58 - v49 - v126 + v129) / v76;

    if v256 * v256 < v83 then
        local v257 = v59 - v122 + v127 - v256 * v79;

        if v257 * v257 < v120 then
            local v258 = v57 - v124 + v128 - v256 * v73;

            if v258 * v258 < v118 then
                return true;
            end;
        end;
    end;

    local v259 = (v58 + v49 - v126 + v129) / v76;

    if v259 * v259 < v83 then
        local v260 = v59 - v122 + v127 - v259 * v79;

        if v260 * v260 < v120 then
            local v261 = v57 - v124 + v128 - v259 * v73;

            if v261 * v261 < v118 then
                return true;
            end;
        end;
    end;

    local v262 = (v58 - v49 + v126 - v129) / v76;

    if v262 * v262 < v83 then
        local v263 = v59 + v122 - v127 - v262 * v79;

        if v263 * v263 < v120 then
            local v264 = v57 + v124 - v128 - v262 * v73;

            if v264 * v264 < v118 then
                return true;
            end;
        end;
    end;

    local v265 = (v58 + v49 + v126 - v129) / v76;

    if v265 * v265 < v83 then
        local v266 = v59 + v122 - v127 - v265 * v79;

        if v266 * v266 < v120 then
            local v267 = v57 + v124 - v128 - v265 * v73;

            if v267 * v267 < v118 then
                return true;
            end;
        end;
    end;

    local v268 = (v58 - v49 - v126 - v129) / v76;

    if v268 * v268 < v83 then
        local v269 = v59 - v122 - v127 - v268 * v79;

        if v269 * v269 < v120 then
            local v270 = v57 - v124 - v128 - v268 * v73;

            if v270 * v270 < v118 then
                return true;
            end;
        end;
    end;

    local v271 = (v58 + v49 - v126 - v129) / v76;

    if v271 * v271 < v83 then
        local v272 = v59 - v122 - v127 - v271 * v79;

        if v272 * v272 < v120 then
            local v273 = v57 - v124 - v128 - v271 * v73;

            if v273 * v273 < v118 then
                return true;
            end;
        end;
    end;

    local v274 = (v59 - v50 + v127 + v121) / v80;

    if v274 * v274 < v84 then
        local v275 = v57 + v128 + v123 - v274 * v74;

        if v275 * v275 < v118 then
            local v276 = v58 + v129 + v125 - v274 * v77;

            if v276 * v276 < v119 then
                return true;
            end;
        end;
    end;

    local v277 = (v59 + v50 + v127 + v121) / v80;

    if v277 * v277 < v84 then
        local v278 = v57 + v128 + v123 - v277 * v74;

        if v278 * v278 < v118 then
            local v279 = v58 + v129 + v125 - v277 * v77;

            if v279 * v279 < v119 then
                return true;
            end;
        end;
    end;

    local v280 = (v59 - v50 - v127 + v121) / v80;

    if v280 * v280 < v84 then
        local v281 = v57 - v128 + v123 - v280 * v74;

        if v281 * v281 < v118 then
            local v282 = v58 - v129 + v125 - v280 * v77;

            if v282 * v282 < v119 then
                return true;
            end;
        end;
    end;

    local v283 = (v59 + v50 - v127 + v121) / v80;

    if v283 * v283 < v84 then
        local v284 = v57 - v128 + v123 - v283 * v74;

        if v284 * v284 < v118 then
            local v285 = v58 - v129 + v125 - v283 * v77;

            if v285 * v285 < v119 then
                return true;
            end;
        end;
    end;

    local v286 = (v59 - v50 + v127 - v121) / v80;

    if v286 * v286 < v84 then
        local v287 = v57 + v128 - v123 - v286 * v74;

        if v287 * v287 < v118 then
            local v288 = v58 + v129 - v125 - v286 * v77;

            if v288 * v288 < v119 then
                return true;
            end;
        end;
    end;

    local v289 = (v59 + v50 + v127 - v121) / v80;

    if v289 * v289 < v84 then
        local v290 = v57 + v128 - v123 - v289 * v74;

        if v290 * v290 < v118 then
            local v291 = v58 + v129 - v125 - v289 * v77;

            if v291 * v291 < v119 then
                return true;
            end;
        end;
    end;

    local v292 = (v59 - v50 - v127 - v121) / v80;

    if v292 * v292 < v84 then
        local v293 = v57 - v128 - v123 - v292 * v74;

        if v293 * v293 < v118 then
            local v294 = v58 - v129 - v125 - v292 * v77;

            if v294 * v294 < v119 then
                return true;
            end;
        end;
    end;

    local v295 = (v59 + v50 - v127 - v121) / v80;

    if v295 * v295 < v84 then
        local v296 = v57 - v128 - v123 - v295 * v74;

        if v296 * v296 < v118 then
            local v297 = v58 - v129 - v125 - v295 * v77;

            if v297 * v297 < v119 then
                return true;
            end;
        end;
    end;

    local v298 = (v57 - v48 + v128 + v123) / v74;

    if v298 * v298 < v84 then
        local v299 = v58 + v129 + v125 - v298 * v77;

        if v299 * v299 < v119 then
            local v300 = v59 + v127 + v121 - v298 * v80;

            if v300 * v300 < v120 then
                return true;
            end;
        end;
    end;

    local v301 = (v57 + v48 + v128 + v123) / v74;

    if v301 * v301 < v84 then
        local v302 = v58 + v129 + v125 - v301 * v77;

        if v302 * v302 < v119 then
            local v303 = v59 + v127 + v121 - v301 * v80;

            if v303 * v303 < v120 then
                return true;
            end;
        end;
    end;

    local v304 = (v57 - v48 - v128 + v123) / v74;

    if v304 * v304 < v84 then
        local v305 = v58 - v129 + v125 - v304 * v77;

        if v305 * v305 < v119 then
            local v306 = v59 - v127 + v121 - v304 * v80;

            if v306 * v306 < v120 then
                return true;
            end;
        end;
    end;

    local v307 = (v57 + v48 - v128 + v123) / v74;

    if v307 * v307 < v84 then
        local v308 = v58 - v129 + v125 - v307 * v77;

        if v308 * v308 < v119 then
            local v309 = v59 - v127 + v121 - v307 * v80;

            if v309 * v309 < v120 then
                return true;
            end;
        end;
    end;

    local v310 = (v57 - v48 + v128 - v123) / v74;

    if v310 * v310 < v84 then
        local v311 = v58 + v129 - v125 - v310 * v77;

        if v311 * v311 < v119 then
            local v312 = v59 + v127 - v121 - v310 * v80;

            if v312 * v312 < v120 then
                return true;
            end;
        end;
    end;

    local v313 = (v57 + v48 + v128 - v123) / v74;

    if v313 * v313 < v84 then
        local v314 = v58 + v129 - v125 - v313 * v77;

        if v314 * v314 < v119 then
            local v315 = v59 + v127 - v121 - v313 * v80;

            if v315 * v315 < v120 then
                return true;
            end;
        end;
    end;

    local v316 = (v57 - v48 - v128 - v123) / v74;

    if v316 * v316 < v84 then
        local v317 = v58 - v129 - v125 - v316 * v77;

        if v317 * v317 < v119 then
            local v318 = v59 - v127 - v121 - v316 * v80;

            if v318 * v318 < v120 then
                return true;
            end;
        end;
    end;

    local v319 = (v57 + v48 - v128 - v123) / v74;

    if v319 * v319 < v84 then
        local v320 = v58 - v129 - v125 - v319 * v77;

        if v320 * v320 < v119 then
            local v321 = v59 - v127 - v121 - v319 * v80;

            if v321 * v321 < v120 then
                return true;
            end;
        end;
    end;

    local v322 = (v58 - v49 + v129 + v125) / v77;

    if v322 * v322 < v84 then
        local v323 = v59 + v127 + v121 - v322 * v80;

        if v323 * v323 < v120 then
            local v324 = v57 + v128 + v123 - v322 * v74;

            if v324 * v324 < v118 then
                return true;
            end;
        end;
    end;

    local v325 = (v58 + v49 + v129 + v125) / v77;

    if v325 * v325 < v84 then
        local v326 = v59 + v127 + v121 - v325 * v80;

        if v326 * v326 < v120 then
            local v327 = v57 + v128 + v123 - v325 * v74;

            if v327 * v327 < v118 then
                return true;
            end;
        end;
    end;

    local v328 = (v58 - v49 - v129 + v125) / v77;

    if v328 * v328 < v84 then
        local v329 = v59 - v127 + v121 - v328 * v80;

        if v329 * v329 < v120 then
            local v330 = v57 - v128 + v123 - v328 * v74;

            if v330 * v330 < v118 then
                return true;
            end;
        end;
    end;

    local v331 = (v58 + v49 - v129 + v125) / v77;

    if v331 * v331 < v84 then
        local v332 = v59 - v127 + v121 - v331 * v80;

        if v332 * v332 < v120 then
            local v333 = v57 - v128 + v123 - v331 * v74;

            if v333 * v333 < v118 then
                return true;
            end;
        end;
    end;

    local v334 = (v58 - v49 + v129 - v125) / v77;

    if v334 * v334 < v84 then
        local v335 = v59 + v127 - v121 - v334 * v80;

        if v335 * v335 < v120 then
            local v336 = v57 + v128 - v123 - v334 * v74;

            if v336 * v336 < v118 then
                return true;
            end;
        end;
    end;

    local v337 = (v58 + v49 + v129 - v125) / v77;

    if v337 * v337 < v84 then
        local v338 = v59 + v127 - v121 - v337 * v80;

        if v338 * v338 < v120 then
            local v339 = v57 + v128 - v123 - v337 * v74;

            if v339 * v339 < v118 then
                return true;
            end;
        end;
    end;

    local v340 = (v58 - v49 - v129 - v125) / v77;

    if v340 * v340 < v84 then
        local v341 = v59 - v127 - v121 - v340 * v80;

        if v341 * v341 < v120 then
            local v342 = v57 - v128 - v123 - v340 * v74;

            if v342 * v342 < v118 then
                return true;
            end;
        end;
    end;

    local v343 = (v58 + v49 - v129 - v125) / v77;

    if v343 * v343 < v84 then
        local v344 = v59 - v127 - v121 - v343 * v80;

        if v344 * v344 < v120 then
            local v345 = v57 - v128 - v123 - v343 * v74;

            if v345 * v345 < v118 then
                return true;
            end;
        end;
    end;

    return false;
end;

local l_setmetatable = setmetatable;
local components2 = CFrame.new().components;
local Workspace_FindPartsInRegion3WithIgnoreList = Workspace.FindPartsInRegion3WithIgnoreList;
local l_unpack = unpack;
local l_type = type;
local game_IsA = game.IsA;
local Region3_new = Region3.new;
local Vector3_new = Vector3.new;

local function Region3BoundingBox(p346, p347) -- Line: 291
    -- upvalues: components2 (copy), Region3_new (copy), Vector3_new (copy)
    local v348, v349, v350, v351, v352, v353, v354, v355, v356, v357, v358, v359 = components2(p346);
    local v360 = p347.x / 2;
    local v361 = p347.y / 2;
    local v362 = p347.z / 2;

    if v351 < 0 then
        v351 = -v351 or v351;
    end;

    if v352 < 0 then
        v352 = -v352 or v352;
    end;

    if v353 < 0 then
        v353 = -v353 or v353;
    end;

    local v363 = v360 * v351 + v361 * v352 + v362 * v353;

    if v354 < 0 then
        v354 = -v354 or v354;
    end;

    if v355 < 0 then
        v355 = -v355 or v355;
    end;

    if v356 < 0 then
        v356 = -v356 or v356;
    end;

    local v364 = v360 * v354 + v361 * v355 + v362 * v356;

    if v357 < 0 then
        v357 = -v357 or v357;
    end;

    if v358 < 0 then
        v358 = -v358 or v358;
    end;

    if v359 < 0 then
        v359 = -v359 or v359;
    end;

    local v365 = v360 * v357 + v361 * v358 + v362 * v359;

    return Region3_new(Vector3_new(v348 - v363, v349 - v364, v350 - v365), (Vector3_new(v348 + v363, v349 + v364, v350 + v365)));
end;

local function FindAllPartsInRegion3(p366, p367) -- Line: 311
    -- upvalues: l_type (copy), Workspace_FindPartsInRegion3WithIgnoreList (copy), l_unpack (copy)
    local v368 = l_type(p367) == "table" and p367 and p367 or { p367 };
    local v369 = #v368;

    while true do
        local v370 = Workspace_FindPartsInRegion3WithIgnoreList(Workspace, p366, v368, 100);
        local v371 = #v368;

        for i = 1, #v370 do
            v368[v371 + i] = v370[i];
            local _ = i;
        end;

        if #v370 < 100 then
            return { l_unpack(v368, v369 + 1, #v368) };
        end;
    end;
end;

local function CastPoint(p372, p373) -- Line: 326
    -- upvalues: BoxPointCollision (ref)
    return BoxPointCollision(p372.CFrame, p372.Size, p373);
end;

local function CastSphere(p374, p375, p376) -- Line: 332
    -- upvalues: BoxSphereCollision (ref)
    return BoxSphereCollision(p374.CFrame, p374.Size, p375, p376);
end;

local function CastBox(p377, p378, p379) -- Line: 338
    -- upvalues: BoxCollision (ref)
    return BoxCollision(p377.CFrame, p377.Size, p378, p379);
end;

local function CastPart(p380, p381) -- Line: 344
    -- upvalues: game_IsA (copy), BoxCollision (ref), BoxSphereCollision (ref)
    return ((not game_IsA(p381, "Part") or p381.Shape == "Block") and true or false) and BoxCollision(p380.CFrame, p380.Size, p381.CFrame, p381.Size) or BoxSphereCollision(p380.CFrame, p380.Size, p381.Position, p381.Size.x);
end;

local function CastParts(p382, p383) -- Line: 352
    -- upvalues: game_IsA (copy), BoxCollision (ref), BoxSphereCollision (ref)
    local v384 = {};

    for i = 1, #p383 do
        local v385 = p383[i];
        local v386;

        if ((not game_IsA(v385, "Part") or v385.Shape == "Block") and true or false) and BoxCollision(p382.CFrame, p382.Size, v385.CFrame, v385.Size) or BoxSphereCollision(p382.CFrame, p382.Size, v385.Position, v385.Size.x) then
            v384[#v384 + 1] = p383[i];
            v386 = i;
        else
            v386 = i;
        end;
    end;

    return v384;
end;

local function Cast(p387, p388) -- Line: 364
    -- upvalues: FindAllPartsInRegion3 (copy), game_IsA (copy), BoxCollision (ref), BoxSphereCollision (ref)
    local v389 = FindAllPartsInRegion3(p387.Region3, p388);
    local v390 = {};

    for i = 1, #v389 do
        local v391 = v389[i];
        local v392;

        if ((not game_IsA(v391, "Part") or v391.Shape == "Block") and true or false) and BoxCollision(p387.CFrame, p387.Size, v391.CFrame, v391.Size) or BoxSphereCollision(p387.CFrame, p387.Size, v391.Position, v391.Size.x) then
            v390[#v390 + 1] = v389[i];
            v392 = i;
        else
            v392 = i;
        end;
    end;

    return v390;
end;

local function NewRegion(p393, p394) -- Line: 377
    -- upvalues: Region3BoundingBox (copy), Cast (copy), CastPart (copy), CastParts (copy), CastPoint (copy), CastSphere (copy), CastBox (copy), l_setmetatable (copy)
    local u395 = {
        CFrame = p393,
        Size = p394,
        Region3 = Region3BoundingBox(p393, p394),
        Cast = Cast,
        CastPart = CastPart,
        CastParts = CastParts,
        CastPoint = CastPoint,
        CastSphere = CastSphere,
        CastBox = CastBox
    };

    return l_setmetatable({}, {
        __index = u395,

        __newindex = function(p396, p397, p398) -- Line: 391, Name: __newindex
            -- upvalues: u395 (copy), Region3BoundingBox (ref)
            u395[p397] = p398;
            u395.Region3 = Region3BoundingBox(u395.CFrame, u395.Size);
        end
    });
end;

v1.Region3BoundingBox = Region3BoundingBox;
v1.FindAllPartsInRegion3 = FindAllPartsInRegion3;
v1.BoxPointCollision = BoxPointCollision;
v1.BoxSphereCollision = BoxSphereCollision;
v1.BoxCollision = BoxCollision;
v1.new = NewRegion;

function v1.FromPart(p399) -- Line: 406
    -- upvalues: NewRegion (copy)
    return NewRegion(p399.CFrame, p399.Size);
end;

return v1;