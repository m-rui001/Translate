#set page(width: 11.96cm, height: 10.16cm, margin: (left: 0.01cm, top: 0.05cm, right: 0pt, bottom: 0pt))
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
  ([二氧化硅], [], [], [], [], []),
  ([#h(0.9em)熔融石英玻璃], num("0"), [], num("703"), num("1.33"), []),
  ([], num("27"), num("2200"), num("745"), num("1.38"), num("8.4e-7")),
  ([], num("227"), [], num("988"), num("1.62"), []),
  ([#h(0.9em)单晶（石英）], [], [], [], [], []),
  ([#h(1.8em)⊥ 垂直于 c 轴], num("0"), [], num("709"), num("6.84"), []),
  ([], num("27"), num("2640"), num("743"), num("6.21"), []),
  ([], num("227"), [], num("989"), num("3.88"), []),
  ([#h(1.8em)∥ 垂直于 c 轴], num("0"), [], num("709"), num("11.6"), []),
  ([], num("27"), num("2640"), num("743"), num("10.8"), []),
  ([], num("227"), [], num("989"), num("6.00"), []),
  ([土壤（矿物）], [], [], [], [], []),
  ([#h(0.9em)Dry], num("15"), num("1500"), num("1840"), num("1."), num("4e-7")),
  ([#h(0.9em)Wet], num("15"), num("1930"), [], num("2."), []),
  ([土壤（按类型，干至湿）], [], [], [], [], []),
  ([#h(0.9em)黏土], [], [], [], num("1.1-1.6"), []),
  ([#h(0.9em)壤土], [], [], [], num("0.95-2.2"), []),
  ([#h(0.9em)砂], [], [], [], num("0.78-2.2"), []),
  ([#h(0.9em)粉砂], [], [], [], num("1.6-2.2"), []),
  ([石材], [], [], [], [], []),
  ([#h(0.9em)花岗岩（NTS）], num("20"), num("≈2640"), num("≈820"), num("1.6"), num("≈7.4e-7")),
  ([#h(0.9em)石灰岩（Indiana）], num("100"), num("2300"), num("≈900"), num("1.1"), num("≈5.3e-7")),
  ([#h(0.9em)砂岩（Berea）], num("25"), [], [], num("≈3"), []),
  ([#h(0.9em)板岩], num("100"), [], [], num("1.5"), []),
  ([木材（垂直纹理）], [], [], [], [], []),
  ([#h(0.9em)Ash], num("15"), num("740"), [], num("0.15-0.3"), []),
  ([#h(0.9em)轻木], num("15"), num("100"), [], num("0.05"), []),
  ([#h(0.9em)雪松], num("15"), num("480"), [], num("0.11"), []),
  ([#h(0.9em)Fir], num("15"), num("600"), num("2720"), num("0.12"), num("7.4e-8")),
  ([#h(0.9em)桃花心木], num("20"), num("700"), [], num("0.16"), []),
  ([#h(0.9em)Oak], num("20"), num("600"), num("2390"), num("0.1-0.4"), []),
  ([#h(0.9em)Particle board (medium ρ)], num("24"), num("800"), num("1300"), num("0.14"), num("1.3e-7")),
  ([#h(0.9em)北美油松], num("20"), num("450"), [], num("0.14"), []),
  ([#h(0.9em)花旗松胶合板], num("24"), num("550"), num("1200"), num("0.12"), num("1.8e-7")),
  ([#h(0.9em)锯末（干）], num("17"), num("128"), [], num("0.05"), []),
  ([], num("17"), num("224"), [], num("0.07"), []),
  ([#h(0.9em)云杉], num("20"), num("410"), [], num("0.11"), []),
  ([#h(0.9em)羊毛], num("20"), num("145"), [], num("0.05"), []),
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
