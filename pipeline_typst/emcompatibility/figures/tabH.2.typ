// 表 H.2 海水电极电位：冶金类别与相容偶（Compatible Couples）阶梯图
// 原生 Typst 表格编译为纯矢量 SVG；右侧 16 列绿阶梯按原图逐格着色。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.55pt + rgb("#444444"), inset: (x: 2.4pt, y: 2pt))
#let dg = rgb("#0bb051")
#let lg = rgb("#92ce54")
#let ec = rgb("#fbe8c8")
// 生成 16 列相容偶格：d 为深绿（最阴极）列，l 为浅绿（可相容）列，其余白色
#let gcols(d: (), l: ()) = range(16).map(i => {
  let c = if i in d { dg } else if i in l { lg } else { none }
  table.cell(fill: c)[]
})
#align(center, table(
  columns: (0.34fr, 2.3fr, 0.56fr, 16 * 0.155fr),
  align: (center + horizon, left + horizon, center + horizon, center + horizon),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header(
    [组\编号], [冶金类], [电动势 [V]], [相容偶],
  ),
  [1],
  [#strong[金 (Au)：]实心及镀层 \ 金铂合金 \ 锻造#strong[铂 (Pt)]],
  table.cell(fill: ec)[+0.15],
  ..gcols(d: (1,)),

  [2],
  [镀银铜上#strong[镀铑 (Rh)]],
  table.cell(fill: ec)[+0.05],
  ..gcols(l: (0,), d: (2,)),

  [3],
  [#strong[银 (Ag)：]实心或镀层 \ 高银合金],
  table.cell(fill: ec)[0],
  ..gcols(l: (1, 2), d: (3,)),

  [#strong[4] \ #strong[5]],
  [#strong[镍 (Ni)：]实心或镀层 \ 蒙乃尔合金 \ 高镍铜 (CuNi) 合金 \ #strong[铜 (Cu)：]实心或镀层 \ 低#strong[锌黄铜或青铜] \ 银 (Ag) 焊料 \ 德国银白色高铜镍 (CuNi) 合金 \ #strong[镍铬 (NiCr)] 合金 \ 奥氏体耐蚀#strong[钢]],
  table.cell(fill: ec)[−0.15],
  ..gcols(l: (1, 2, 3), d: (4,)),

  [6],
  [商用#strong[黄铜和青铜]],
  table.cell(fill: ec)[−0.25],
  ..gcols(l: (2, 3, 4), d: (5,)),

  [7],
  [#strong[高锌黄铜和青铜] \ 海军黄铜 \ 蒙茨黄铜],
  table.cell(fill: ec)[−0.30],
  ..gcols(l: (3, 4, 5), d: (6,)),

  [8],
  [18%铬（Cr）型耐腐蚀钢],
  table.cell(fill: ec)[−0.35],
  ..gcols(l: (3, 4, 5, 6), d: (7,)),

  [9],
  [#strong[镀铬 (Cr)] \ #strong[镀锡 (Sn)] \ 12% 铬型耐蚀钢],
  table.cell(fill: ec)[−0.45],
  ..gcols(l: (4, 5, 6, 7), d: (8,)),

  [10],
  [#strong[锡 (Sn)] 镀层 \ 铅锡镀层板 \ 锡铅 (SnPb) 焊料],
  table.cell(fill: ec)[−0.50],
  ..gcols(l: (5, 6, 7, 8), d: (9,)),

  [11],
  [#strong[铅 (Pb)：]实心或镀层 \ 高铅 (Pb) 合金],
  table.cell(fill: ec)[−0.55],
  ..gcols(l: (6, 7, 8, 9), d: (10,)),

  [12],
  [2000 系列#strong[变形铝合金 (Al)]],
  table.cell(fill: ec)[−0.60],
  ..gcols(l: (8, 9, 10), d: (11,)),

  [13],
  [#strong[铁 (Fe)]，锻制、灰口或可锻 \ 普通#strong[碳钢]和低合金钢 \ 阿姆科铁],
  table.cell(fill: ec)[−0.70],
  ..gcols(l: (8, 9, 10, 11), d: (12,)),

  [14],
  [#strong[铝 (Al)：]2000 系列以外的变形铝合金 \ #strong[铝 (Al)：]硅型铸造合金],
  table.cell(fill: ec)[−0.75],
  ..gcols(l: (9, 10, 11, 12), d: (13,)),

  [15],
  [#strong[铝 (Al)：]非硅型铸造合金 \ #strong[镉 (Cd)：]镀层及铬酸盐处理 (Cr)],
  table.cell(fill: ec)[−0.80],
  ..gcols(l: (10, 11, 12, 13), d: (14,)),

  [16],
  [热浸镀锌 (Zn) 板 \ #strong[镀锌钢]],
  table.cell(fill: ec)[−1.05],
  ..gcols(l: (14,), d: (15,)),

  [17],
  [锌 (Zn)：锻制 \ 锌 (Zn) 基压铸合金 \ 镀锌 (Zn)],
  table.cell(fill: ec)[−1.10],
  ..gcols(l: (15,)),

  [18],
  [#strong[镁 (Mg)] 及镁基合金：铸造或锻造],
  table.cell(fill: ec)[−1.60],
  ..gcols(l: (15,)),
))

// 图例：深绿 = 最阴极；浅绿 = 阳极性成员
#v(2pt)
#table(
  columns: (12pt, 1fr),
  stroke: none,
  inset: (x: 3pt, y: 1.5pt),
  align: left + horizon,
  table.cell(fill: dg)[],
  [表示该系列中最阴极（最高贵）的成员],
  table.cell(fill: lg)[],
  [表示该系列的阳极成员（最不高贵）],
)
