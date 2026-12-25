#set page(width: 11.96cm, height: 10.85cm, margin: (left: 0.01cm, top: 0.05cm, right: 0pt, bottom: 0pt))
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
  ([热解石墨], [], [], [], [], []),
  ([#h(0.9em)⊥ 垂直于层平面], num("0"), [], [], num("10.6"), []),
  ([], num("27"), num("2200"), num("710"), num("9.5"), []),
  ([], num("227"), [], [], num("5.4"), []),
  ([], num("1027"), [], [], num("1.9"), []),
  ([#h(0.9em)∥ 垂直于层平面], num("0"), [], [], num("2230"), []),
  ([], num("27"), num("2200"), num("710"), num("2000"), []),
  ([], num("227"), [], [], num("1130"), []),
  ([], num("1027"), [], [], num("400"), []),
  ([硬纸板], num("0-20"), num("790"), [], num("0.14"), []),
  ([波特兰水泥], num("34"), num("2010"), [], num("0.7"), []),
  ([黏土], [], [], [], [], []),
  ([#h(0.9em)耐火黏土], num("500-750"), [], [], num("1.0"), []),
  ([#h(0.9em)砂质黏土], num("20"), num("1780"), [], num("0.9"), []),
  ([煤], [], [], [], [], []),
  ([#h(0.9em)无烟煤], num("900"), num("≈1500"), [], num("≈0.2"), []),
  ([#h(0.9em)褐煤], num("900"), [], [], num("≈0.1"), []),
  ([#h(0.9em)原位烟煤], [], num("≈1300"), [], num("0.5-0.7"), num("3 to 4e-7")),
  ([混凝土], [], [], [], [], []),
  ([#h(0.9em)石灰岩砾石], num("20"), num("1850"), [], num("0.6"), []),
  ([#h(0.9em)砂:水泥（3:1）], num("230"), [], [], num("0.1"), []),
  ([#h(0.9em)砂与砾石], num("24"), num("2400"), [], num("1.4-2.9"), []),
  ([], num("24"), num("2240"), num("900"), num("1.3-2.6"), []),
  ([], num("24"), num("2080"), [], num("1.0-1.9"), []),
  ([Corkboard (medium ρ)], num("30"), num("170"), [], num("0.04"), []),
  ([蛋清], num("20"), num("3400"), [], num("0.56"), num("1.37e-7")),
  ([玻璃], [], [], [], [], []),
  ([#h(0.9em)铅], num("44"), num("3040"), [], num("1.2"), []),
  ([#h(0.9em)Pyrex（硼硅玻璃）], num("60-100"), num("2210"), num("753"), num("1.3"), num("7.8e-7")),
  ([#h(0.9em)钠钙玻璃], num("-73"), [], num("610"), num("0.9"), []),
  ([], num("20"), num("2480"), num("750"), num("1.1"), []),
  ([], num("93"), [], num("866"), num("1.3"), []),
  ([玻璃纤维保温毡], num("24"), num("7.5-8.2"), num("800"), num("0.046-0.048"), []),
  ([], num("24"), num("13-14"), num("800"), num("0.037-0.039"), []),
  ([玻璃纤维管保温层], num("24"), num("56-88"), [], num("0.034"), []),
  ([], num("93"), [], [], num("0.040-0.047"), []),
  ([], num("204"), [], [], num("0.063-0.068"), []),
  ([石膏墙板], num("24"), num("640"), num("1150"), num("0.16"), []),
  ([冰], num("0"), num("917"), num("2100"), num("2.215"), num("1.15e-6")),
  ([象牙], num("80"), [], [], num("0.5"), []),
  ([月面尘埃（高真空）], num("250"), num("1500 ± 300"), num("≈600"), num("≈0.0006"), num("≈7e-10")),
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
