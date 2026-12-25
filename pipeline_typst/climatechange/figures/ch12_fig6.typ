// =====================================================================
// 图 12-6 —— 2021 年生活在极端贫困中的人口比例
// 原图：figures/ch12_fig6.png（1200×835）
// OWID 风格世界地图：浅米（低）→ 深红（高）；斜线为无数据。
// 极端贫困 = 低于每日 2.15 美元国际贫困线（2017 年购买力平价）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_world.typ": world-regions

#let W = 1200
#let H = 835
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let ox = 30
#let oy = 100
#let sc = 1.02
#let M(p) = (ox + p.at(0) * sc, oy + p.at(1) * sc)

#let base = rgb("#f8efdd")
#let fill-colors = (
  "北美洲": base, "格陵兰": base, "中美洲": rgb("#f0c8a0"),
  "加勒比地区": base, "南美洲": base, "欧洲": base,
  "北非": base, "西非": rgb("#e8602a"),
  "中非": rgb("#e05a24"), "东非": rgb("#c8321a"),
  "南部非洲": rgb("#f0a070"), "马达加斯加": rgb("#e8a070"),
  "中东": base, "俄罗斯": base, "中亚": base,
  "中国": base, "印度": rgb("#f0c080"), "东南亚": rgb("#f5d8b8"),
  "日本": base, "印度尼西亚": rgb("#f5d8b8"), "澳大利亚": base, "新西兰": base,
)

// 无数据斜线区：区域名 → 近似包围框
#let hatch-regions = (
  "格陵兰": (252, 42, 340, 100),
  "北非": (452, 200, 562, 240),
  "中亚": (628, 162, 705, 198),
  "中东": (606, 188, 676, 240),
  "南部非洲": (480, 388, 528, 432),
  "加勒比地区": (238, 258, 268, 272),
)

#let hatch-box(x0, y0, x1, y1) = {
  for i in range(0, 30) {
    let xa = x0 + i * 9
    let a = (calc.max(x0, xa - (y1 - y0)), y1)
    let b = (calc.min(x1, xa), y0)
    if a.at(0) < b.at(0) { ln(a, b, stroke: st(rgb("#9a9a9a"), 0.8pt)) }
  }
}

// 10% 级渐变色阶（0,3,10,20,30,40,50,60,70,80,90,100）
#let grad = (
  (rgb("#fbf1dc"), 0, 62), (rgb("#f7dfb0"), 62, 124), (rgb("#f5c48a"), 124, 186),
  (rgb("#f0a068"), 186, 248), (rgb("#e87840"), 248, 310), (rgb("#d85028"), 310, 372),
  (rgb("#c03028"), 372, 434), (rgb("#a81e2a"), 434, 496), (rgb("#8a1020"), 496, 558),
  (rgb("#700818"), 558, 620),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题与副标题
  txt(10, 38, [2021 年极端贫困人口占比], size: 12.5pt, anchor: "west")
  txt(10, 74, [极端贫困定义为每日生活费低于国际贫困线 2.15 美元。该数据已按], size: 7pt, anchor: "west", fill: rgb("#444444"))
  txt(10, 98, [通胀及各国生活成本差异。], size: 7pt, anchor: "west", fill: rgb("#444444"))
  // OWID 标志
  rect(1102, 0, 1200, 66, fill: rgb("#123a6a"), stroke: none)
  txt(1151, 21, [Our World], size: 5.4pt, fill: white)
  txt(1151, 45, [in Data], size: 5.4pt, fill: white)

  // 陆地
  for r in world-regions {
    let name = r.at(0)
    let col = fill-colors.at(name, default: base)
    pl(r.at(1).map(M), fill: col, stroke: st(rgb("#644a34"), 0.7pt), close: true)
  }
  // 无数据斜线
  for r in world-regions {
    let name = r.at(0)
    if name in hatch-regions {
      let b = hatch-regions.at(name)
      hatch-box(ox + b.at(0) * sc, oy + b.at(1) * sc, ox + b.at(2) * sc, oy + b.at(3) * sc)
    }
  }

  // 图例
  txt(75, 706, [无数据], size: 6.2pt, anchor: "west")
  rect(75, 718, 148, 738, fill: rgb("#eeeeee"), stroke: st(rgb("#777777"), 0.8pt))
  for i in range(0, 13) {
    ln((84 + i * 5, 736), (90 + i * 5, 720), stroke: st(rgb("#888888"), 0.8pt))
  }
  for g in grad {
    rect(168 + g.at(1), 720, 168 + g.at(2), 738, fill: g.at(0), stroke: none)
  }
  let ticks = ((0, "0%"), (62, "3%"), (124, "10%"), (186, "20%"), (248, "30%"), (310, "40%"), (372, "50%"), (434, "60%"), (496, "70%"), (558, "80%"), (620, "90%"), (682, "100%"))
  for t in ticks {
    txt(168 + t.at(0), 708, t.at(1), size: 6.1pt, anchor: "west")
  }

  // 来源与注释
  txt(10, 766, [来源：世界银行贫困与不平等平台], size: 6.1pt, anchor: "west", fill: rgb("#555555"))
  txt(1190, 766, [CC BY], size: 5.7pt, anchor: "east", fill: rgb("#555555"))
  txt(10, 790, [注：该数据以 2017 年价格计的国际美元衡量。视国家和年份不同，它涉及可支配收入或消费], size: 5.7pt, anchor: "west", fill: rgb("#555555"))
  txt(10, 810, [人均。], size: 5.7pt, anchor: "west", fill: rgb("#555555"))
})
