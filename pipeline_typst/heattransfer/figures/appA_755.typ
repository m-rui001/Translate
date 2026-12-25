#set page(width: 11.95cm, height: 10.64cm, margin: (left: 0.01cm, top: 0.05cm, right: 0pt, bottom: 0pt))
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
#align(center)[#text(size: 8.2pt)[*表* #text(fill: rgb("#2e6db4"))[*A.2*]　非金属固体的物性]]
#v(0.55em)

#let rows = (
  ([氧化铝 (Al#sub[2]O#sub[3])], [], [], [], [], []),
  ([#h(0.9em)等离子喷涂涂层], num("20"), [], [], num("≈4"), []),
  ([#h(0.9em)HVOF 喷涂涂层], num("20"), [], [], num("≈14"), []),
  ([#h(0.9em)多晶（98% 致密）], num("0"), [], num("725"), num("40"), []),
  ([], num("27"), num("3900"), num("779"), num("36"), num("1.19e-5")),
  ([], num("127"), [], num("940"), num("26"), []),
  ([], num("577"), [], num("1200"), num("10"), []),
  ([], num("1077"), [], num("1270"), num("6.1"), []),
  ([], num("1577"), [], num("1350"), num("5.6"), []),
  ([#h(0.9em)单晶（蓝宝石）], num("0"), [], num("725"), num("52"), []),
  ([], num("27"), num("3980"), num("779"), num("46"), num("1.48e-5")),
  ([], num("127"), [], num("940"), num("32"), []),
  ([], num("577"), [], num("1180"), num("13"), []),
  ([石棉], [], [], [], [], []),
  ([#h(0.9em)水泥板], num("20"), num("1920"), num("1000"), num("0.6"), []),
  ([#h(0.9em)纤维，密实], num("20"), num("1930"), [], num("0.8"), []),
  ([#h(0.9em)纤维，松散], num("20"), num("980"), [], num("0.14"), []),
  ([#h(0.9em)沥青], num("20-25"), [], [], num("0.75"), []),
  ([牛肉（瘦，新鲜）], num("25"), num("1070"), num("3400"), num("0.48"), num("1.35e-7")),
  ([砖], [], [], [], [], []),
  ([#h(0.9em)B & W K-28 保温], num("300"), [], [], num("0.3"), []),
  ([], num("1000"), [], [], num("0.4"), []),
  ([#h(0.9em)水泥], num("10"), num("720"), [], num("0.34"), []),
  ([#h(0.9em)普通], num("0-1000"), [], [], num("0.7"), []),
  ([#h(0.9em)铬], num("100"), [], [], num("1.9"), []),
  ([#h(0.9em)面层], num("20"), [], [], num("1.3"), []),
  ([#h(0.9em)烧结黏土], num("24"), num("1920"), num("800"), num("0.81-0.98"), []),
  ([#h(0.9em)保温耐火砖], num("300"), num("2000"), num("960"), num("0.1"), num("5.4e-8")),
  ([], num("1000"), [], [], num("0.2"), []),
  ([黄油], num("20"), num("920"), num("2520"), num("0.22"), num("9.5e-6")),
  ([碳], [], [], [], [], []),
  ([#h(0.9em)金刚石（IIb 型）], num("20"), num("≈3250"), num("510"), num("1350.0"), num("8.1e-4")),
  ([#h(0.9em)石墨], num("20"), num("≈1730"), num("≈710"), [#emph[k] 随结构变化], []),
  ([#h(0.9em)AGOT 石墨], [], [], [], [], []),
  ([#h(1.8em)⊥ 垂直于挤压轴], num("0"), [], [], num("141"), []),
  ([], num("27"), num("1700"), num("800"), num("138"), []),
  ([], num("500"), num("1600"), [], num("59.1"), []),
  ([#h(1.8em)∥ 垂直于挤压轴], num("0"), [], [], num("230"), []),
  ([], num("27"), num("1700"), num("800"), num("220"), []),
  ([], num("500"), num("1600"), [], num("93.6"), []),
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
