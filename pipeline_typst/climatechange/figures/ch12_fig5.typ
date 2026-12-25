// =====================================================================
// 图 12-5 —— 2021 年人均 CO₂ 排放（化石燃料与工业）
// 原图：figures/ch12_fig5.png（1200×941）
// OWID 风格世界地图：深棕（高）→ 浅黄（低）；斜线为无数据。
// 陆地轮廓为矢量示意近似，按主要区域着色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_world.typ": world-regions

#let W = 1200
#let H = 941
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let ox = 28
#let oy = 112
#let sc = 1.04
#let M(p) = (ox + p.at(0) * sc, oy + p.at(1) * sc)

#let fill-colors = (
  "北美洲": rgb("#8a3a18"), "格陵兰": rgb("#a8431a"),
  "中美洲": rgb("#d06a1e"), "加勒比地区": rgb("#e07a2a"),
  "南美洲": rgb("#e07a2a"), "欧洲": rgb("#c05a1c"),
  "北非": rgb("#e07a2a"), "西非": rgb("#f2dfa8"),
  "中非": rgb("#edd28a"), "东非": rgb("#f0d490"),
  "南部非洲": rgb("#d8602a"), "马达加斯加": rgb("#e8d8a0"),
  "中东": rgb("#7a3518"), "俄罗斯": rgb("#8a3a18"),
  "中亚": rgb("#c05a1c"), "中国": rgb("#b84a1a"),
  "印度": rgb("#f0a03a"), "东南亚": rgb("#e07a2a"),
  "日本": rgb("#b8501a"), "印度尼西亚": rgb("#d06a1e"),
  "澳大利亚": rgb("#8a3a18"), "新西兰": rgb("#a8431a"),
)

#let hatch-box(x0, y0, x1, y1) = {
  for i in range(0, 30) {
    let xa = x0 + i * 9
    let a = (calc.max(x0, xa - (y1 - y0)), y1)
    let b = (calc.min(x1, xa), y0)
    if a.at(0) < b.at(0) { ln(a, b, stroke: st(rgb("#999999"), 0.8pt)) }
  }
}

#let swatches = (
  (rgb("#f2e8c8"), "0 t", 0), (rgb("#f5e8b0"), "0.1 t", 48), (rgb("#f7dd8a"), "0.2 t", 96),
  (rgb("#f5c862"), "0.5 t", 150), (rgb("#f0a53a"), "1 t", 222), (rgb("#e8842a"), "2 t", 282),
  (rgb("#d8601e"), "5 t", 342), (rgb("#b84a1a"), "10 t", 402), (rgb("#8a3a18"), "20 t", 470),
)
#let grad = (
  (rgb("#f2e8c8"), 0, 48), (rgb("#f5e0a0"), 48, 96), (rgb("#f7d478"), 96, 150),
  (rgb("#f5c050"), 150, 222), (rgb("#f0a030"), 222, 290), (rgb("#e88420"), 290, 355),
  (rgb("#d8641c"), 355, 420), (rgb("#b84a18"), 420, 490), (rgb("#8a3a18"), 490, 565),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题与副标题
  txt(10, 42, [2021 年人均 CO₂ 排放], size: 12.5pt, anchor: "west")
  txt(10, 82, [化石燃料和工业产生的二氧化碳（CO₂）排放¹。不包括土地利用变化。], size: 7pt, anchor: "west", fill: rgb("#444444"))
  // OWID 标志
  rect(1102, 0, 1200, 68, fill: rgb("#123a6a"), stroke: none)
  txt(1151, 22, [Our World], size: 5.4pt, fill: white)
  txt(1151, 46, [in Data], size: 5.4pt, fill: white)

  // 陆地
  for r in world-regions {
    let name = r.at(0)
    let col = fill-colors.at(name, default: rgb("#dddddd"))
    pl(r.at(1).map(M), fill: col, stroke: st(rgb("#6a4a30"), 0.7pt), close: true)
  }
  // 无数据斜线框（本图基本全有数据，仅少量小岛留白）

  // 图例
  txt(162, 800, [无数据], size: 6.2pt, anchor: "west")
  rect(162, 812, 230, 832, fill: rgb("#eeeeee"), stroke: st(rgb("#777777"), 0.8pt))
  for i in range(0, 12) {
    ln((170 + i * 5, 830), (176 + i * 5, 814), stroke: st(rgb("#888888"), 0.8pt))
  }
  for g in grad {
    rect(262 + g.at(1), 814, 262 + g.at(2), 832, fill: g.at(0), stroke: none)
  }
  let ticks = ((0, "0 t"), (48, "0.1 t"), (96, "0.2 t"), (150, "0.5 t"), (222, "1 t"), (290, "2 t"), (355, "5 t"), (420, "10 t"), (490, "20 t"))
  for t in ticks {
    txt(262 + t.at(0), 800, t.at(1), size: 6.1pt, anchor: "west")
  }
  // 右端箭头
  pl(((262 + 490, 814), (262 + 580, 823), (262 + 490, 832)), fill: rgb("#8a3a18"), stroke: none, close: true)

  // 来源与版权
  txt(10, 862, [来源：Our World in Data，基于全球碳计划（2023）], size: 6.1pt, anchor: "west", fill: rgb("#555555"))
  txt(1190, 862, [OurWorldInData.org/co2-and-greenhouse-gas-emissions • CC BY], size: 5.7pt, anchor: "east", fill: rgb("#555555"))

  // 脚注
  ln((10, 888), (1190, 888), stroke: st(rgb("#888888"), 0.9pt))
  txt(10, 910, [*1. 化石排放：* 化石排放衡量化石燃料燃烧以及工业生产直接排放的二氧化碳（CO₂）量], size: 5.7pt, anchor: "west", fill: rgb("#555555"))
  txt(10, 930, [如水泥和钢铁生产等过程。化石 CO₂ 包括煤炭、石油、天然气、火炬燃烧、水泥、钢铁及其他工业过程的排放。], size: 5.7pt, anchor: "west", fill: rgb("#555555"))
})
