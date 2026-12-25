#set page(width: 11.96cm, height: 9.03cm, margin: (left: 0.01cm, top: 0.05cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.05pt, lang: "zh", region: "cn")

// 数值渲染：普通数值原样输出；形如 1.33e-7 的科学计数法渲染为 1.33 × 10^-7
#let num(s) = {
  if s == "" { [] } else {
    let p = s.split("e-")
    if p.len() == 2 { [$#p.at(0) times 10^(-#p.at(1))$] } else { [#s] }
  }
}


// 表头第 1 行：各列名称（斜体）
#let h1 = (
  table.cell(rowspan: 2, align: left + horizon)[#text(style: "italic")[材料]],
  [#text(style: "italic")[温度范围]],
  [#text(style: "italic")[密度]],
  [#text(style: "italic")[比热容]],
  [#text(style: "italic")[热导率]],
  [#text(style: "italic")[热扩散率]],
)
// 表头第 2 行：单位与符号
#let h2 = (
  [°C], [$rho$ (kg/m#super[3])], [$c_p$ (J/kg#sym.dot.c K)],
  [$k$ (W/m#sym.dot.c K)], [$alpha$ (m#super[2]/s)],
)
#align(right)[#text(size: 8pt)[*表* #text(fill: rgb("#2e6db4"))[*A.2*]: 非金属固体的物性…#h(0.6em)*续*]]
#v(0.55em)

#let rows = (
  ([氧化镁 85%（保温）], num("38"), num("≈200"), [], num("0.067"), []),
  ([], num("93"), [], [], num("0.071"), []),
  ([], num("150"), [], [], num("0.074"), []),
  ([], num("204"), [], [], num("0.08"), []),
  ([氧化镁], [], [], [], [], []),
  ([#h(0.9em)多晶（98% 致密）], num("27"), num("3500"), num("900"), num("48"), num("1.5e-5")),
  ([#h(0.9em)单晶], num("27"), num("3580"), num("900"), num("60"), num("1.9e-5")),
  ([聚合物], [], [], [], [], []),
  ([#h(0.9em)聚甲醛（POM，Delrin）], num("−18–100"), num("1420"), num("1470"), num("0.30-0.37"), []),
  ([#h(0.9em)聚丙烯酸酯（PMMA，Plexiglas）], num("25"), num("1180"), [], num("0.17"), []),
  ([#h(0.9em)丙烯腈-丁二烯-苯乙烯共聚物（ABS）], [], num("1060"), [], num("0.14-0.31"), []),
  ([#h(0.9em)环氧树脂（双酚 A，EP），浇铸], num("24-55"), num("1200"), [], num("≈0.22"), []),
  ([#h(0.9em)环氧/玻璃布层压板（G-10，FR4）], [], num("1800"), num("≈1600"), num("0.29"), num("≈1.0e-7")),
  ([#h(0.9em)聚酰胺（PA）], [], [], [], [], []),
  ([#h(1.8em)尼龙 6,6], num("0-49"), num("1120"), num("1470"), num("0.25"), num("1.5e-7")),
  ([#h(1.8em)尼龙 6,12], num("0-49"), num("1060"), num("1680"), num("0.22"), num("1.2e-7")),
  ([#h(0.9em)聚碳酸酯（PC，Lexan）], num("23"), num("1200"), num("1250"), num("0.29"), num("1.9e-7")),
  ([#h(0.9em)聚乙烯（PE）], [], [], [], [], []),
  ([#h(1.8em)HDPE], [], num("960"), num("2260"), num("0.33"), num("1.5e-7")),
  ([#h(1.8em)LDPE], [], num("920"), num("≈2100"), num("0.33"), num("≈1.7e-7")),
  ([#h(0.9em)聚酰亚胺（PI）], [], num("1430"), num("1130"), num("0.35"), num("2.2e-7")),
  ([#h(0.9em)聚丙烯（PP）], [], num("905"), num("1900"), num("0.17-0.20"), []),
  ([#h(0.9em)聚苯乙烯（PS）], [], num("1040"), num("≈1350"), num("0.10-0.16"), []),
  ([#h(1.8em)发泡（EPS）], num("4-55"), num("13-30"), num("1500"), num("0.035"), []),
  ([#h(0.9em)挤塑板], num("24"), num("22-58"), num("1500"), num("0.026-0.030"), []),
  ([#h(0.9em)聚四氟乙烯（PTFE，Teflon）], num("20"), num("2200"), num("1050"), num("0.25"), num("≈1.1e-7")),
  ([#h(0.9em)聚氯乙烯（PVC）], num("25"), num("1600"), [], num("0.16"), []),
  ([岩棉], num("24"), num("32-37"), num("800"), num("0.036-0.037"), []),
  ([], num("24"), num("45"), num("800"), num("0.033-0.035"), []),
  ([硬橡胶], num("0"), num("1200"), num("2010"), num("0.15"), num("6.2e-8")),
  ([二氧化硅气凝胶], num("0"), num("140"), [], num("0.024"), []),
  ([], num("120"), num("136"), [], num("0.022"), []),
  ([硅藻土], num("0"), num("320"), [], num("0.061"), []),
)
#let body = ()
#for r in rows { for c in r { body.push(c) } }
#align(center)[#block(width: 11.9cm)[
#table(
  columns: (1fr, 46pt, 35pt, 36pt, 40pt, 42pt),
  stroke: none,
  inset: (x: 2.4pt, y: 1.2pt),
  align: (left,) + (center,) * 5,
  table.hline(stroke: 0.9pt),
  table.header(..h1, ..h2),
  table.hline(stroke: 0.5pt),
  ..body,
  table.hline(stroke: 0.9pt),
)
]
]
