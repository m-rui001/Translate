// appA -- 附录 A　细菌学资源
#import "../template.typ": *
#chopen([附录 A　细菌学资源], [Appendix A: Bacteriology Resource])

#tabwrap(table(
  columns: (0.13fr, 0.19fr, 0.69fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("A.1", [用于鉴别肠杆菌科的生化试验与培养基])]],
  table.cell(fill: c-soft, [#tcell([试验], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([结果外观], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([说明], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([MacConkey（MAC）培养基], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/part-1.png", height: 1.92cm))], size: 8.4pt, head: false)]), table.cell([#tcell([#strong[MacConkey 培养基：] 加入胆盐和结晶紫以抑制革兰阳性菌；乳糖发酵产生酸性产物，使结晶紫（同时也是 pH 指示剂）变为粉红色。], size: 8.4pt, head: false)]),
  table.cell([#tcell([伊红美蓝（EMB）培养基], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/part-2.png", height: 1.92cm))], size: 8.4pt, head: false)]), table.cell([#tcell([#strong[EMB 培养基：] 伊红和亚甲蓝抑制革兰阳性菌生长；乳糖发酵产生酸性产物，使亚甲蓝变为紫色，或在高度发酵乳糖时产生绿色金属光泽。], size: 8.4pt, head: false)]),
  table.cell([#tcell([Kligler 铁琼脂（KIA）], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/part-3-300x190.png", height: 2.19cm))], size: 8.4pt, head: false)]), table.cell([#tcell([#strong[培养基成分：]（C）对照，（1）葡萄糖，（2）乳糖，（3）蛋白胨，（4A）酚红，（4B）硫代硫酸钠，（5）铁#linebreak()所有肠杆菌科细菌首先发酵葡萄糖，使颜色由红变黄。#linebreak()如果微生物能发酵乳糖，则其次发酵乳糖，也产生酸性终产物，培养基保持黄色。#linebreak()如果不能发酵乳糖，则利用蛋白胨并产生碱性产物，使斜面恢复红色。#linebreak()黑色为硫化亚铁，由 H#sub[2]S 与培养基中的铁反应产生。], size: 8.4pt, head: false)]),
  table.cell([#tcell([脲酶试验], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/part-4.png", height: 2.30cm))], size: 8.4pt, head: false)]), table.cell([#tcell([如果微生物产生脲酶，则可分解培养基中的尿素。#linebreak()氨是该酶反应的碱性产物，使 pH 指示剂（酚红）变为粉红色。], size: 8.4pt, head: false)]),
  table.cell([#tcell([柠檬酸盐试验], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/part-5.png", height: 2.08cm))], size: 8.4pt, head: false)]), table.cell([#tcell([如果微生物产生柠檬酸酶，培养基中的柠檬酸盐被分解为草酰乙酸和乙酸。#linebreak()草酰乙酸进一步氧化为丙酮酸和 CO#sub[2]。CO#sub[2] 与培养基中的 Na 结合形成碳酸氢钠。这是碱性产物，使 pH 指示剂（溴酚蓝）由绿变蓝。], size: 8.4pt, head: false)]),
  table.cell([#tcell([SIM 试验], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/part-6.png", height: 2.07cm))], size: 8.4pt, head: false)]), table.cell([#tcell([#strong[S——H#sub[2]S 产生：] 与 KIA（见上）类似的过程。#linebreak()#strong[I——吲哚产生：] 色氨酸分解为氨、丙酮酸和吲哚。吲哚与 Kovac 试剂反应产生红色。#linebreak()#strong[M——动力：] 动力表现为沿穿刺线全长向外辐射生长。], size: 8.4pt, head: false)]),
  table.cell([#tcell([氧化酶试验], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/8.png", height: 1.38cm))], size: 8.4pt, head: false)]), table.cell([#tcell([如果微生物具有细胞色素 c，则可将 TMPD 氧化为深紫色。#linebreak()缺乏细胞色素 c 的微生物仍可将氧作为末端电子受体，只是不利用细胞色素 c。], size: 8.4pt, head: false)]),
  table.cell([#tcell([苯乙醇（PEA）琼脂], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/9.jpg", height: 2.01cm))], size: 8.4pt, head: false)]), table.cell([#tcell([允许革兰阳性微生物（尤其是球菌）生长#linebreak()抑制大多数革兰阴性菌和真菌#linebreak()PEA 琼脂用于抑制常见污染菌，如#emph[大肠埃希菌]和#emph[变形杆菌属]], size: 8.4pt, head: false)]),
  table.cell([#tcell([胰蛋白胨大豆琼脂（TSA）], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/10.svg", height: 2.30cm))], size: 8.4pt, head: false)]), table.cell([#tcell([允许革兰阳性微生物（尤其是球菌）生长#linebreak()抑制大多数革兰阴性菌和真菌#linebreak()PEA 琼脂用于抑制常见污染菌，如#emph[大肠埃希菌]和#emph[变形杆菌属]], size: 8.4pt, head: false)]),
  table.cell([#tcell([甘露醇高盐琼脂（MSA）], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/A-Staphylococcus-aureus-and-B-Staphylococcus-epidermidis-on-mannitol-salt-Agar-300x124.png", height: 1.43cm))], size: 8.4pt, head: false)]), table.cell([#tcell([甘露醇高盐琼脂含高浓度盐（约 7.5–10% NaCl），对大多数细菌具有抑制作用——使 MSA 对大多数革兰阴性菌具选择性，并对某些耐高盐的革兰阳性菌（葡萄球菌、肠球菌和微球菌科）具选择性。], size: 8.4pt, head: false)]),
  table.cell([#tcell([血琼脂平板（BAP）], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/12.png", height: 1.92cm))], size: 8.4pt, head: false)]), table.cell([#tcell([BAP 检测微生物产生溶血素的能力。#linebreak()这些溶血素的溶血程度有助于鉴别#emph[葡萄球菌属]、#emph[链球菌属]和#emph[肠球菌属]的成员。], size: 8.4pt, head: false)]),
))

#figimg("A.1", [标本], "figures/Bacteriology-flowchart.png", width: 14.6cm)

#strong[图像说明]

图 A.1：流程图。标本。指向粪便、组织、乳汁、尿液排出物以及各种渗出物。指向（1）#emph[耶尔森菌属]冷增菌，（2）常规培养，（3）#emph[沙门菌属]。血琼脂（BA）/MacConkey 琼脂指向 37 ℃ 需氧培养 24–48 小时，再指向菌落。菌落指向（1）MacConkey 琼脂上无生长（仅在血琼脂上生长）/非肠杆菌科成员，以及（2）MacConkey 琼脂和血琼脂上均有生长、革兰阴性杆菌、发酵型（O-F 试验）、氧化酶阴性，再指向#emph[肠杆菌科]（推定）。指向完整鉴定：API 20E 试条或常规试验。也指向 MacConkey 琼脂上的反应，可为乳糖阳性（粉红色菌落）或乳糖阴性（苍白菌落）。乳糖阳性的菌落特征和/或生化试验：（1）#emph[大肠埃希菌]——IMViC 试验 +/+/-/-，血琼脂上溶血（部分），黏液型（罕见）；（2）#emph[肺炎克雷伯菌]——黏液型菌落、无动力；（3）#emph[产气肠杆菌]——黏液型菌落、有动力；（4）#emph[成团肠杆菌、阪崎克罗诺杆菌、无羧酸莱克勒菌、赫氏埃希菌]（部分乳糖阴性）——黄色色素；（5）#emph[红褐沙雷菌]——产红色色素，25 ℃ 时最佳。乳糖阴性的菌落特征和/或生化试验：（1）#emph[沙门菌属]（大多数）——无气味，TSI R/Y/H#sub[2]S +，赖氨酸 +，柠檬酸盐 +；（2）#emph[塔氏爱德华菌]——TSI R/Y/H#sub[2]S +，赖氨酸 +，柠檬酸盐 -，吲哚 +；（3）#emph[普通变形杆菌]和#emph[奇异变形杆菌]——血琼脂上迁徙生长，恶臭，H#sub[2]S +，赖氨酸 -，脲酶 +，苯丙氨酸 +；（4）#emph[摩根摩根菌]——H#sub[2]S -，赖氨酸 -，脲酶 +，苯丙氨酸 +，柠檬酸盐 -；（5）#emph[普罗威登斯菌属]——H#sub[2]S -，赖氨酸 -，脲酶可变，苯丙氨酸 +，柠檬酸盐 +；（6）#emph[黏质沙雷菌]——红色色素在 25 ℃ 最佳，少数在 37 ℃ 产生；（7）#emph[异型柠檬酸杆菌]（部分乳糖 +）——IMViC +/+/-/+，丙二酸盐 +，脲酶 +。

#strong[图片来源]

图 A.1：标本。依合理使用条款并重绘。访问 https://veteriankey.com/enterobacteriaceae 获取该图、资源及其他信息。
