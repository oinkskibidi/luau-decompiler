--== R4_510011_branch_two_results_local_limit
-- Keep the branch's two return slots within the active-local budget.
local function crowded(x)
    local sum = 0
    local v0, v1, v2, v3, v4, v5, v6, v7 = x + 59, x + 57, x + 89, x + 47, x + 83, x + 20, x + 82, x + 7
    local v8, v9, v10, v11, v12, v13, v14, v15 = x + 71, x + 70, x + 23, x + 97, x + 41, x + 45, x + 62, x + 49
    local v16, v17, v18, v19, v20, v21, v22, v23 = x + 31, x + 59, x + 99, x + 37, x + 43, x + 23, x + 28, x + 9
    local v24, v25, v26, v27, v28, v29, v30, v31 = x + 73, x + 20, x + 73, x + 64, x + 68, x + 62, x + 36, x + 54
    local v32, v33, v34, v35, v36, v37, v38, v39 = x + 66, x + 10, x + 77, x + 95, x + 60, x + 92, x + 39, x + 6
    local v40, v41, v42, v43, v44, v45, v46, v47 = x + 27, x + 95, x + 57, x + 28, x + 54, x + 83, x + 55, x + 19
    local v48, v49, v50, v51, v52, v53, v54, v55 = x + 84, x + 41, x + 20, x + 60, x + 43, x + 11, x + 85, x + 45
    local v56, v57, v58, v59, v60, v61, v62, v63 = x + 60, x + 81, x + 90, x + 88, x + 30, x + 95, x + 90, x + 58
    local v64, v65, v66, v67, v68, v69, v70, v71 = x + 81, x + 84, x + 83, x + 56, x + 87, x + 5, x + 62, x + 48
    local v72, v73, v74, v75, v76, v77, v78, v79 = x + 66, x + 34, x + 17, x + 41, x + 26, x + 75, x + 54, x + 7
    local v80, v81, v82, v83, v84, v85, v86, v87 = x + 25, x + 22, x + 9, x + 42, x + 78, x + 77, x + 25, x + 8
    local v88, v89, v90, v91, v92, v93, v94, v95 = x + 29, x + 2, x + 84, x + 94, x + 14, x + 40, x + 57, x + 11
    local v96, v97, v98, v99, v100, v101, v102, v103 = x + 27, x + 40, x + 67, x + 89, x + 57, x + 16, x + 71, x + 1
    local v104, v105, v106, v107, v108, v109, v110, v111 = x + 76, x + 54, x + 81, x + 39, x + 38, x + 62, x + 13, x + 72
    local v112, v113, v114, v115, v116, v117, v118, v119 = x + 23, x + 45, x + 6, x + 77, x + 64, x + 91, x + 29, x + 48
    local v120, v121, v122, v123, v124, v125, v126, v127 = x + 62, x + 11, x + 50, x + 5, x + 65, x + 13, x + 40, x + 41
    local v128, v129, v130, v131, v132, v133, v134, v135 = x + 34, x + 76, x + 19, x + 17, x + 8, x + 70, x + 66, x + 41
    local v136, v137, v138, v139, v140, v141, v142, v143 = x + 79, x + 75, x + 57, x + 64, x + 89, x + 10, x + 70, x + 75
    local v144, v145, v146, v147, v148, v149, v150, v151 = x + 4, x + 88, x + 94, x + 87, x + 11, x + 39, x + 72, x + 48
    local v152, v153, v154, v155, v156, v157, v158, v159 = x + 78, x + 4, x + 28, x + 11, x + 25, x + 61, x + 1, x + 37
    local v160, v161, v162, v163, v164, v165, v166, v167 = x + 64, x + 60, x + 43, x + 16, x + 51, x + 96, x + 91, x + 53
    local v168, v169, v170, v171, v172, v173, v174, v175 = x + 13, x + 19, x + 82, x + 16, x + 59, x + 5, x + 16, x + 28
    local v176, v177, v178, v179, v180, v181, v182, v183 = x + 48, x + 1, x + 5, x + 27, x + 50, x + 34, x + 46, x + 85
    local v184, v185, v186, v187, v188, v189, v190, v191 = x + 95, x + 63, x + 10, x + 51, x + 20, x + 99, x + 97, x + 87
    local v192, v193, v194, v195 = x + 98, x + 9, x + 62, x + 39
    local function adjust(delta)
    end
    if x < 0 then v32, v113 = adjust(x) else adjust(-x) end
    sum += v0 + v1 + v2 + v3 + v4 + v5 + v6 + v7
    sum += v8 + v9 + v10 + v11 + v12 + v13 + v14 + v15
    sum += v16 + v17 + v18 + v19 + v20 + v21 + v22 + v23
    sum += v24 + v25 + v26 + v27 + v28 + v29 + v30 + v31
    sum += v32 + v33 + v34 + v35 + v36 + v37 + v38 + v39
    sum += v40 + v41 + v42 + v43 + v44 + v45 + v46 + v47
    sum += v48 + v49 + v50 + v51 + v52 + v53 + v54 + v55
    sum += v56 + v57 + v58 + v59 + v60 + v61 + v62 + v63
    sum += v64 + v65 + v66 + v67 + v68 + v69 + v70 + v71
    sum += v72 + v73 + v74 + v75 + v76 + v77 + v78 + v79
    sum += v80 + v81 + v82 + v83 + v84 + v85 + v86 + v87
    sum += v88 + v89 + v90 + v91 + v92 + v93 + v94 + v95
    sum += v96 + v97 + v98 + v99 + v100 + v101 + v102 + v103
    sum += v104 + v105 + v106 + v107 + v108 + v109 + v110 + v111
    sum += v112 + v113 + v114 + v115 + v116 + v117 + v118 + v119
    sum += v120 + v121 + v122 + v123 + v124 + v125 + v126 + v127
    sum += v128 + v129 + v130 + v131 + v132 + v133 + v134 + v135
    sum += v136 + v137 + v138 + v139 + v140 + v141 + v142 + v143
    sum += v144 + v145 + v146 + v147 + v148 + v149 + v150 + v151
    sum += v152 + v153 + v154 + v155 + v156 + v157 + v158 + v159
    sum += v160 + v161 + v162 + v163 + v164 + v165 + v166 + v167
    sum += v168 + v169 + v170 + v171 + v172 + v173 + v174 + v175
    sum += v176 + v177 + v178 + v179 + v180 + v181 + v182 + v183
    sum += v184 + v185 + v186 + v187 + v188 + v189 + v190 + v191
    sum += v192 + v193 + v194 + v195
end
local a, f = crowded(-3)
