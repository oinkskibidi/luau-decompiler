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
