--== DP2_mixed_split_197_live
-- Issue #74: a multiple assignment that declares two locals at once. In
-- the branch, t takes the register of the dead local in the do block (a
-- nested split from the earlier variable) and u takes a fresh register (a
-- new target), as in the mixed assignment of fuzz_r3b seed 161. Three
-- parameters and 194 tables stay live across the branch (197 locals), so
-- the original peaks at 199 in the branch. The output reaches 200 if the
-- earlier local is still in scope where both targets are declared.
local function f(p, q, take)
	local hold0 = {0}
	print(hold0[1])
	local hold1 = {1}
	print(hold1[1])
	local hold2 = {2}
	print(hold2[1])
	local hold3 = {3}
	print(hold3[1])
	local hold4 = {4}
	print(hold4[1])
	local hold5 = {5}
	print(hold5[1])
	local hold6 = {6}
	print(hold6[1])
	local hold7 = {7}
	print(hold7[1])
	local hold8 = {8}
	print(hold8[1])
	local hold9 = {9}
	print(hold9[1])
	local hold10 = {10}
	print(hold10[1])
	local hold11 = {11}
	print(hold11[1])
	local hold12 = {12}
	print(hold12[1])
	local hold13 = {13}
	print(hold13[1])
	local hold14 = {14}
	print(hold14[1])
	local hold15 = {15}
	print(hold15[1])
	local hold16 = {16}
	print(hold16[1])
	local hold17 = {17}
	print(hold17[1])
	local hold18 = {18}
	print(hold18[1])
	local hold19 = {19}
	print(hold19[1])
	local hold20 = {20}
	print(hold20[1])
	local hold21 = {21}
	print(hold21[1])
	local hold22 = {22}
	print(hold22[1])
	local hold23 = {23}
	print(hold23[1])
	local hold24 = {24}
	print(hold24[1])
	local hold25 = {25}
	print(hold25[1])
	local hold26 = {26}
	print(hold26[1])
	local hold27 = {27}
	print(hold27[1])
	local hold28 = {28}
	print(hold28[1])
	local hold29 = {29}
	print(hold29[1])
	local hold30 = {30}
	print(hold30[1])
	local hold31 = {31}
	print(hold31[1])
	local hold32 = {32}
	print(hold32[1])
	local hold33 = {33}
	print(hold33[1])
	local hold34 = {34}
	print(hold34[1])
	local hold35 = {35}
	print(hold35[1])
	local hold36 = {36}
	print(hold36[1])
	local hold37 = {37}
	print(hold37[1])
	local hold38 = {38}
	print(hold38[1])
	local hold39 = {39}
	print(hold39[1])
	local hold40 = {40}
	print(hold40[1])
	local hold41 = {41}
	print(hold41[1])
	local hold42 = {42}
	print(hold42[1])
	local hold43 = {43}
	print(hold43[1])
	local hold44 = {44}
	print(hold44[1])
	local hold45 = {45}
	print(hold45[1])
	local hold46 = {46}
	print(hold46[1])
	local hold47 = {47}
	print(hold47[1])
	local hold48 = {48}
	print(hold48[1])
	local hold49 = {49}
	print(hold49[1])
	local hold50 = {50}
	print(hold50[1])
	local hold51 = {51}
	print(hold51[1])
	local hold52 = {52}
	print(hold52[1])
	local hold53 = {53}
	print(hold53[1])
	local hold54 = {54}
	print(hold54[1])
	local hold55 = {55}
	print(hold55[1])
	local hold56 = {56}
	print(hold56[1])
	local hold57 = {57}
	print(hold57[1])
	local hold58 = {58}
	print(hold58[1])
	local hold59 = {59}
	print(hold59[1])
	local hold60 = {60}
	print(hold60[1])
	local hold61 = {61}
	print(hold61[1])
	local hold62 = {62}
	print(hold62[1])
	local hold63 = {63}
	print(hold63[1])
	local hold64 = {64}
	print(hold64[1])
	local hold65 = {65}
	print(hold65[1])
	local hold66 = {66}
	print(hold66[1])
	local hold67 = {67}
	print(hold67[1])
	local hold68 = {68}
	print(hold68[1])
	local hold69 = {69}
	print(hold69[1])
	local hold70 = {70}
	print(hold70[1])
	local hold71 = {71}
	print(hold71[1])
	local hold72 = {72}
	print(hold72[1])
	local hold73 = {73}
	print(hold73[1])
	local hold74 = {74}
	print(hold74[1])
	local hold75 = {75}
	print(hold75[1])
	local hold76 = {76}
	print(hold76[1])
	local hold77 = {77}
	print(hold77[1])
	local hold78 = {78}
	print(hold78[1])
	local hold79 = {79}
	print(hold79[1])
	local hold80 = {80}
	print(hold80[1])
	local hold81 = {81}
	print(hold81[1])
	local hold82 = {82}
	print(hold82[1])
	local hold83 = {83}
	print(hold83[1])
	local hold84 = {84}
	print(hold84[1])
	local hold85 = {85}
	print(hold85[1])
	local hold86 = {86}
	print(hold86[1])
	local hold87 = {87}
	print(hold87[1])
	local hold88 = {88}
	print(hold88[1])
	local hold89 = {89}
	print(hold89[1])
	local hold90 = {90}
	print(hold90[1])
	local hold91 = {91}
	print(hold91[1])
	local hold92 = {92}
	print(hold92[1])
	local hold93 = {93}
	print(hold93[1])
	local hold94 = {94}
	print(hold94[1])
	local hold95 = {95}
	print(hold95[1])
	local hold96 = {96}
	print(hold96[1])
	local hold97 = {97}
	print(hold97[1])
	local hold98 = {98}
	print(hold98[1])
	local hold99 = {99}
	print(hold99[1])
	local hold100 = {100}
	print(hold100[1])
	local hold101 = {101}
	print(hold101[1])
	local hold102 = {102}
	print(hold102[1])
	local hold103 = {103}
	print(hold103[1])
	local hold104 = {104}
	print(hold104[1])
	local hold105 = {105}
	print(hold105[1])
	local hold106 = {106}
	print(hold106[1])
	local hold107 = {107}
	print(hold107[1])
	local hold108 = {108}
	print(hold108[1])
	local hold109 = {109}
	print(hold109[1])
	local hold110 = {110}
	print(hold110[1])
	local hold111 = {111}
	print(hold111[1])
	local hold112 = {112}
	print(hold112[1])
	local hold113 = {113}
	print(hold113[1])
	local hold114 = {114}
	print(hold114[1])
	local hold115 = {115}
	print(hold115[1])
	local hold116 = {116}
	print(hold116[1])
	local hold117 = {117}
	print(hold117[1])
	local hold118 = {118}
	print(hold118[1])
	local hold119 = {119}
	print(hold119[1])
	local hold120 = {120}
	print(hold120[1])
	local hold121 = {121}
	print(hold121[1])
	local hold122 = {122}
	print(hold122[1])
	local hold123 = {123}
	print(hold123[1])
	local hold124 = {124}
	print(hold124[1])
	local hold125 = {125}
	print(hold125[1])
	local hold126 = {126}
	print(hold126[1])
	local hold127 = {127}
	print(hold127[1])
	local hold128 = {128}
	print(hold128[1])
	local hold129 = {129}
	print(hold129[1])
	local hold130 = {130}
	print(hold130[1])
	local hold131 = {131}
	print(hold131[1])
	local hold132 = {132}
	print(hold132[1])
	local hold133 = {133}
	print(hold133[1])
	local hold134 = {134}
	print(hold134[1])
	local hold135 = {135}
	print(hold135[1])
	local hold136 = {136}
	print(hold136[1])
	local hold137 = {137}
	print(hold137[1])
	local hold138 = {138}
	print(hold138[1])
	local hold139 = {139}
	print(hold139[1])
	local hold140 = {140}
	print(hold140[1])
	local hold141 = {141}
	print(hold141[1])
	local hold142 = {142}
	print(hold142[1])
	local hold143 = {143}
	print(hold143[1])
	local hold144 = {144}
	print(hold144[1])
	local hold145 = {145}
	print(hold145[1])
	local hold146 = {146}
	print(hold146[1])
	local hold147 = {147}
	print(hold147[1])
	local hold148 = {148}
	print(hold148[1])
	local hold149 = {149}
	print(hold149[1])
	local hold150 = {150}
	print(hold150[1])
	local hold151 = {151}
	print(hold151[1])
	local hold152 = {152}
	print(hold152[1])
	local hold153 = {153}
	print(hold153[1])
	local hold154 = {154}
	print(hold154[1])
	local hold155 = {155}
	print(hold155[1])
	local hold156 = {156}
	print(hold156[1])
	local hold157 = {157}
	print(hold157[1])
	local hold158 = {158}
	print(hold158[1])
	local hold159 = {159}
	print(hold159[1])
	local hold160 = {160}
	print(hold160[1])
	local hold161 = {161}
	print(hold161[1])
	local hold162 = {162}
	print(hold162[1])
	local hold163 = {163}
	print(hold163[1])
	local hold164 = {164}
	print(hold164[1])
	local hold165 = {165}
	print(hold165[1])
	local hold166 = {166}
	print(hold166[1])
	local hold167 = {167}
	print(hold167[1])
	local hold168 = {168}
	print(hold168[1])
	local hold169 = {169}
	print(hold169[1])
	local hold170 = {170}
	print(hold170[1])
	local hold171 = {171}
	print(hold171[1])
	local hold172 = {172}
	print(hold172[1])
	local hold173 = {173}
	print(hold173[1])
	local hold174 = {174}
	print(hold174[1])
	local hold175 = {175}
	print(hold175[1])
	local hold176 = {176}
	print(hold176[1])
	local hold177 = {177}
	print(hold177[1])
	local hold178 = {178}
	print(hold178[1])
	local hold179 = {179}
	print(hold179[1])
	local hold180 = {180}
	print(hold180[1])
	local hold181 = {181}
	print(hold181[1])
	local hold182 = {182}
	print(hold182[1])
	local hold183 = {183}
	print(hold183[1])
	local hold184 = {184}
	print(hold184[1])
	local hold185 = {185}
	print(hold185[1])
	local hold186 = {186}
	print(hold186[1])
	local hold187 = {187}
	print(hold187[1])
	local hold188 = {188}
	print(hold188[1])
	local hold189 = {189}
	print(hold189[1])
	local hold190 = {190}
	print(hold190[1])
	local hold191 = {191}
	print(hold191[1])
	local hold192 = {192}
	print(hold192[1])
	local hold193 = {193}
	print(hold193[1])
	do
		local dead = q .. "!"
		print(dead)
	end
	if take then
		local t, u = q, p
		u, t, p = p, u / (-2), t
		print(t, u, t, u)
	end
	print(p, q)
	print(hold0[1])
	print(hold1[1])
	print(hold2[1])
	print(hold3[1])
	print(hold4[1])
	print(hold5[1])
	print(hold6[1])
	print(hold7[1])
	print(hold8[1])
	print(hold9[1])
	print(hold10[1])
	print(hold11[1])
	print(hold12[1])
	print(hold13[1])
	print(hold14[1])
	print(hold15[1])
	print(hold16[1])
	print(hold17[1])
	print(hold18[1])
	print(hold19[1])
	print(hold20[1])
	print(hold21[1])
	print(hold22[1])
	print(hold23[1])
	print(hold24[1])
	print(hold25[1])
	print(hold26[1])
	print(hold27[1])
	print(hold28[1])
	print(hold29[1])
	print(hold30[1])
	print(hold31[1])
	print(hold32[1])
	print(hold33[1])
	print(hold34[1])
	print(hold35[1])
	print(hold36[1])
	print(hold37[1])
	print(hold38[1])
	print(hold39[1])
	print(hold40[1])
	print(hold41[1])
	print(hold42[1])
	print(hold43[1])
	print(hold44[1])
	print(hold45[1])
	print(hold46[1])
	print(hold47[1])
	print(hold48[1])
	print(hold49[1])
	print(hold50[1])
	print(hold51[1])
	print(hold52[1])
	print(hold53[1])
	print(hold54[1])
	print(hold55[1])
	print(hold56[1])
	print(hold57[1])
	print(hold58[1])
	print(hold59[1])
	print(hold60[1])
	print(hold61[1])
	print(hold62[1])
	print(hold63[1])
	print(hold64[1])
	print(hold65[1])
	print(hold66[1])
	print(hold67[1])
	print(hold68[1])
	print(hold69[1])
	print(hold70[1])
	print(hold71[1])
	print(hold72[1])
	print(hold73[1])
	print(hold74[1])
	print(hold75[1])
	print(hold76[1])
	print(hold77[1])
	print(hold78[1])
	print(hold79[1])
	print(hold80[1])
	print(hold81[1])
	print(hold82[1])
	print(hold83[1])
	print(hold84[1])
	print(hold85[1])
	print(hold86[1])
	print(hold87[1])
	print(hold88[1])
	print(hold89[1])
	print(hold90[1])
	print(hold91[1])
	print(hold92[1])
	print(hold93[1])
	print(hold94[1])
	print(hold95[1])
	print(hold96[1])
	print(hold97[1])
	print(hold98[1])
	print(hold99[1])
	print(hold100[1])
	print(hold101[1])
	print(hold102[1])
	print(hold103[1])
	print(hold104[1])
	print(hold105[1])
	print(hold106[1])
	print(hold107[1])
	print(hold108[1])
	print(hold109[1])
	print(hold110[1])
	print(hold111[1])
	print(hold112[1])
	print(hold113[1])
	print(hold114[1])
	print(hold115[1])
	print(hold116[1])
	print(hold117[1])
	print(hold118[1])
	print(hold119[1])
	print(hold120[1])
	print(hold121[1])
	print(hold122[1])
	print(hold123[1])
	print(hold124[1])
	print(hold125[1])
	print(hold126[1])
	print(hold127[1])
	print(hold128[1])
	print(hold129[1])
	print(hold130[1])
	print(hold131[1])
	print(hold132[1])
	print(hold133[1])
	print(hold134[1])
	print(hold135[1])
	print(hold136[1])
	print(hold137[1])
	print(hold138[1])
	print(hold139[1])
	print(hold140[1])
	print(hold141[1])
	print(hold142[1])
	print(hold143[1])
	print(hold144[1])
	print(hold145[1])
	print(hold146[1])
	print(hold147[1])
	print(hold148[1])
	print(hold149[1])
	print(hold150[1])
	print(hold151[1])
	print(hold152[1])
	print(hold153[1])
	print(hold154[1])
	print(hold155[1])
	print(hold156[1])
	print(hold157[1])
	print(hold158[1])
	print(hold159[1])
	print(hold160[1])
	print(hold161[1])
	print(hold162[1])
	print(hold163[1])
	print(hold164[1])
	print(hold165[1])
	print(hold166[1])
	print(hold167[1])
	print(hold168[1])
	print(hold169[1])
	print(hold170[1])
	print(hold171[1])
	print(hold172[1])
	print(hold173[1])
	print(hold174[1])
	print(hold175[1])
	print(hold176[1])
	print(hold177[1])
	print(hold178[1])
	print(hold179[1])
	print(hold180[1])
	print(hold181[1])
	print(hold182[1])
	print(hold183[1])
	print(hold184[1])
	print(hold185[1])
	print(hold186[1])
	print(hold187[1])
	print(hold188[1])
	print(hold189[1])
	print(hold190[1])
	print(hold191[1])
	print(hold192[1])
	print(hold193[1])
end
f(3, 5, true)
f(7, 9, false)
--== DP2_mixed_split_198_live
-- As DP2_mixed_split_197_live with 195 tables: 198 live locals across the
-- branch and a peak of exactly 200. The output has to end the earlier
-- local before it declares both targets.
local function f(p, q, take)
	local hold0 = {0}
	print(hold0[1])
	local hold1 = {1}
	print(hold1[1])
	local hold2 = {2}
	print(hold2[1])
	local hold3 = {3}
	print(hold3[1])
	local hold4 = {4}
	print(hold4[1])
	local hold5 = {5}
	print(hold5[1])
	local hold6 = {6}
	print(hold6[1])
	local hold7 = {7}
	print(hold7[1])
	local hold8 = {8}
	print(hold8[1])
	local hold9 = {9}
	print(hold9[1])
	local hold10 = {10}
	print(hold10[1])
	local hold11 = {11}
	print(hold11[1])
	local hold12 = {12}
	print(hold12[1])
	local hold13 = {13}
	print(hold13[1])
	local hold14 = {14}
	print(hold14[1])
	local hold15 = {15}
	print(hold15[1])
	local hold16 = {16}
	print(hold16[1])
	local hold17 = {17}
	print(hold17[1])
	local hold18 = {18}
	print(hold18[1])
	local hold19 = {19}
	print(hold19[1])
	local hold20 = {20}
	print(hold20[1])
	local hold21 = {21}
	print(hold21[1])
	local hold22 = {22}
	print(hold22[1])
	local hold23 = {23}
	print(hold23[1])
	local hold24 = {24}
	print(hold24[1])
	local hold25 = {25}
	print(hold25[1])
	local hold26 = {26}
	print(hold26[1])
	local hold27 = {27}
	print(hold27[1])
	local hold28 = {28}
	print(hold28[1])
	local hold29 = {29}
	print(hold29[1])
	local hold30 = {30}
	print(hold30[1])
	local hold31 = {31}
	print(hold31[1])
	local hold32 = {32}
	print(hold32[1])
	local hold33 = {33}
	print(hold33[1])
	local hold34 = {34}
	print(hold34[1])
	local hold35 = {35}
	print(hold35[1])
	local hold36 = {36}
	print(hold36[1])
	local hold37 = {37}
	print(hold37[1])
	local hold38 = {38}
	print(hold38[1])
	local hold39 = {39}
	print(hold39[1])
	local hold40 = {40}
	print(hold40[1])
	local hold41 = {41}
	print(hold41[1])
	local hold42 = {42}
	print(hold42[1])
	local hold43 = {43}
	print(hold43[1])
	local hold44 = {44}
	print(hold44[1])
	local hold45 = {45}
	print(hold45[1])
	local hold46 = {46}
	print(hold46[1])
	local hold47 = {47}
	print(hold47[1])
	local hold48 = {48}
	print(hold48[1])
	local hold49 = {49}
	print(hold49[1])
	local hold50 = {50}
	print(hold50[1])
	local hold51 = {51}
	print(hold51[1])
	local hold52 = {52}
	print(hold52[1])
	local hold53 = {53}
	print(hold53[1])
	local hold54 = {54}
	print(hold54[1])
	local hold55 = {55}
	print(hold55[1])
	local hold56 = {56}
	print(hold56[1])
	local hold57 = {57}
	print(hold57[1])
	local hold58 = {58}
	print(hold58[1])
	local hold59 = {59}
	print(hold59[1])
	local hold60 = {60}
	print(hold60[1])
	local hold61 = {61}
	print(hold61[1])
	local hold62 = {62}
	print(hold62[1])
	local hold63 = {63}
	print(hold63[1])
	local hold64 = {64}
	print(hold64[1])
	local hold65 = {65}
	print(hold65[1])
	local hold66 = {66}
	print(hold66[1])
	local hold67 = {67}
	print(hold67[1])
	local hold68 = {68}
	print(hold68[1])
	local hold69 = {69}
	print(hold69[1])
	local hold70 = {70}
	print(hold70[1])
	local hold71 = {71}
	print(hold71[1])
	local hold72 = {72}
	print(hold72[1])
	local hold73 = {73}
	print(hold73[1])
	local hold74 = {74}
	print(hold74[1])
	local hold75 = {75}
	print(hold75[1])
	local hold76 = {76}
	print(hold76[1])
	local hold77 = {77}
	print(hold77[1])
	local hold78 = {78}
	print(hold78[1])
	local hold79 = {79}
	print(hold79[1])
	local hold80 = {80}
	print(hold80[1])
	local hold81 = {81}
	print(hold81[1])
	local hold82 = {82}
	print(hold82[1])
	local hold83 = {83}
	print(hold83[1])
	local hold84 = {84}
	print(hold84[1])
	local hold85 = {85}
	print(hold85[1])
	local hold86 = {86}
	print(hold86[1])
	local hold87 = {87}
	print(hold87[1])
	local hold88 = {88}
	print(hold88[1])
	local hold89 = {89}
	print(hold89[1])
	local hold90 = {90}
	print(hold90[1])
	local hold91 = {91}
	print(hold91[1])
	local hold92 = {92}
	print(hold92[1])
	local hold93 = {93}
	print(hold93[1])
	local hold94 = {94}
	print(hold94[1])
	local hold95 = {95}
	print(hold95[1])
	local hold96 = {96}
	print(hold96[1])
	local hold97 = {97}
	print(hold97[1])
	local hold98 = {98}
	print(hold98[1])
	local hold99 = {99}
	print(hold99[1])
	local hold100 = {100}
	print(hold100[1])
	local hold101 = {101}
	print(hold101[1])
	local hold102 = {102}
	print(hold102[1])
	local hold103 = {103}
	print(hold103[1])
	local hold104 = {104}
	print(hold104[1])
	local hold105 = {105}
	print(hold105[1])
	local hold106 = {106}
	print(hold106[1])
	local hold107 = {107}
	print(hold107[1])
	local hold108 = {108}
	print(hold108[1])
	local hold109 = {109}
	print(hold109[1])
	local hold110 = {110}
	print(hold110[1])
	local hold111 = {111}
	print(hold111[1])
	local hold112 = {112}
	print(hold112[1])
	local hold113 = {113}
	print(hold113[1])
	local hold114 = {114}
	print(hold114[1])
	local hold115 = {115}
	print(hold115[1])
	local hold116 = {116}
	print(hold116[1])
	local hold117 = {117}
	print(hold117[1])
	local hold118 = {118}
	print(hold118[1])
	local hold119 = {119}
	print(hold119[1])
	local hold120 = {120}
	print(hold120[1])
	local hold121 = {121}
	print(hold121[1])
	local hold122 = {122}
	print(hold122[1])
	local hold123 = {123}
	print(hold123[1])
	local hold124 = {124}
	print(hold124[1])
	local hold125 = {125}
	print(hold125[1])
	local hold126 = {126}
	print(hold126[1])
	local hold127 = {127}
	print(hold127[1])
	local hold128 = {128}
	print(hold128[1])
	local hold129 = {129}
	print(hold129[1])
	local hold130 = {130}
	print(hold130[1])
	local hold131 = {131}
	print(hold131[1])
	local hold132 = {132}
	print(hold132[1])
	local hold133 = {133}
	print(hold133[1])
	local hold134 = {134}
	print(hold134[1])
	local hold135 = {135}
	print(hold135[1])
	local hold136 = {136}
	print(hold136[1])
	local hold137 = {137}
	print(hold137[1])
	local hold138 = {138}
	print(hold138[1])
	local hold139 = {139}
	print(hold139[1])
	local hold140 = {140}
	print(hold140[1])
	local hold141 = {141}
	print(hold141[1])
	local hold142 = {142}
	print(hold142[1])
	local hold143 = {143}
	print(hold143[1])
	local hold144 = {144}
	print(hold144[1])
	local hold145 = {145}
	print(hold145[1])
	local hold146 = {146}
	print(hold146[1])
	local hold147 = {147}
	print(hold147[1])
	local hold148 = {148}
	print(hold148[1])
	local hold149 = {149}
	print(hold149[1])
	local hold150 = {150}
	print(hold150[1])
	local hold151 = {151}
	print(hold151[1])
	local hold152 = {152}
	print(hold152[1])
	local hold153 = {153}
	print(hold153[1])
	local hold154 = {154}
	print(hold154[1])
	local hold155 = {155}
	print(hold155[1])
	local hold156 = {156}
	print(hold156[1])
	local hold157 = {157}
	print(hold157[1])
	local hold158 = {158}
	print(hold158[1])
	local hold159 = {159}
	print(hold159[1])
	local hold160 = {160}
	print(hold160[1])
	local hold161 = {161}
	print(hold161[1])
	local hold162 = {162}
	print(hold162[1])
	local hold163 = {163}
	print(hold163[1])
	local hold164 = {164}
	print(hold164[1])
	local hold165 = {165}
	print(hold165[1])
	local hold166 = {166}
	print(hold166[1])
	local hold167 = {167}
	print(hold167[1])
	local hold168 = {168}
	print(hold168[1])
	local hold169 = {169}
	print(hold169[1])
	local hold170 = {170}
	print(hold170[1])
	local hold171 = {171}
	print(hold171[1])
	local hold172 = {172}
	print(hold172[1])
	local hold173 = {173}
	print(hold173[1])
	local hold174 = {174}
	print(hold174[1])
	local hold175 = {175}
	print(hold175[1])
	local hold176 = {176}
	print(hold176[1])
	local hold177 = {177}
	print(hold177[1])
	local hold178 = {178}
	print(hold178[1])
	local hold179 = {179}
	print(hold179[1])
	local hold180 = {180}
	print(hold180[1])
	local hold181 = {181}
	print(hold181[1])
	local hold182 = {182}
	print(hold182[1])
	local hold183 = {183}
	print(hold183[1])
	local hold184 = {184}
	print(hold184[1])
	local hold185 = {185}
	print(hold185[1])
	local hold186 = {186}
	print(hold186[1])
	local hold187 = {187}
	print(hold187[1])
	local hold188 = {188}
	print(hold188[1])
	local hold189 = {189}
	print(hold189[1])
	local hold190 = {190}
	print(hold190[1])
	local hold191 = {191}
	print(hold191[1])
	local hold192 = {192}
	print(hold192[1])
	local hold193 = {193}
	print(hold193[1])
	local hold194 = {194}
	print(hold194[1])
	do
		local dead = q .. "!"
		print(dead)
	end
	if take then
		local t, u = q, p
		u, t, p = p, u / (-2), t
		print(t, u, t, u)
	end
	print(p, q)
	print(hold0[1])
	print(hold1[1])
	print(hold2[1])
	print(hold3[1])
	print(hold4[1])
	print(hold5[1])
	print(hold6[1])
	print(hold7[1])
	print(hold8[1])
	print(hold9[1])
	print(hold10[1])
	print(hold11[1])
	print(hold12[1])
	print(hold13[1])
	print(hold14[1])
	print(hold15[1])
	print(hold16[1])
	print(hold17[1])
	print(hold18[1])
	print(hold19[1])
	print(hold20[1])
	print(hold21[1])
	print(hold22[1])
	print(hold23[1])
	print(hold24[1])
	print(hold25[1])
	print(hold26[1])
	print(hold27[1])
	print(hold28[1])
	print(hold29[1])
	print(hold30[1])
	print(hold31[1])
	print(hold32[1])
	print(hold33[1])
	print(hold34[1])
	print(hold35[1])
	print(hold36[1])
	print(hold37[1])
	print(hold38[1])
	print(hold39[1])
	print(hold40[1])
	print(hold41[1])
	print(hold42[1])
	print(hold43[1])
	print(hold44[1])
	print(hold45[1])
	print(hold46[1])
	print(hold47[1])
	print(hold48[1])
	print(hold49[1])
	print(hold50[1])
	print(hold51[1])
	print(hold52[1])
	print(hold53[1])
	print(hold54[1])
	print(hold55[1])
	print(hold56[1])
	print(hold57[1])
	print(hold58[1])
	print(hold59[1])
	print(hold60[1])
	print(hold61[1])
	print(hold62[1])
	print(hold63[1])
	print(hold64[1])
	print(hold65[1])
	print(hold66[1])
	print(hold67[1])
	print(hold68[1])
	print(hold69[1])
	print(hold70[1])
	print(hold71[1])
	print(hold72[1])
	print(hold73[1])
	print(hold74[1])
	print(hold75[1])
	print(hold76[1])
	print(hold77[1])
	print(hold78[1])
	print(hold79[1])
	print(hold80[1])
	print(hold81[1])
	print(hold82[1])
	print(hold83[1])
	print(hold84[1])
	print(hold85[1])
	print(hold86[1])
	print(hold87[1])
	print(hold88[1])
	print(hold89[1])
	print(hold90[1])
	print(hold91[1])
	print(hold92[1])
	print(hold93[1])
	print(hold94[1])
	print(hold95[1])
	print(hold96[1])
	print(hold97[1])
	print(hold98[1])
	print(hold99[1])
	print(hold100[1])
	print(hold101[1])
	print(hold102[1])
	print(hold103[1])
	print(hold104[1])
	print(hold105[1])
	print(hold106[1])
	print(hold107[1])
	print(hold108[1])
	print(hold109[1])
	print(hold110[1])
	print(hold111[1])
	print(hold112[1])
	print(hold113[1])
	print(hold114[1])
	print(hold115[1])
	print(hold116[1])
	print(hold117[1])
	print(hold118[1])
	print(hold119[1])
	print(hold120[1])
	print(hold121[1])
	print(hold122[1])
	print(hold123[1])
	print(hold124[1])
	print(hold125[1])
	print(hold126[1])
	print(hold127[1])
	print(hold128[1])
	print(hold129[1])
	print(hold130[1])
	print(hold131[1])
	print(hold132[1])
	print(hold133[1])
	print(hold134[1])
	print(hold135[1])
	print(hold136[1])
	print(hold137[1])
	print(hold138[1])
	print(hold139[1])
	print(hold140[1])
	print(hold141[1])
	print(hold142[1])
	print(hold143[1])
	print(hold144[1])
	print(hold145[1])
	print(hold146[1])
	print(hold147[1])
	print(hold148[1])
	print(hold149[1])
	print(hold150[1])
	print(hold151[1])
	print(hold152[1])
	print(hold153[1])
	print(hold154[1])
	print(hold155[1])
	print(hold156[1])
	print(hold157[1])
	print(hold158[1])
	print(hold159[1])
	print(hold160[1])
	print(hold161[1])
	print(hold162[1])
	print(hold163[1])
	print(hold164[1])
	print(hold165[1])
	print(hold166[1])
	print(hold167[1])
	print(hold168[1])
	print(hold169[1])
	print(hold170[1])
	print(hold171[1])
	print(hold172[1])
	print(hold173[1])
	print(hold174[1])
	print(hold175[1])
	print(hold176[1])
	print(hold177[1])
	print(hold178[1])
	print(hold179[1])
	print(hold180[1])
	print(hold181[1])
	print(hold182[1])
	print(hold183[1])
	print(hold184[1])
	print(hold185[1])
	print(hold186[1])
	print(hold187[1])
	print(hold188[1])
	print(hold189[1])
	print(hold190[1])
	print(hold191[1])
	print(hold192[1])
	print(hold193[1])
	print(hold194[1])
end
f(3, 5, true)
f(7, 9, false)
--== DP2_mixed_split_198_middle
-- As DP2_mixed_split_198_live, but the new value of p reads both branch
-- locals.
local function f(p, q, take)
	local hold0 = {0}
	print(hold0[1])
	local hold1 = {1}
	print(hold1[1])
	local hold2 = {2}
	print(hold2[1])
	local hold3 = {3}
	print(hold3[1])
	local hold4 = {4}
	print(hold4[1])
	local hold5 = {5}
	print(hold5[1])
	local hold6 = {6}
	print(hold6[1])
	local hold7 = {7}
	print(hold7[1])
	local hold8 = {8}
	print(hold8[1])
	local hold9 = {9}
	print(hold9[1])
	local hold10 = {10}
	print(hold10[1])
	local hold11 = {11}
	print(hold11[1])
	local hold12 = {12}
	print(hold12[1])
	local hold13 = {13}
	print(hold13[1])
	local hold14 = {14}
	print(hold14[1])
	local hold15 = {15}
	print(hold15[1])
	local hold16 = {16}
	print(hold16[1])
	local hold17 = {17}
	print(hold17[1])
	local hold18 = {18}
	print(hold18[1])
	local hold19 = {19}
	print(hold19[1])
	local hold20 = {20}
	print(hold20[1])
	local hold21 = {21}
	print(hold21[1])
	local hold22 = {22}
	print(hold22[1])
	local hold23 = {23}
	print(hold23[1])
	local hold24 = {24}
	print(hold24[1])
	local hold25 = {25}
	print(hold25[1])
	local hold26 = {26}
	print(hold26[1])
	local hold27 = {27}
	print(hold27[1])
	local hold28 = {28}
	print(hold28[1])
	local hold29 = {29}
	print(hold29[1])
	local hold30 = {30}
	print(hold30[1])
	local hold31 = {31}
	print(hold31[1])
	local hold32 = {32}
	print(hold32[1])
	local hold33 = {33}
	print(hold33[1])
	local hold34 = {34}
	print(hold34[1])
	local hold35 = {35}
	print(hold35[1])
	local hold36 = {36}
	print(hold36[1])
	local hold37 = {37}
	print(hold37[1])
	local hold38 = {38}
	print(hold38[1])
	local hold39 = {39}
	print(hold39[1])
	local hold40 = {40}
	print(hold40[1])
	local hold41 = {41}
	print(hold41[1])
	local hold42 = {42}
	print(hold42[1])
	local hold43 = {43}
	print(hold43[1])
	local hold44 = {44}
	print(hold44[1])
	local hold45 = {45}
	print(hold45[1])
	local hold46 = {46}
	print(hold46[1])
	local hold47 = {47}
	print(hold47[1])
	local hold48 = {48}
	print(hold48[1])
	local hold49 = {49}
	print(hold49[1])
	local hold50 = {50}
	print(hold50[1])
	local hold51 = {51}
	print(hold51[1])
	local hold52 = {52}
	print(hold52[1])
	local hold53 = {53}
	print(hold53[1])
	local hold54 = {54}
	print(hold54[1])
	local hold55 = {55}
	print(hold55[1])
	local hold56 = {56}
	print(hold56[1])
	local hold57 = {57}
	print(hold57[1])
	local hold58 = {58}
	print(hold58[1])
	local hold59 = {59}
	print(hold59[1])
	local hold60 = {60}
	print(hold60[1])
	local hold61 = {61}
	print(hold61[1])
	local hold62 = {62}
	print(hold62[1])
	local hold63 = {63}
	print(hold63[1])
	local hold64 = {64}
	print(hold64[1])
	local hold65 = {65}
	print(hold65[1])
	local hold66 = {66}
	print(hold66[1])
	local hold67 = {67}
	print(hold67[1])
	local hold68 = {68}
	print(hold68[1])
	local hold69 = {69}
	print(hold69[1])
	local hold70 = {70}
	print(hold70[1])
	local hold71 = {71}
	print(hold71[1])
	local hold72 = {72}
	print(hold72[1])
	local hold73 = {73}
	print(hold73[1])
	local hold74 = {74}
	print(hold74[1])
	local hold75 = {75}
	print(hold75[1])
	local hold76 = {76}
	print(hold76[1])
	local hold77 = {77}
	print(hold77[1])
	local hold78 = {78}
	print(hold78[1])
	local hold79 = {79}
	print(hold79[1])
	local hold80 = {80}
	print(hold80[1])
	local hold81 = {81}
	print(hold81[1])
	local hold82 = {82}
	print(hold82[1])
	local hold83 = {83}
	print(hold83[1])
	local hold84 = {84}
	print(hold84[1])
	local hold85 = {85}
	print(hold85[1])
	local hold86 = {86}
	print(hold86[1])
	local hold87 = {87}
	print(hold87[1])
	local hold88 = {88}
	print(hold88[1])
	local hold89 = {89}
	print(hold89[1])
	local hold90 = {90}
	print(hold90[1])
	local hold91 = {91}
	print(hold91[1])
	local hold92 = {92}
	print(hold92[1])
	local hold93 = {93}
	print(hold93[1])
	local hold94 = {94}
	print(hold94[1])
	local hold95 = {95}
	print(hold95[1])
	local hold96 = {96}
	print(hold96[1])
	local hold97 = {97}
	print(hold97[1])
	local hold98 = {98}
	print(hold98[1])
	local hold99 = {99}
	print(hold99[1])
	local hold100 = {100}
	print(hold100[1])
	local hold101 = {101}
	print(hold101[1])
	local hold102 = {102}
	print(hold102[1])
	local hold103 = {103}
	print(hold103[1])
	local hold104 = {104}
	print(hold104[1])
	local hold105 = {105}
	print(hold105[1])
	local hold106 = {106}
	print(hold106[1])
	local hold107 = {107}
	print(hold107[1])
	local hold108 = {108}
	print(hold108[1])
	local hold109 = {109}
	print(hold109[1])
	local hold110 = {110}
	print(hold110[1])
	local hold111 = {111}
	print(hold111[1])
	local hold112 = {112}
	print(hold112[1])
	local hold113 = {113}
	print(hold113[1])
	local hold114 = {114}
	print(hold114[1])
	local hold115 = {115}
	print(hold115[1])
	local hold116 = {116}
	print(hold116[1])
	local hold117 = {117}
	print(hold117[1])
	local hold118 = {118}
	print(hold118[1])
	local hold119 = {119}
	print(hold119[1])
	local hold120 = {120}
	print(hold120[1])
	local hold121 = {121}
	print(hold121[1])
	local hold122 = {122}
	print(hold122[1])
	local hold123 = {123}
	print(hold123[1])
	local hold124 = {124}
	print(hold124[1])
	local hold125 = {125}
	print(hold125[1])
	local hold126 = {126}
	print(hold126[1])
	local hold127 = {127}
	print(hold127[1])
	local hold128 = {128}
	print(hold128[1])
	local hold129 = {129}
	print(hold129[1])
	local hold130 = {130}
	print(hold130[1])
	local hold131 = {131}
	print(hold131[1])
	local hold132 = {132}
	print(hold132[1])
	local hold133 = {133}
	print(hold133[1])
	local hold134 = {134}
	print(hold134[1])
	local hold135 = {135}
	print(hold135[1])
	local hold136 = {136}
	print(hold136[1])
	local hold137 = {137}
	print(hold137[1])
	local hold138 = {138}
	print(hold138[1])
	local hold139 = {139}
	print(hold139[1])
	local hold140 = {140}
	print(hold140[1])
	local hold141 = {141}
	print(hold141[1])
	local hold142 = {142}
	print(hold142[1])
	local hold143 = {143}
	print(hold143[1])
	local hold144 = {144}
	print(hold144[1])
	local hold145 = {145}
	print(hold145[1])
	local hold146 = {146}
	print(hold146[1])
	local hold147 = {147}
	print(hold147[1])
	local hold148 = {148}
	print(hold148[1])
	local hold149 = {149}
	print(hold149[1])
	local hold150 = {150}
	print(hold150[1])
	local hold151 = {151}
	print(hold151[1])
	local hold152 = {152}
	print(hold152[1])
	local hold153 = {153}
	print(hold153[1])
	local hold154 = {154}
	print(hold154[1])
	local hold155 = {155}
	print(hold155[1])
	local hold156 = {156}
	print(hold156[1])
	local hold157 = {157}
	print(hold157[1])
	local hold158 = {158}
	print(hold158[1])
	local hold159 = {159}
	print(hold159[1])
	local hold160 = {160}
	print(hold160[1])
	local hold161 = {161}
	print(hold161[1])
	local hold162 = {162}
	print(hold162[1])
	local hold163 = {163}
	print(hold163[1])
	local hold164 = {164}
	print(hold164[1])
	local hold165 = {165}
	print(hold165[1])
	local hold166 = {166}
	print(hold166[1])
	local hold167 = {167}
	print(hold167[1])
	local hold168 = {168}
	print(hold168[1])
	local hold169 = {169}
	print(hold169[1])
	local hold170 = {170}
	print(hold170[1])
	local hold171 = {171}
	print(hold171[1])
	local hold172 = {172}
	print(hold172[1])
	local hold173 = {173}
	print(hold173[1])
	local hold174 = {174}
	print(hold174[1])
	local hold175 = {175}
	print(hold175[1])
	local hold176 = {176}
	print(hold176[1])
	local hold177 = {177}
	print(hold177[1])
	local hold178 = {178}
	print(hold178[1])
	local hold179 = {179}
	print(hold179[1])
	local hold180 = {180}
	print(hold180[1])
	local hold181 = {181}
	print(hold181[1])
	local hold182 = {182}
	print(hold182[1])
	local hold183 = {183}
	print(hold183[1])
	local hold184 = {184}
	print(hold184[1])
	local hold185 = {185}
	print(hold185[1])
	local hold186 = {186}
	print(hold186[1])
	local hold187 = {187}
	print(hold187[1])
	local hold188 = {188}
	print(hold188[1])
	local hold189 = {189}
	print(hold189[1])
	local hold190 = {190}
	print(hold190[1])
	local hold191 = {191}
	print(hold191[1])
	local hold192 = {192}
	print(hold192[1])
	local hold193 = {193}
	print(hold193[1])
	local hold194 = {194}
	print(hold194[1])
	do
		local dead = q .. "!"
		print(dead)
	end
	if take then
		local t, u = q, p
		u, t, p = q, p, t + u
		print(t, u, t, u)
	end
	print(p, q)
	print(hold0[1])
	print(hold1[1])
	print(hold2[1])
	print(hold3[1])
	print(hold4[1])
	print(hold5[1])
	print(hold6[1])
	print(hold7[1])
	print(hold8[1])
	print(hold9[1])
	print(hold10[1])
	print(hold11[1])
	print(hold12[1])
	print(hold13[1])
	print(hold14[1])
	print(hold15[1])
	print(hold16[1])
	print(hold17[1])
	print(hold18[1])
	print(hold19[1])
	print(hold20[1])
	print(hold21[1])
	print(hold22[1])
	print(hold23[1])
	print(hold24[1])
	print(hold25[1])
	print(hold26[1])
	print(hold27[1])
	print(hold28[1])
	print(hold29[1])
	print(hold30[1])
	print(hold31[1])
	print(hold32[1])
	print(hold33[1])
	print(hold34[1])
	print(hold35[1])
	print(hold36[1])
	print(hold37[1])
	print(hold38[1])
	print(hold39[1])
	print(hold40[1])
	print(hold41[1])
	print(hold42[1])
	print(hold43[1])
	print(hold44[1])
	print(hold45[1])
	print(hold46[1])
	print(hold47[1])
	print(hold48[1])
	print(hold49[1])
	print(hold50[1])
	print(hold51[1])
	print(hold52[1])
	print(hold53[1])
	print(hold54[1])
	print(hold55[1])
	print(hold56[1])
	print(hold57[1])
	print(hold58[1])
	print(hold59[1])
	print(hold60[1])
	print(hold61[1])
	print(hold62[1])
	print(hold63[1])
	print(hold64[1])
	print(hold65[1])
	print(hold66[1])
	print(hold67[1])
	print(hold68[1])
	print(hold69[1])
	print(hold70[1])
	print(hold71[1])
	print(hold72[1])
	print(hold73[1])
	print(hold74[1])
	print(hold75[1])
	print(hold76[1])
	print(hold77[1])
	print(hold78[1])
	print(hold79[1])
	print(hold80[1])
	print(hold81[1])
	print(hold82[1])
	print(hold83[1])
	print(hold84[1])
	print(hold85[1])
	print(hold86[1])
	print(hold87[1])
	print(hold88[1])
	print(hold89[1])
	print(hold90[1])
	print(hold91[1])
	print(hold92[1])
	print(hold93[1])
	print(hold94[1])
	print(hold95[1])
	print(hold96[1])
	print(hold97[1])
	print(hold98[1])
	print(hold99[1])
	print(hold100[1])
	print(hold101[1])
	print(hold102[1])
	print(hold103[1])
	print(hold104[1])
	print(hold105[1])
	print(hold106[1])
	print(hold107[1])
	print(hold108[1])
	print(hold109[1])
	print(hold110[1])
	print(hold111[1])
	print(hold112[1])
	print(hold113[1])
	print(hold114[1])
	print(hold115[1])
	print(hold116[1])
	print(hold117[1])
	print(hold118[1])
	print(hold119[1])
	print(hold120[1])
	print(hold121[1])
	print(hold122[1])
	print(hold123[1])
	print(hold124[1])
	print(hold125[1])
	print(hold126[1])
	print(hold127[1])
	print(hold128[1])
	print(hold129[1])
	print(hold130[1])
	print(hold131[1])
	print(hold132[1])
	print(hold133[1])
	print(hold134[1])
	print(hold135[1])
	print(hold136[1])
	print(hold137[1])
	print(hold138[1])
	print(hold139[1])
	print(hold140[1])
	print(hold141[1])
	print(hold142[1])
	print(hold143[1])
	print(hold144[1])
	print(hold145[1])
	print(hold146[1])
	print(hold147[1])
	print(hold148[1])
	print(hold149[1])
	print(hold150[1])
	print(hold151[1])
	print(hold152[1])
	print(hold153[1])
	print(hold154[1])
	print(hold155[1])
	print(hold156[1])
	print(hold157[1])
	print(hold158[1])
	print(hold159[1])
	print(hold160[1])
	print(hold161[1])
	print(hold162[1])
	print(hold163[1])
	print(hold164[1])
	print(hold165[1])
	print(hold166[1])
	print(hold167[1])
	print(hold168[1])
	print(hold169[1])
	print(hold170[1])
	print(hold171[1])
	print(hold172[1])
	print(hold173[1])
	print(hold174[1])
	print(hold175[1])
	print(hold176[1])
	print(hold177[1])
	print(hold178[1])
	print(hold179[1])
	print(hold180[1])
	print(hold181[1])
	print(hold182[1])
	print(hold183[1])
	print(hold184[1])
	print(hold185[1])
	print(hold186[1])
	print(hold187[1])
	print(hold188[1])
	print(hold189[1])
	print(hold190[1])
	print(hold191[1])
	print(hold192[1])
	print(hold193[1])
	print(hold194[1])
end
f(3, 5, true)
f(7, 9, false)
--== DP2_mixed_split_199_in_scope
-- 199 locals are in scope at the branch (three parameters, 195 tables and
-- dead), so the branch declares only u and the original peaks at 200. The
-- branch gives dead a new value that is read only inside the branch.
-- Without local names the output declares that value as its own local next
-- to u (a separate declaration, not the nested split above), which fits
-- only after the output ends the earlier local. With 196 tables, the 198
-- cases' two-local branch would need 201 locals and does not compile.
local function f(p, q, take)
	local hold0 = {0}
	print(hold0[1])
	local hold1 = {1}
	print(hold1[1])
	local hold2 = {2}
	print(hold2[1])
	local hold3 = {3}
	print(hold3[1])
	local hold4 = {4}
	print(hold4[1])
	local hold5 = {5}
	print(hold5[1])
	local hold6 = {6}
	print(hold6[1])
	local hold7 = {7}
	print(hold7[1])
	local hold8 = {8}
	print(hold8[1])
	local hold9 = {9}
	print(hold9[1])
	local hold10 = {10}
	print(hold10[1])
	local hold11 = {11}
	print(hold11[1])
	local hold12 = {12}
	print(hold12[1])
	local hold13 = {13}
	print(hold13[1])
	local hold14 = {14}
	print(hold14[1])
	local hold15 = {15}
	print(hold15[1])
	local hold16 = {16}
	print(hold16[1])
	local hold17 = {17}
	print(hold17[1])
	local hold18 = {18}
	print(hold18[1])
	local hold19 = {19}
	print(hold19[1])
	local hold20 = {20}
	print(hold20[1])
	local hold21 = {21}
	print(hold21[1])
	local hold22 = {22}
	print(hold22[1])
	local hold23 = {23}
	print(hold23[1])
	local hold24 = {24}
	print(hold24[1])
	local hold25 = {25}
	print(hold25[1])
	local hold26 = {26}
	print(hold26[1])
	local hold27 = {27}
	print(hold27[1])
	local hold28 = {28}
	print(hold28[1])
	local hold29 = {29}
	print(hold29[1])
	local hold30 = {30}
	print(hold30[1])
	local hold31 = {31}
	print(hold31[1])
	local hold32 = {32}
	print(hold32[1])
	local hold33 = {33}
	print(hold33[1])
	local hold34 = {34}
	print(hold34[1])
	local hold35 = {35}
	print(hold35[1])
	local hold36 = {36}
	print(hold36[1])
	local hold37 = {37}
	print(hold37[1])
	local hold38 = {38}
	print(hold38[1])
	local hold39 = {39}
	print(hold39[1])
	local hold40 = {40}
	print(hold40[1])
	local hold41 = {41}
	print(hold41[1])
	local hold42 = {42}
	print(hold42[1])
	local hold43 = {43}
	print(hold43[1])
	local hold44 = {44}
	print(hold44[1])
	local hold45 = {45}
	print(hold45[1])
	local hold46 = {46}
	print(hold46[1])
	local hold47 = {47}
	print(hold47[1])
	local hold48 = {48}
	print(hold48[1])
	local hold49 = {49}
	print(hold49[1])
	local hold50 = {50}
	print(hold50[1])
	local hold51 = {51}
	print(hold51[1])
	local hold52 = {52}
	print(hold52[1])
	local hold53 = {53}
	print(hold53[1])
	local hold54 = {54}
	print(hold54[1])
	local hold55 = {55}
	print(hold55[1])
	local hold56 = {56}
	print(hold56[1])
	local hold57 = {57}
	print(hold57[1])
	local hold58 = {58}
	print(hold58[1])
	local hold59 = {59}
	print(hold59[1])
	local hold60 = {60}
	print(hold60[1])
	local hold61 = {61}
	print(hold61[1])
	local hold62 = {62}
	print(hold62[1])
	local hold63 = {63}
	print(hold63[1])
	local hold64 = {64}
	print(hold64[1])
	local hold65 = {65}
	print(hold65[1])
	local hold66 = {66}
	print(hold66[1])
	local hold67 = {67}
	print(hold67[1])
	local hold68 = {68}
	print(hold68[1])
	local hold69 = {69}
	print(hold69[1])
	local hold70 = {70}
	print(hold70[1])
	local hold71 = {71}
	print(hold71[1])
	local hold72 = {72}
	print(hold72[1])
	local hold73 = {73}
	print(hold73[1])
	local hold74 = {74}
	print(hold74[1])
	local hold75 = {75}
	print(hold75[1])
	local hold76 = {76}
	print(hold76[1])
	local hold77 = {77}
	print(hold77[1])
	local hold78 = {78}
	print(hold78[1])
	local hold79 = {79}
	print(hold79[1])
	local hold80 = {80}
	print(hold80[1])
	local hold81 = {81}
	print(hold81[1])
	local hold82 = {82}
	print(hold82[1])
	local hold83 = {83}
	print(hold83[1])
	local hold84 = {84}
	print(hold84[1])
	local hold85 = {85}
	print(hold85[1])
	local hold86 = {86}
	print(hold86[1])
	local hold87 = {87}
	print(hold87[1])
	local hold88 = {88}
	print(hold88[1])
	local hold89 = {89}
	print(hold89[1])
	local hold90 = {90}
	print(hold90[1])
	local hold91 = {91}
	print(hold91[1])
	local hold92 = {92}
	print(hold92[1])
	local hold93 = {93}
	print(hold93[1])
	local hold94 = {94}
	print(hold94[1])
	local hold95 = {95}
	print(hold95[1])
	local hold96 = {96}
	print(hold96[1])
	local hold97 = {97}
	print(hold97[1])
	local hold98 = {98}
	print(hold98[1])
	local hold99 = {99}
	print(hold99[1])
	local hold100 = {100}
	print(hold100[1])
	local hold101 = {101}
	print(hold101[1])
	local hold102 = {102}
	print(hold102[1])
	local hold103 = {103}
	print(hold103[1])
	local hold104 = {104}
	print(hold104[1])
	local hold105 = {105}
	print(hold105[1])
	local hold106 = {106}
	print(hold106[1])
	local hold107 = {107}
	print(hold107[1])
	local hold108 = {108}
	print(hold108[1])
	local hold109 = {109}
	print(hold109[1])
	local hold110 = {110}
	print(hold110[1])
	local hold111 = {111}
	print(hold111[1])
	local hold112 = {112}
	print(hold112[1])
	local hold113 = {113}
	print(hold113[1])
	local hold114 = {114}
	print(hold114[1])
	local hold115 = {115}
	print(hold115[1])
	local hold116 = {116}
	print(hold116[1])
	local hold117 = {117}
	print(hold117[1])
	local hold118 = {118}
	print(hold118[1])
	local hold119 = {119}
	print(hold119[1])
	local hold120 = {120}
	print(hold120[1])
	local hold121 = {121}
	print(hold121[1])
	local hold122 = {122}
	print(hold122[1])
	local hold123 = {123}
	print(hold123[1])
	local hold124 = {124}
	print(hold124[1])
	local hold125 = {125}
	print(hold125[1])
	local hold126 = {126}
	print(hold126[1])
	local hold127 = {127}
	print(hold127[1])
	local hold128 = {128}
	print(hold128[1])
	local hold129 = {129}
	print(hold129[1])
	local hold130 = {130}
	print(hold130[1])
	local hold131 = {131}
	print(hold131[1])
	local hold132 = {132}
	print(hold132[1])
	local hold133 = {133}
	print(hold133[1])
	local hold134 = {134}
	print(hold134[1])
	local hold135 = {135}
	print(hold135[1])
	local hold136 = {136}
	print(hold136[1])
	local hold137 = {137}
	print(hold137[1])
	local hold138 = {138}
	print(hold138[1])
	local hold139 = {139}
	print(hold139[1])
	local hold140 = {140}
	print(hold140[1])
	local hold141 = {141}
	print(hold141[1])
	local hold142 = {142}
	print(hold142[1])
	local hold143 = {143}
	print(hold143[1])
	local hold144 = {144}
	print(hold144[1])
	local hold145 = {145}
	print(hold145[1])
	local hold146 = {146}
	print(hold146[1])
	local hold147 = {147}
	print(hold147[1])
	local hold148 = {148}
	print(hold148[1])
	local hold149 = {149}
	print(hold149[1])
	local hold150 = {150}
	print(hold150[1])
	local hold151 = {151}
	print(hold151[1])
	local hold152 = {152}
	print(hold152[1])
	local hold153 = {153}
	print(hold153[1])
	local hold154 = {154}
	print(hold154[1])
	local hold155 = {155}
	print(hold155[1])
	local hold156 = {156}
	print(hold156[1])
	local hold157 = {157}
	print(hold157[1])
	local hold158 = {158}
	print(hold158[1])
	local hold159 = {159}
	print(hold159[1])
	local hold160 = {160}
	print(hold160[1])
	local hold161 = {161}
	print(hold161[1])
	local hold162 = {162}
	print(hold162[1])
	local hold163 = {163}
	print(hold163[1])
	local hold164 = {164}
	print(hold164[1])
	local hold165 = {165}
	print(hold165[1])
	local hold166 = {166}
	print(hold166[1])
	local hold167 = {167}
	print(hold167[1])
	local hold168 = {168}
	print(hold168[1])
	local hold169 = {169}
	print(hold169[1])
	local hold170 = {170}
	print(hold170[1])
	local hold171 = {171}
	print(hold171[1])
	local hold172 = {172}
	print(hold172[1])
	local hold173 = {173}
	print(hold173[1])
	local hold174 = {174}
	print(hold174[1])
	local hold175 = {175}
	print(hold175[1])
	local hold176 = {176}
	print(hold176[1])
	local hold177 = {177}
	print(hold177[1])
	local hold178 = {178}
	print(hold178[1])
	local hold179 = {179}
	print(hold179[1])
	local hold180 = {180}
	print(hold180[1])
	local hold181 = {181}
	print(hold181[1])
	local hold182 = {182}
	print(hold182[1])
	local hold183 = {183}
	print(hold183[1])
	local hold184 = {184}
	print(hold184[1])
	local hold185 = {185}
	print(hold185[1])
	local hold186 = {186}
	print(hold186[1])
	local hold187 = {187}
	print(hold187[1])
	local hold188 = {188}
	print(hold188[1])
	local hold189 = {189}
	print(hold189[1])
	local hold190 = {190}
	print(hold190[1])
	local hold191 = {191}
	print(hold191[1])
	local hold192 = {192}
	print(hold192[1])
	local hold193 = {193}
	print(hold193[1])
	local hold194 = {194}
	print(hold194[1])
	local dead = q .. "!"
	print(dead)
	if take then
		local u = p
		u, dead, p = p, u / (-2), q
		print(dead, u, dead, u)
	end
	print(p, q)
	print(hold0[1])
	print(hold1[1])
	print(hold2[1])
	print(hold3[1])
	print(hold4[1])
	print(hold5[1])
	print(hold6[1])
	print(hold7[1])
	print(hold8[1])
	print(hold9[1])
	print(hold10[1])
	print(hold11[1])
	print(hold12[1])
	print(hold13[1])
	print(hold14[1])
	print(hold15[1])
	print(hold16[1])
	print(hold17[1])
	print(hold18[1])
	print(hold19[1])
	print(hold20[1])
	print(hold21[1])
	print(hold22[1])
	print(hold23[1])
	print(hold24[1])
	print(hold25[1])
	print(hold26[1])
	print(hold27[1])
	print(hold28[1])
	print(hold29[1])
	print(hold30[1])
	print(hold31[1])
	print(hold32[1])
	print(hold33[1])
	print(hold34[1])
	print(hold35[1])
	print(hold36[1])
	print(hold37[1])
	print(hold38[1])
	print(hold39[1])
	print(hold40[1])
	print(hold41[1])
	print(hold42[1])
	print(hold43[1])
	print(hold44[1])
	print(hold45[1])
	print(hold46[1])
	print(hold47[1])
	print(hold48[1])
	print(hold49[1])
	print(hold50[1])
	print(hold51[1])
	print(hold52[1])
	print(hold53[1])
	print(hold54[1])
	print(hold55[1])
	print(hold56[1])
	print(hold57[1])
	print(hold58[1])
	print(hold59[1])
	print(hold60[1])
	print(hold61[1])
	print(hold62[1])
	print(hold63[1])
	print(hold64[1])
	print(hold65[1])
	print(hold66[1])
	print(hold67[1])
	print(hold68[1])
	print(hold69[1])
	print(hold70[1])
	print(hold71[1])
	print(hold72[1])
	print(hold73[1])
	print(hold74[1])
	print(hold75[1])
	print(hold76[1])
	print(hold77[1])
	print(hold78[1])
	print(hold79[1])
	print(hold80[1])
	print(hold81[1])
	print(hold82[1])
	print(hold83[1])
	print(hold84[1])
	print(hold85[1])
	print(hold86[1])
	print(hold87[1])
	print(hold88[1])
	print(hold89[1])
	print(hold90[1])
	print(hold91[1])
	print(hold92[1])
	print(hold93[1])
	print(hold94[1])
	print(hold95[1])
	print(hold96[1])
	print(hold97[1])
	print(hold98[1])
	print(hold99[1])
	print(hold100[1])
	print(hold101[1])
	print(hold102[1])
	print(hold103[1])
	print(hold104[1])
	print(hold105[1])
	print(hold106[1])
	print(hold107[1])
	print(hold108[1])
	print(hold109[1])
	print(hold110[1])
	print(hold111[1])
	print(hold112[1])
	print(hold113[1])
	print(hold114[1])
	print(hold115[1])
	print(hold116[1])
	print(hold117[1])
	print(hold118[1])
	print(hold119[1])
	print(hold120[1])
	print(hold121[1])
	print(hold122[1])
	print(hold123[1])
	print(hold124[1])
	print(hold125[1])
	print(hold126[1])
	print(hold127[1])
	print(hold128[1])
	print(hold129[1])
	print(hold130[1])
	print(hold131[1])
	print(hold132[1])
	print(hold133[1])
	print(hold134[1])
	print(hold135[1])
	print(hold136[1])
	print(hold137[1])
	print(hold138[1])
	print(hold139[1])
	print(hold140[1])
	print(hold141[1])
	print(hold142[1])
	print(hold143[1])
	print(hold144[1])
	print(hold145[1])
	print(hold146[1])
	print(hold147[1])
	print(hold148[1])
	print(hold149[1])
	print(hold150[1])
	print(hold151[1])
	print(hold152[1])
	print(hold153[1])
	print(hold154[1])
	print(hold155[1])
	print(hold156[1])
	print(hold157[1])
	print(hold158[1])
	print(hold159[1])
	print(hold160[1])
	print(hold161[1])
	print(hold162[1])
	print(hold163[1])
	print(hold164[1])
	print(hold165[1])
	print(hold166[1])
	print(hold167[1])
	print(hold168[1])
	print(hold169[1])
	print(hold170[1])
	print(hold171[1])
	print(hold172[1])
	print(hold173[1])
	print(hold174[1])
	print(hold175[1])
	print(hold176[1])
	print(hold177[1])
	print(hold178[1])
	print(hold179[1])
	print(hold180[1])
	print(hold181[1])
	print(hold182[1])
	print(hold183[1])
	print(hold184[1])
	print(hold185[1])
	print(hold186[1])
	print(hold187[1])
	print(hold188[1])
	print(hold189[1])
	print(hold190[1])
	print(hold191[1])
	print(hold192[1])
	print(hold193[1])
	print(hold194[1])
end
f(3, 5, true)
f(7, 9, false)
--== DP2_swap_control_199_live
-- Control: a plain swap whose only declared target reuses the dead
-- register, with no other new target. Three parameters and 196 tables
-- stay live across the branch (199 locals); the original peaks at 200.
local function f(p, q, take)
	local hold0 = {0}
	print(hold0[1])
	local hold1 = {1}
	print(hold1[1])
	local hold2 = {2}
	print(hold2[1])
	local hold3 = {3}
	print(hold3[1])
	local hold4 = {4}
	print(hold4[1])
	local hold5 = {5}
	print(hold5[1])
	local hold6 = {6}
	print(hold6[1])
	local hold7 = {7}
	print(hold7[1])
	local hold8 = {8}
	print(hold8[1])
	local hold9 = {9}
	print(hold9[1])
	local hold10 = {10}
	print(hold10[1])
	local hold11 = {11}
	print(hold11[1])
	local hold12 = {12}
	print(hold12[1])
	local hold13 = {13}
	print(hold13[1])
	local hold14 = {14}
	print(hold14[1])
	local hold15 = {15}
	print(hold15[1])
	local hold16 = {16}
	print(hold16[1])
	local hold17 = {17}
	print(hold17[1])
	local hold18 = {18}
	print(hold18[1])
	local hold19 = {19}
	print(hold19[1])
	local hold20 = {20}
	print(hold20[1])
	local hold21 = {21}
	print(hold21[1])
	local hold22 = {22}
	print(hold22[1])
	local hold23 = {23}
	print(hold23[1])
	local hold24 = {24}
	print(hold24[1])
	local hold25 = {25}
	print(hold25[1])
	local hold26 = {26}
	print(hold26[1])
	local hold27 = {27}
	print(hold27[1])
	local hold28 = {28}
	print(hold28[1])
	local hold29 = {29}
	print(hold29[1])
	local hold30 = {30}
	print(hold30[1])
	local hold31 = {31}
	print(hold31[1])
	local hold32 = {32}
	print(hold32[1])
	local hold33 = {33}
	print(hold33[1])
	local hold34 = {34}
	print(hold34[1])
	local hold35 = {35}
	print(hold35[1])
	local hold36 = {36}
	print(hold36[1])
	local hold37 = {37}
	print(hold37[1])
	local hold38 = {38}
	print(hold38[1])
	local hold39 = {39}
	print(hold39[1])
	local hold40 = {40}
	print(hold40[1])
	local hold41 = {41}
	print(hold41[1])
	local hold42 = {42}
	print(hold42[1])
	local hold43 = {43}
	print(hold43[1])
	local hold44 = {44}
	print(hold44[1])
	local hold45 = {45}
	print(hold45[1])
	local hold46 = {46}
	print(hold46[1])
	local hold47 = {47}
	print(hold47[1])
	local hold48 = {48}
	print(hold48[1])
	local hold49 = {49}
	print(hold49[1])
	local hold50 = {50}
	print(hold50[1])
	local hold51 = {51}
	print(hold51[1])
	local hold52 = {52}
	print(hold52[1])
	local hold53 = {53}
	print(hold53[1])
	local hold54 = {54}
	print(hold54[1])
	local hold55 = {55}
	print(hold55[1])
	local hold56 = {56}
	print(hold56[1])
	local hold57 = {57}
	print(hold57[1])
	local hold58 = {58}
	print(hold58[1])
	local hold59 = {59}
	print(hold59[1])
	local hold60 = {60}
	print(hold60[1])
	local hold61 = {61}
	print(hold61[1])
	local hold62 = {62}
	print(hold62[1])
	local hold63 = {63}
	print(hold63[1])
	local hold64 = {64}
	print(hold64[1])
	local hold65 = {65}
	print(hold65[1])
	local hold66 = {66}
	print(hold66[1])
	local hold67 = {67}
	print(hold67[1])
	local hold68 = {68}
	print(hold68[1])
	local hold69 = {69}
	print(hold69[1])
	local hold70 = {70}
	print(hold70[1])
	local hold71 = {71}
	print(hold71[1])
	local hold72 = {72}
	print(hold72[1])
	local hold73 = {73}
	print(hold73[1])
	local hold74 = {74}
	print(hold74[1])
	local hold75 = {75}
	print(hold75[1])
	local hold76 = {76}
	print(hold76[1])
	local hold77 = {77}
	print(hold77[1])
	local hold78 = {78}
	print(hold78[1])
	local hold79 = {79}
	print(hold79[1])
	local hold80 = {80}
	print(hold80[1])
	local hold81 = {81}
	print(hold81[1])
	local hold82 = {82}
	print(hold82[1])
	local hold83 = {83}
	print(hold83[1])
	local hold84 = {84}
	print(hold84[1])
	local hold85 = {85}
	print(hold85[1])
	local hold86 = {86}
	print(hold86[1])
	local hold87 = {87}
	print(hold87[1])
	local hold88 = {88}
	print(hold88[1])
	local hold89 = {89}
	print(hold89[1])
	local hold90 = {90}
	print(hold90[1])
	local hold91 = {91}
	print(hold91[1])
	local hold92 = {92}
	print(hold92[1])
	local hold93 = {93}
	print(hold93[1])
	local hold94 = {94}
	print(hold94[1])
	local hold95 = {95}
	print(hold95[1])
	local hold96 = {96}
	print(hold96[1])
	local hold97 = {97}
	print(hold97[1])
	local hold98 = {98}
	print(hold98[1])
	local hold99 = {99}
	print(hold99[1])
	local hold100 = {100}
	print(hold100[1])
	local hold101 = {101}
	print(hold101[1])
	local hold102 = {102}
	print(hold102[1])
	local hold103 = {103}
	print(hold103[1])
	local hold104 = {104}
	print(hold104[1])
	local hold105 = {105}
	print(hold105[1])
	local hold106 = {106}
	print(hold106[1])
	local hold107 = {107}
	print(hold107[1])
	local hold108 = {108}
	print(hold108[1])
	local hold109 = {109}
	print(hold109[1])
	local hold110 = {110}
	print(hold110[1])
	local hold111 = {111}
	print(hold111[1])
	local hold112 = {112}
	print(hold112[1])
	local hold113 = {113}
	print(hold113[1])
	local hold114 = {114}
	print(hold114[1])
	local hold115 = {115}
	print(hold115[1])
	local hold116 = {116}
	print(hold116[1])
	local hold117 = {117}
	print(hold117[1])
	local hold118 = {118}
	print(hold118[1])
	local hold119 = {119}
	print(hold119[1])
	local hold120 = {120}
	print(hold120[1])
	local hold121 = {121}
	print(hold121[1])
	local hold122 = {122}
	print(hold122[1])
	local hold123 = {123}
	print(hold123[1])
	local hold124 = {124}
	print(hold124[1])
	local hold125 = {125}
	print(hold125[1])
	local hold126 = {126}
	print(hold126[1])
	local hold127 = {127}
	print(hold127[1])
	local hold128 = {128}
	print(hold128[1])
	local hold129 = {129}
	print(hold129[1])
	local hold130 = {130}
	print(hold130[1])
	local hold131 = {131}
	print(hold131[1])
	local hold132 = {132}
	print(hold132[1])
	local hold133 = {133}
	print(hold133[1])
	local hold134 = {134}
	print(hold134[1])
	local hold135 = {135}
	print(hold135[1])
	local hold136 = {136}
	print(hold136[1])
	local hold137 = {137}
	print(hold137[1])
	local hold138 = {138}
	print(hold138[1])
	local hold139 = {139}
	print(hold139[1])
	local hold140 = {140}
	print(hold140[1])
	local hold141 = {141}
	print(hold141[1])
	local hold142 = {142}
	print(hold142[1])
	local hold143 = {143}
	print(hold143[1])
	local hold144 = {144}
	print(hold144[1])
	local hold145 = {145}
	print(hold145[1])
	local hold146 = {146}
	print(hold146[1])
	local hold147 = {147}
	print(hold147[1])
	local hold148 = {148}
	print(hold148[1])
	local hold149 = {149}
	print(hold149[1])
	local hold150 = {150}
	print(hold150[1])
	local hold151 = {151}
	print(hold151[1])
	local hold152 = {152}
	print(hold152[1])
	local hold153 = {153}
	print(hold153[1])
	local hold154 = {154}
	print(hold154[1])
	local hold155 = {155}
	print(hold155[1])
	local hold156 = {156}
	print(hold156[1])
	local hold157 = {157}
	print(hold157[1])
	local hold158 = {158}
	print(hold158[1])
	local hold159 = {159}
	print(hold159[1])
	local hold160 = {160}
	print(hold160[1])
	local hold161 = {161}
	print(hold161[1])
	local hold162 = {162}
	print(hold162[1])
	local hold163 = {163}
	print(hold163[1])
	local hold164 = {164}
	print(hold164[1])
	local hold165 = {165}
	print(hold165[1])
	local hold166 = {166}
	print(hold166[1])
	local hold167 = {167}
	print(hold167[1])
	local hold168 = {168}
	print(hold168[1])
	local hold169 = {169}
	print(hold169[1])
	local hold170 = {170}
	print(hold170[1])
	local hold171 = {171}
	print(hold171[1])
	local hold172 = {172}
	print(hold172[1])
	local hold173 = {173}
	print(hold173[1])
	local hold174 = {174}
	print(hold174[1])
	local hold175 = {175}
	print(hold175[1])
	local hold176 = {176}
	print(hold176[1])
	local hold177 = {177}
	print(hold177[1])
	local hold178 = {178}
	print(hold178[1])
	local hold179 = {179}
	print(hold179[1])
	local hold180 = {180}
	print(hold180[1])
	local hold181 = {181}
	print(hold181[1])
	local hold182 = {182}
	print(hold182[1])
	local hold183 = {183}
	print(hold183[1])
	local hold184 = {184}
	print(hold184[1])
	local hold185 = {185}
	print(hold185[1])
	local hold186 = {186}
	print(hold186[1])
	local hold187 = {187}
	print(hold187[1])
	local hold188 = {188}
	print(hold188[1])
	local hold189 = {189}
	print(hold189[1])
	local hold190 = {190}
	print(hold190[1])
	local hold191 = {191}
	print(hold191[1])
	local hold192 = {192}
	print(hold192[1])
	local hold193 = {193}
	print(hold193[1])
	local hold194 = {194}
	print(hold194[1])
	local hold195 = {195}
	print(hold195[1])
	do
		local dead = q .. "!"
		print(dead)
	end
	if take then
		local t = q
		t, p = p, t
		print(t)
	end
	print(p, q)
	print(hold0[1])
	print(hold1[1])
	print(hold2[1])
	print(hold3[1])
	print(hold4[1])
	print(hold5[1])
	print(hold6[1])
	print(hold7[1])
	print(hold8[1])
	print(hold9[1])
	print(hold10[1])
	print(hold11[1])
	print(hold12[1])
	print(hold13[1])
	print(hold14[1])
	print(hold15[1])
	print(hold16[1])
	print(hold17[1])
	print(hold18[1])
	print(hold19[1])
	print(hold20[1])
	print(hold21[1])
	print(hold22[1])
	print(hold23[1])
	print(hold24[1])
	print(hold25[1])
	print(hold26[1])
	print(hold27[1])
	print(hold28[1])
	print(hold29[1])
	print(hold30[1])
	print(hold31[1])
	print(hold32[1])
	print(hold33[1])
	print(hold34[1])
	print(hold35[1])
	print(hold36[1])
	print(hold37[1])
	print(hold38[1])
	print(hold39[1])
	print(hold40[1])
	print(hold41[1])
	print(hold42[1])
	print(hold43[1])
	print(hold44[1])
	print(hold45[1])
	print(hold46[1])
	print(hold47[1])
	print(hold48[1])
	print(hold49[1])
	print(hold50[1])
	print(hold51[1])
	print(hold52[1])
	print(hold53[1])
	print(hold54[1])
	print(hold55[1])
	print(hold56[1])
	print(hold57[1])
	print(hold58[1])
	print(hold59[1])
	print(hold60[1])
	print(hold61[1])
	print(hold62[1])
	print(hold63[1])
	print(hold64[1])
	print(hold65[1])
	print(hold66[1])
	print(hold67[1])
	print(hold68[1])
	print(hold69[1])
	print(hold70[1])
	print(hold71[1])
	print(hold72[1])
	print(hold73[1])
	print(hold74[1])
	print(hold75[1])
	print(hold76[1])
	print(hold77[1])
	print(hold78[1])
	print(hold79[1])
	print(hold80[1])
	print(hold81[1])
	print(hold82[1])
	print(hold83[1])
	print(hold84[1])
	print(hold85[1])
	print(hold86[1])
	print(hold87[1])
	print(hold88[1])
	print(hold89[1])
	print(hold90[1])
	print(hold91[1])
	print(hold92[1])
	print(hold93[1])
	print(hold94[1])
	print(hold95[1])
	print(hold96[1])
	print(hold97[1])
	print(hold98[1])
	print(hold99[1])
	print(hold100[1])
	print(hold101[1])
	print(hold102[1])
	print(hold103[1])
	print(hold104[1])
	print(hold105[1])
	print(hold106[1])
	print(hold107[1])
	print(hold108[1])
	print(hold109[1])
	print(hold110[1])
	print(hold111[1])
	print(hold112[1])
	print(hold113[1])
	print(hold114[1])
	print(hold115[1])
	print(hold116[1])
	print(hold117[1])
	print(hold118[1])
	print(hold119[1])
	print(hold120[1])
	print(hold121[1])
	print(hold122[1])
	print(hold123[1])
	print(hold124[1])
	print(hold125[1])
	print(hold126[1])
	print(hold127[1])
	print(hold128[1])
	print(hold129[1])
	print(hold130[1])
	print(hold131[1])
	print(hold132[1])
	print(hold133[1])
	print(hold134[1])
	print(hold135[1])
	print(hold136[1])
	print(hold137[1])
	print(hold138[1])
	print(hold139[1])
	print(hold140[1])
	print(hold141[1])
	print(hold142[1])
	print(hold143[1])
	print(hold144[1])
	print(hold145[1])
	print(hold146[1])
	print(hold147[1])
	print(hold148[1])
	print(hold149[1])
	print(hold150[1])
	print(hold151[1])
	print(hold152[1])
	print(hold153[1])
	print(hold154[1])
	print(hold155[1])
	print(hold156[1])
	print(hold157[1])
	print(hold158[1])
	print(hold159[1])
	print(hold160[1])
	print(hold161[1])
	print(hold162[1])
	print(hold163[1])
	print(hold164[1])
	print(hold165[1])
	print(hold166[1])
	print(hold167[1])
	print(hold168[1])
	print(hold169[1])
	print(hold170[1])
	print(hold171[1])
	print(hold172[1])
	print(hold173[1])
	print(hold174[1])
	print(hold175[1])
	print(hold176[1])
	print(hold177[1])
	print(hold178[1])
	print(hold179[1])
	print(hold180[1])
	print(hold181[1])
	print(hold182[1])
	print(hold183[1])
	print(hold184[1])
	print(hold185[1])
	print(hold186[1])
	print(hold187[1])
	print(hold188[1])
	print(hold189[1])
	print(hold190[1])
	print(hold191[1])
	print(hold192[1])
	print(hold193[1])
	print(hold194[1])
	print(hold195[1])
end
f(3, 5, true)
f(7, 9, false)
