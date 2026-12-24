--== AOF_function_for_root_b200
-- AO-f: keep locals in scope after tail guards under register pressure.
-- fix_scopes AO-f: function / for loop / root; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_two_guards_b200
-- fix_scopes AO-f: function / for loop / two_guards; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_two_later_b200
-- fix_scopes AO-f: function / for loop / two_later; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_two_later_b199
-- fix_scopes AO-f: function / for loop / two_later; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_nested_if_b200
-- fix_scopes AO-f: function / for loop / nested_if; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_root_b200
-- fix_scopes AO-f: function / while loop / root; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_two_guards_b200
-- fix_scopes AO-f: function / while loop / two_guards; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_two_later_b200
-- fix_scopes AO-f: function / while loop / two_later; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_two_later_b199
-- fix_scopes AO-f: function / while loop / two_later; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_nested_if_b200
-- fix_scopes AO-f: function / while loop / nested_if; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_root_b200
-- fix_scopes AO-f: function / forin loop / root; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_two_guards_b200
-- fix_scopes AO-f: function / forin loop / two_guards; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_two_later_b200
-- fix_scopes AO-f: function / forin loop / two_later; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_two_later_b199
-- fix_scopes AO-f: function / forin loop / two_later; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_nested_if_b200
-- fix_scopes AO-f: function / forin loop / nested_if; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_root_b200
-- fix_scopes AO-f: function / repeat loop / root; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_two_guards_b200
-- fix_scopes AO-f: function / repeat loop / two_guards; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_two_later_b200
-- fix_scopes AO-f: function / repeat loop / two_later; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_two_later_b199
-- fix_scopes AO-f: function / repeat loop / two_later; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_nested_if_b200
-- fix_scopes AO-f: function / repeat loop / nested_if; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
end
local values = {}
for i = 1, 196 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_chunk_for_root_b200
-- fix_scopes AO-f: chunk / for loop / root; source peak 200 active locals (195 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local pad194 = data[1] + 193
local pad195 = data[1] + 194
for turn = 1, 2 do
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195))))

--== AOF_chunk_while_root_b200
-- fix_scopes AO-f: chunk / while loop / root; source peak 200 active locals (195 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local pad194 = data[1] + 193
local pad195 = data[1] + 194
local turn = 0
while turn < 2 do
	turn += 1
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195))))

--== AOF_chunk_forin_root_b200
-- fix_scopes AO-f: chunk / forin loop / root; source peak 200 active locals (195 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local pad194 = data[1] + 193
local pad195 = data[1] + 194
for turn in ipairs(data) do
	if turn > 2 then break end
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195))))

--== AOF_chunk_repeat_root_b200
-- fix_scopes AO-f: chunk / repeat loop / root; source peak 200 active locals (195 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local pad194 = data[1] + 193
local pad195 = data[1] + 194
local turn = 0
repeat
	turn += 1
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
until turn >= 2
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195))))

--== AOF_nested_for_root_b200
-- fix_scopes AO-f: nested / for loop / root; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
		for turn = 1, 2 do
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
	end
	local values = {}
	for i = 1, 196 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_while_root_b200
-- fix_scopes AO-f: nested / while loop / root; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
		local turn = 0
		while turn < 2 do
			turn += 1
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
	end
	local values = {}
	for i = 1, 196 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_forin_root_b200
-- fix_scopes AO-f: nested / forin loop / root; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
		for turn in ipairs(data) do
			if turn > 2 then break end
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
	end
	local values = {}
	for i = 1, 196 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_repeat_root_b200
-- fix_scopes AO-f: nested / repeat loop / root; source peak 200 active locals (196 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails O0g2,O1g2,O2g2; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195, pad196)
		local turn = 0
		repeat
			turn += 1
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		until turn >= 2
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + (pad195 + pad196))))
	end
	local values = {}
	for i = 1, 196 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_function_for_root_b199
-- fix_scopes AO-f: function / for loop / root; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_root_b198
-- fix_scopes AO-f: function / for loop / root; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_two_guards_b199
-- fix_scopes AO-f: function / for loop / two_guards; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_two_guards_b198
-- fix_scopes AO-f: function / for loop / two_guards; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_two_later_b198
-- fix_scopes AO-f: function / for loop / two_later; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_nested_if_b199
-- fix_scopes AO-f: function / for loop / nested_if; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_for_nested_if_b198
-- fix_scopes AO-f: function / for loop / nested_if; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	for turn = 1, 2 do
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_root_b199
-- fix_scopes AO-f: function / while loop / root; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_root_b198
-- fix_scopes AO-f: function / while loop / root; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_two_guards_b199
-- fix_scopes AO-f: function / while loop / two_guards; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_two_guards_b198
-- fix_scopes AO-f: function / while loop / two_guards; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_two_later_b198
-- fix_scopes AO-f: function / while loop / two_later; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_nested_if_b199
-- fix_scopes AO-f: function / while loop / nested_if; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_while_nested_if_b198
-- fix_scopes AO-f: function / while loop / nested_if; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	local turn = 0
	while turn < 2 do
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_root_b199
-- fix_scopes AO-f: function / forin loop / root; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_root_b198
-- fix_scopes AO-f: function / forin loop / root; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_two_guards_b199
-- fix_scopes AO-f: function / forin loop / two_guards; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_two_guards_b198
-- fix_scopes AO-f: function / forin loop / two_guards; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_two_later_b198
-- fix_scopes AO-f: function / forin loop / two_later; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_nested_if_b199
-- fix_scopes AO-f: function / forin loop / nested_if; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_forin_nested_if_b198
-- fix_scopes AO-f: function / forin loop / nested_if; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	for turn in ipairs(data) do
		if turn > 2 then break end
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	end
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_root_b199
-- fix_scopes AO-f: function / repeat loop / root; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_root_b198
-- fix_scopes AO-f: function / repeat loop / root; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_two_guards_b199
-- fix_scopes AO-f: function / repeat loop / two_guards; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_two_guards_b198
-- fix_scopes AO-f: function / repeat loop / two_guards; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 3 and turn == 2 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_two_later_b198
-- fix_scopes AO-f: function / repeat loop / two_later; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice == 2 and turn == 2 then return a, b end
		end
		do
			local c = data[3]
			local d = c + 1
			print(c, d)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_nested_if_b199
-- fix_scopes AO-f: function / repeat loop / nested_if; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
end
local values = {}
for i = 1, 195 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_function_repeat_nested_if_b198
-- fix_scopes AO-f: function / repeat loop / nested_if; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
	local turn = 0
	repeat
		turn += 1
		do
			local a = data[1]
			local b = data[2]
			print(a, b)
			if choice == 1 and turn == 1 then continue end
			if choice >= 2 then
				if choice == 2 and turn == 2 then return a, b end
			end
		end
		do
			local c = data[3]
			print(c)
		end
	until turn >= 2
	return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
end
local values = {}
for i = 1, 194 do values[i] = i end
for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end

--== AOF_chunk_for_root_b199
-- fix_scopes AO-f: chunk / for loop / root; source peak 199 active locals (194 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local pad194 = data[1] + 193
for turn = 1, 2 do
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194))))

--== AOF_chunk_for_root_b198
-- fix_scopes AO-f: chunk / for loop / root; source peak 198 active locals (193 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
for turn = 1, 2 do
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + pad193)))

--== AOF_chunk_while_root_b199
-- fix_scopes AO-f: chunk / while loop / root; source peak 199 active locals (194 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local pad194 = data[1] + 193
local turn = 0
while turn < 2 do
	turn += 1
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194))))

--== AOF_chunk_while_root_b198
-- fix_scopes AO-f: chunk / while loop / root; source peak 198 active locals (193 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local turn = 0
while turn < 2 do
	turn += 1
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + pad193)))

--== AOF_chunk_forin_root_b199
-- fix_scopes AO-f: chunk / forin loop / root; source peak 199 active locals (194 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local pad194 = data[1] + 193
for turn in ipairs(data) do
	if turn > 2 then break end
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194))))

--== AOF_chunk_forin_root_b198
-- fix_scopes AO-f: chunk / forin loop / root; source peak 198 active locals (193 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
for turn in ipairs(data) do
	if turn > 2 then break end
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
end
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + pad193)))

--== AOF_chunk_repeat_root_b199
-- fix_scopes AO-f: chunk / repeat loop / root; source peak 199 active locals (194 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local pad194 = data[1] + 193
local turn = 0
repeat
	turn += 1
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
until turn >= 2
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194))))

--== AOF_chunk_repeat_root_b198
-- fix_scopes AO-f: chunk / repeat loop / root; source peak 198 active locals (193 padding locals; 196 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local choice = tonumber(... or 2) or 2
local pad1 = data[1] + 0
local pad2 = data[1] + 1
local pad3 = data[1] + 2
local pad4 = data[1] + 3
local pad5 = data[1] + 4
local pad6 = data[1] + 5
local pad7 = data[1] + 6
local pad8 = data[1] + 7
local pad9 = data[1] + 8
local pad10 = data[1] + 9
local pad11 = data[1] + 10
local pad12 = data[1] + 11
local pad13 = data[1] + 12
local pad14 = data[1] + 13
local pad15 = data[1] + 14
local pad16 = data[1] + 15
local pad17 = data[1] + 16
local pad18 = data[1] + 17
local pad19 = data[1] + 18
local pad20 = data[1] + 19
local pad21 = data[1] + 20
local pad22 = data[1] + 21
local pad23 = data[1] + 22
local pad24 = data[1] + 23
local pad25 = data[1] + 24
local pad26 = data[1] + 25
local pad27 = data[1] + 26
local pad28 = data[1] + 27
local pad29 = data[1] + 28
local pad30 = data[1] + 29
local pad31 = data[1] + 30
local pad32 = data[1] + 31
local pad33 = data[1] + 32
local pad34 = data[1] + 33
local pad35 = data[1] + 34
local pad36 = data[1] + 35
local pad37 = data[1] + 36
local pad38 = data[1] + 37
local pad39 = data[1] + 38
local pad40 = data[1] + 39
local pad41 = data[1] + 40
local pad42 = data[1] + 41
local pad43 = data[1] + 42
local pad44 = data[1] + 43
local pad45 = data[1] + 44
local pad46 = data[1] + 45
local pad47 = data[1] + 46
local pad48 = data[1] + 47
local pad49 = data[1] + 48
local pad50 = data[1] + 49
local pad51 = data[1] + 50
local pad52 = data[1] + 51
local pad53 = data[1] + 52
local pad54 = data[1] + 53
local pad55 = data[1] + 54
local pad56 = data[1] + 55
local pad57 = data[1] + 56
local pad58 = data[1] + 57
local pad59 = data[1] + 58
local pad60 = data[1] + 59
local pad61 = data[1] + 60
local pad62 = data[1] + 61
local pad63 = data[1] + 62
local pad64 = data[1] + 63
local pad65 = data[1] + 64
local pad66 = data[1] + 65
local pad67 = data[1] + 66
local pad68 = data[1] + 67
local pad69 = data[1] + 68
local pad70 = data[1] + 69
local pad71 = data[1] + 70
local pad72 = data[1] + 71
local pad73 = data[1] + 72
local pad74 = data[1] + 73
local pad75 = data[1] + 74
local pad76 = data[1] + 75
local pad77 = data[1] + 76
local pad78 = data[1] + 77
local pad79 = data[1] + 78
local pad80 = data[1] + 79
local pad81 = data[1] + 80
local pad82 = data[1] + 81
local pad83 = data[1] + 82
local pad84 = data[1] + 83
local pad85 = data[1] + 84
local pad86 = data[1] + 85
local pad87 = data[1] + 86
local pad88 = data[1] + 87
local pad89 = data[1] + 88
local pad90 = data[1] + 89
local pad91 = data[1] + 90
local pad92 = data[1] + 91
local pad93 = data[1] + 92
local pad94 = data[1] + 93
local pad95 = data[1] + 94
local pad96 = data[1] + 95
local pad97 = data[1] + 96
local pad98 = data[1] + 97
local pad99 = data[1] + 98
local pad100 = data[1] + 99
local pad101 = data[1] + 100
local pad102 = data[1] + 101
local pad103 = data[1] + 102
local pad104 = data[1] + 103
local pad105 = data[1] + 104
local pad106 = data[1] + 105
local pad107 = data[1] + 106
local pad108 = data[1] + 107
local pad109 = data[1] + 108
local pad110 = data[1] + 109
local pad111 = data[1] + 110
local pad112 = data[1] + 111
local pad113 = data[1] + 112
local pad114 = data[1] + 113
local pad115 = data[1] + 114
local pad116 = data[1] + 115
local pad117 = data[1] + 116
local pad118 = data[1] + 117
local pad119 = data[1] + 118
local pad120 = data[1] + 119
local pad121 = data[1] + 120
local pad122 = data[1] + 121
local pad123 = data[1] + 122
local pad124 = data[1] + 123
local pad125 = data[1] + 124
local pad126 = data[1] + 125
local pad127 = data[1] + 126
local pad128 = data[1] + 127
local pad129 = data[1] + 128
local pad130 = data[1] + 129
local pad131 = data[1] + 130
local pad132 = data[1] + 131
local pad133 = data[1] + 132
local pad134 = data[1] + 133
local pad135 = data[1] + 134
local pad136 = data[1] + 135
local pad137 = data[1] + 136
local pad138 = data[1] + 137
local pad139 = data[1] + 138
local pad140 = data[1] + 139
local pad141 = data[1] + 140
local pad142 = data[1] + 141
local pad143 = data[1] + 142
local pad144 = data[1] + 143
local pad145 = data[1] + 144
local pad146 = data[1] + 145
local pad147 = data[1] + 146
local pad148 = data[1] + 147
local pad149 = data[1] + 148
local pad150 = data[1] + 149
local pad151 = data[1] + 150
local pad152 = data[1] + 151
local pad153 = data[1] + 152
local pad154 = data[1] + 153
local pad155 = data[1] + 154
local pad156 = data[1] + 155
local pad157 = data[1] + 156
local pad158 = data[1] + 157
local pad159 = data[1] + 158
local pad160 = data[1] + 159
local pad161 = data[1] + 160
local pad162 = data[1] + 161
local pad163 = data[1] + 162
local pad164 = data[1] + 163
local pad165 = data[1] + 164
local pad166 = data[1] + 165
local pad167 = data[1] + 166
local pad168 = data[1] + 167
local pad169 = data[1] + 168
local pad170 = data[1] + 169
local pad171 = data[1] + 170
local pad172 = data[1] + 171
local pad173 = data[1] + 172
local pad174 = data[1] + 173
local pad175 = data[1] + 174
local pad176 = data[1] + 175
local pad177 = data[1] + 176
local pad178 = data[1] + 177
local pad179 = data[1] + 178
local pad180 = data[1] + 179
local pad181 = data[1] + 180
local pad182 = data[1] + 181
local pad183 = data[1] + 182
local pad184 = data[1] + 183
local pad185 = data[1] + 184
local pad186 = data[1] + 185
local pad187 = data[1] + 186
local pad188 = data[1] + 187
local pad189 = data[1] + 188
local pad190 = data[1] + 189
local pad191 = data[1] + 190
local pad192 = data[1] + 191
local pad193 = data[1] + 192
local turn = 0
repeat
	turn += 1
	do
		local a = data[1]
		local b = data[2]
		print(a, b)
		if choice == 1 and turn == 1 then continue end
		if choice == 2 and turn == 2 then return a, b end
	end
	do
		local c = data[3]
		print(c)
	end
until turn >= 2
print(((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + pad193)))

--== AOF_nested_for_root_b199
-- fix_scopes AO-f: nested / for loop / root; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
		for turn = 1, 2 do
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
	end
	local values = {}
	for i = 1, 195 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_for_root_b198
-- fix_scopes AO-f: nested / for loop / root; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
		for turn = 1, 2 do
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
	end
	local values = {}
	for i = 1, 194 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_while_root_b199
-- fix_scopes AO-f: nested / while loop / root; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
		local turn = 0
		while turn < 2 do
			turn += 1
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
	end
	local values = {}
	for i = 1, 195 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_while_root_b198
-- fix_scopes AO-f: nested / while loop / root; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
		local turn = 0
		while turn < 2 do
			turn += 1
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
	end
	local values = {}
	for i = 1, 194 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_forin_root_b199
-- fix_scopes AO-f: nested / forin loop / root; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
		for turn in ipairs(data) do
			if turn > 2 then break end
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
	end
	local values = {}
	for i = 1, 195 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_forin_root_b198
-- fix_scopes AO-f: nested / forin loop / root; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
		for turn in ipairs(data) do
			if turn > 2 then break end
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		end
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
	end
	local values = {}
	for i = 1, 194 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_repeat_root_b199
-- fix_scopes AO-f: nested / repeat loop / root; source peak 199 active locals (195 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194, pad195)
		local turn = 0
		repeat
			turn += 1
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		until turn >= 2
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + ((pad193 + pad194) + pad195)))
	end
	local values = {}
	for i = 1, 195 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AOF_nested_repeat_root_b198
-- fix_scopes AO-f: nested / repeat loop / root; source peak 198 active locals (194 padding locals; 197 does not compile). normal mode: D1.2 eb49b832 fails none; AO-f fails none.
local data = {17, 29, 41}
local function outer(x)
	local function exercise(choice, pad1, pad2, pad3, pad4, pad5, pad6, pad7, pad8, pad9, pad10, pad11, pad12, pad13, pad14, pad15, pad16, pad17, pad18, pad19, pad20, pad21, pad22, pad23, pad24, pad25, pad26, pad27, pad28, pad29, pad30, pad31, pad32, pad33, pad34, pad35, pad36, pad37, pad38, pad39, pad40, pad41, pad42, pad43, pad44, pad45, pad46, pad47, pad48, pad49, pad50, pad51, pad52, pad53, pad54, pad55, pad56, pad57, pad58, pad59, pad60, pad61, pad62, pad63, pad64, pad65, pad66, pad67, pad68, pad69, pad70, pad71, pad72, pad73, pad74, pad75, pad76, pad77, pad78, pad79, pad80, pad81, pad82, pad83, pad84, pad85, pad86, pad87, pad88, pad89, pad90, pad91, pad92, pad93, pad94, pad95, pad96, pad97, pad98, pad99, pad100, pad101, pad102, pad103, pad104, pad105, pad106, pad107, pad108, pad109, pad110, pad111, pad112, pad113, pad114, pad115, pad116, pad117, pad118, pad119, pad120, pad121, pad122, pad123, pad124, pad125, pad126, pad127, pad128, pad129, pad130, pad131, pad132, pad133, pad134, pad135, pad136, pad137, pad138, pad139, pad140, pad141, pad142, pad143, pad144, pad145, pad146, pad147, pad148, pad149, pad150, pad151, pad152, pad153, pad154, pad155, pad156, pad157, pad158, pad159, pad160, pad161, pad162, pad163, pad164, pad165, pad166, pad167, pad168, pad169, pad170, pad171, pad172, pad173, pad174, pad175, pad176, pad177, pad178, pad179, pad180, pad181, pad182, pad183, pad184, pad185, pad186, pad187, pad188, pad189, pad190, pad191, pad192, pad193, pad194)
		local turn = 0
		repeat
			turn += 1
			do
				local a = data[1]
				local b = data[2]
				print(a, b)
				if choice == 1 and turn == 1 then continue end
				if choice == 2 and turn == 2 then return a, b end
			end
			do
				local c = data[3]
				print(c)
			end
		until turn >= 2
		return ((((((((pad1 + pad2) + (pad3 + pad4)) + ((pad5 + pad6) + (pad7 + pad8))) + (((pad9 + pad10) + (pad11 + pad12)) + ((pad13 + pad14) + (pad15 + pad16)))) + ((((pad17 + pad18) + (pad19 + pad20)) + ((pad21 + pad22) + (pad23 + pad24))) + (((pad25 + pad26) + (pad27 + pad28)) + ((pad29 + pad30) + (pad31 + pad32))))) + (((((pad33 + pad34) + (pad35 + pad36)) + ((pad37 + pad38) + (pad39 + pad40))) + (((pad41 + pad42) + (pad43 + pad44)) + ((pad45 + pad46) + (pad47 + pad48)))) + ((((pad49 + pad50) + (pad51 + pad52)) + ((pad53 + pad54) + (pad55 + pad56))) + (((pad57 + pad58) + (pad59 + pad60)) + ((pad61 + pad62) + (pad63 + pad64)))))) + ((((((pad65 + pad66) + (pad67 + pad68)) + ((pad69 + pad70) + (pad71 + pad72))) + (((pad73 + pad74) + (pad75 + pad76)) + ((pad77 + pad78) + (pad79 + pad80)))) + ((((pad81 + pad82) + (pad83 + pad84)) + ((pad85 + pad86) + (pad87 + pad88))) + (((pad89 + pad90) + (pad91 + pad92)) + ((pad93 + pad94) + (pad95 + pad96))))) + (((((pad97 + pad98) + (pad99 + pad100)) + ((pad101 + pad102) + (pad103 + pad104))) + (((pad105 + pad106) + (pad107 + pad108)) + ((pad109 + pad110) + (pad111 + pad112)))) + ((((pad113 + pad114) + (pad115 + pad116)) + ((pad117 + pad118) + (pad119 + pad120))) + (((pad121 + pad122) + (pad123 + pad124)) + ((pad125 + pad126) + (pad127 + pad128))))))) + (((((((pad129 + pad130) + (pad131 + pad132)) + ((pad133 + pad134) + (pad135 + pad136))) + (((pad137 + pad138) + (pad139 + pad140)) + ((pad141 + pad142) + (pad143 + pad144)))) + ((((pad145 + pad146) + (pad147 + pad148)) + ((pad149 + pad150) + (pad151 + pad152))) + (((pad153 + pad154) + (pad155 + pad156)) + ((pad157 + pad158) + (pad159 + pad160))))) + (((((pad161 + pad162) + (pad163 + pad164)) + ((pad165 + pad166) + (pad167 + pad168))) + (((pad169 + pad170) + (pad171 + pad172)) + ((pad173 + pad174) + (pad175 + pad176)))) + ((((pad177 + pad178) + (pad179 + pad180)) + ((pad181 + pad182) + (pad183 + pad184))) + (((pad185 + pad186) + (pad187 + pad188)) + ((pad189 + pad190) + (pad191 + pad192)))))) + (pad193 + pad194)))
	end
	local values = {}
	for i = 1, 194 do values[i] = i + x end
	for choice = 0, 3 do print(choice, exercise(choice, table.unpack(values))) end
end
outer(1)

--== AO_RV_T17_200_params_while_trigger
-- Ledger row AO, instance AO-b (lead 2026-11-03 00:00; owner fix_p, next scope): rev_fix_p PRE2 -- `local cond` /
-- `local v3` added at 199-200 locals. Source: rev_fix_p, branch archived-review commit 5d60f5e,
-- tasks/rev_fix_p/out/review_tests.luau.
-- 200 parameters (the local limit): no other local fits; P trigger in a while loop; params captured and written
local function g(n)
	return n // 7
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 3 then
			return i, i * i
		end
	end
end})
local fs = {}
local big
big = function(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p55, p56, p57, p58, p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69, p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93, p94, p95, p96, p97, p98, p99, p100, p101, p102, p103, p104, p105, p106, p107, p108, p109, p110, p111, p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127, p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146, p147, p148, p149, p150, p151, p152, p153, p154, p155, p156, p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168, p169, p170, p171, p172, p173, p174, p175, p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197, p198, p199)
	p0 = 0
	while p0 < 4 do
		p0 += 1
		if p0 == 9 or (if p3 ~= p0 then p0 else p5) > g(20) then
			print("then", p0)
			fs[#fs + 1] = function()
				return p199 + p0
			end
		elseif p0 == 2 then
			print("elseif", p0)
		end
		print("after", p0, p1 + p198)
	end
	p1 = p1 + 1000
	return p0, p1, p199, fs[1] and fs[1]()
end
print(pcall(big, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199))
print(fs[1] and fs[1](), #fs)

--== AO_RV_T18_199_params_numeric_and_generic_for
-- Ledger row AO, instance AO-b (lead 2026-11-03 00:00; owner fix_p, next scope): rev_fix_p PRE2 -- `local cond` /
-- `local v3` added at 199-200 locals. Source: rev_fix_p, branch archived-review commit 5d60f5e,
-- tasks/rev_fix_p/out/review_tests.luau.
-- 199 parameters + one loop variable at a time: numeric for with string/variable bounds and a generic for over __iter
local function g(n)
	return n // 7
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 3 then
			return i, i * i
		end
	end
end})
local big
big = function(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p55, p56, p57, p58, p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69, p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93, p94, p95, p96, p97, p98, p99, p100, p101, p102, p103, p104, p105, p106, p107, p108, p109, p110, p111, p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127, p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146, p147, p148, p149, p150, p151, p152, p153, p154, p155, p156, p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168, p169, p170, p171, p172, p173, p174, p175, p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197, p198)
	for k = p1, p4 do
		if k == 9 or (if p3 ~= k then k else p5) > g(20) then
			print("then", k)
		elseif k == 2 then
			print("elseif", k)
		end
		print("after", k)
	end
	for i in Iter do
		p0 += i * 2
	end
	for k = p7, p2, -p1 do
		p0 += k
	end
	return p0, p198
end
print(pcall(big, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198))
print(pcall(big, 0, "1", 2, 2, "4", 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198))

--== AO_RV_T19_199_params_vararg
-- Ledger row AO, instance AO-b (lead 2026-11-03 00:00; owner fix_p, next scope): rev_fix_p PRE2 -- `local cond` /
-- `local v3` added at 199-200 locals. Source: rev_fix_p, branch archived-review commit 5d60f5e,
-- tasks/rev_fix_p/out/review_tests.luau.
-- 199 named parameters plus `...`: select("#", ...) and ... must see only the extra arguments
local function g(n)
	return n // 7
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 3 then
			return i, i * i
		end
	end
end})
local big
big = function(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p55, p56, p57, p58, p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69, p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93, p94, p95, p96, p97, p98, p99, p100, p101, p102, p103, p104, p105, p106, p107, p108, p109, p110, p111, p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127, p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146, p147, p148, p149, p150, p151, p152, p153, p154, p155, p156, p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168, p169, p170, p171, p172, p173, p174, p175, p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197, p198, ...)
	p0 = 0
	while p0 < 4 do
		p0 += 1
		if p0 == 9 or (if p3 ~= p0 then p0 else p5) > g(20) then
			print("then", p0, select("#", ...))
		elseif p0 == 2 then
			print("elseif", p0)
		end
		print("after", p0, ...)
	end
	return select("#", ...), ...
end
print(big(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, "a", nil, "c", nil))
print(big(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198))

--== AO_R5_89_199_params_while_capture
-- AO-b: an extra condition temporary alongside 199 parameters can exhaust the local limit.
local fs = {}
local function g(n)
	return n
end
local function big(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49, p50, p51, p52, p53, p54, p55, p56, p57, p58, p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69, p70, p71, p72, p73, p74, p75, p76, p77, p78, p79, p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93, p94, p95, p96, p97, p98, p99, p100, p101, p102, p103, p104, p105, p106, p107, p108, p109, p110, p111, p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127, p128, p129, p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146, p147, p148, p149, p150, p151, p152, p153, p154, p155, p156, p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168, p169, p170, p171, p172, p173, p174, p175, p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197, p198)
	while p0 < 4 do
		if p0 == 9 or (if p3 ~= p0 then p0 else p5) > g(20) then
			fs[#fs + 1] = function() return p198 + p0 end
		elseif p0 == 2 then
			print("elseif", p0)
		end
		print("after", p0, p1 + p197)
		p0 += 1
	end
end
local args = table.create(199, 1)
args[1], args[4], args[6], args[199] = 0, 1, 21, 198
big(table.unpack(args))
for _, f in fs do
	print("captured", f())
end
