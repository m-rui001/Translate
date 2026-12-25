// ============================================================
//  图：内毛细胞转导（FoN_OER_29-6_Inner-Hair-Cell-Transduction，1281x~700）
//  左：静纤毛向长纤毛方向偏转 → 机械门控通道开放、K+ 内流、去极化、
//  Ca2+ 内流、递质释放；右：静纤毛未偏转 → 无去极化、无递质释放。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 毛细胞（杯状/柱状）与静纤毛：cx 中心，tilt 为偏转（- 向左，+ 向右）
#let hair-cell(cx, top, bot, tilt: 0, depol: true) = {
  // 细胞体（上宽下圆的柱状）
  draw.line(..(P(cx - 70, top), P(cx + 70, top), P(cx + 75, bot - 60), P(cx + 50, bot), P(cx - 50, bot), P(cx - 75, bot - 60)), close: true, fill: rgb("#f4f4f4"), stroke: 2pt + black)
  // 静纤毛（由短到长排列，向右逐渐增高）
  let hs = (60, 85, 110, 135)
  for i in range(4) {
    let bx = cx - 60 + i * 26
    let h = hs.at(i)
    let tipx = bx + tilt * h * 0.35
    draw.line(P(bx, top), P(tipx, top - h), stroke: 8pt + rgb("#e8e8e8"))
    draw.line(P(bx, top), P(tipx, top - h), stroke: 1.2pt + black)
    // 顶部小帽
    draw.circle(P(tipx, top - h), radius: 0.045, fill: rgb("#7a7a7a"), stroke: 0.8pt + black)
  }
  // 尖端连接（弹簧状小线）
  for i in range(3) {
    let bx = cx - 60 + i * 26
    let h1 = hs.at(i)
    let h2 = hs.at(i + 1)
    draw.line(P(bx + tilt * h1 * 0.35, top - h1), P(bx + 26 + tilt * h2 * 0.35, top - h2 + 12), stroke: 1.4pt + black)
  }
  // 机械门控通道（纤毛顶部的绿色小柱）
  for i in range(4) {
    let bx = cx - 60 + i * 26
    let h = hs.at(i)
    draw.rect(P(bx + tilt * h * 0.35 - 5, top - h - 6), P(bx + tilt * h * 0.35 + 5, top - h + 10), fill: rgb("#3fa55a"), stroke: 0.9pt + black, radius: 0.02)
  }
  // K+ 小点（绿色，进入细胞）
  for (x, y) in ((cx - 90, top - 30), (cx - 65, top + 10), (cx - 40, top - 40), (cx - 15, top + 5), (cx + 10, top - 50), (cx + 35, top + 12), (cx + 60, top - 35)) {
    draw.circle(P(x, y), radius: 0.07, fill: rgb("#3fa55a"), stroke: 0.8pt + black)
  }
  T(P(cx - 20, top - 180), [K#super[+]], size: 10pt)
  // 胞内钙离子与通道
  for s in (-1, 1) {
    draw.rect(P(cx + s * 80 - 14, top + 95), P(cx + s * 80 + 14, top + 120), fill: rgb("#8a5aa8"), stroke: 1.2pt + black, radius: 0.03)
  }
  T(P(cx - 110, top + 108), [Ca#super[2+]], size: 10pt)
  for (x, y) in ((cx - 55, top + 130), (cx - 30, top + 150), (cx - 65, top + 160), (cx + 30, top + 140), (cx + 55, top + 165)) {
    draw.circle(P(x, y), radius: 0.06, fill: rgb("#8a5aa8"), stroke: 0.7pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 左：偏转（去极化） ----------
  hair-cell(330, 240, 610, tilt: 0.6, depol: true)
  T(P(330, 320), [去极化], size: 11pt)
  // 递质囊泡（底部，圆内含小点）
  for (x, y) in ((290, 560), (330, 580), (370, 560)) {
    draw.circle(P(x, y), radius: 0.15, fill: rgb("#f4f4f4"), stroke: 1.4pt + black)
    for k in range(3) {
      draw.circle(P(x - 8 + k * 8, y + 2), radius: 0.035, fill: rgb("#3f9fd0"), stroke: none)
    }
  }
  T(P(450, 640), [神经递质], size: 11pt, anchor: "start")
  T(P(450, 668), [释放], size: 11pt, anchor: "start")
  // 传入轴突（杯状）
  draw.bezier(P(250, 650), P(330, 660), P(280, 650), P(310, 655), stroke: 2pt + black)
  draw.bezier(P(330, 660), P(410, 650), P(350, 668), P(380, 660), stroke: 2pt + black)
  draw.bezier(P(410, 650), P(400, 690), P(410, 675), P(405, 688), stroke: 2pt + black)
  draw.bezier(P(400, 690), P(260, 690), P(330, 700), P(290, 695), stroke: 2pt + black)
  draw.bezier(P(260, 690), P(250, 650), P(248, 675), P(248, 662), stroke: 2pt + black)
  T(P(200, 670), [传入], size: 11pt, anchor: "end")
  T(P(200, 698), [轴突], size: 11pt, anchor: "end")

  // 分隔线
  draw.line(P(640, 20), P(640, 680), stroke: 1.4pt + black)

  // ---------- 右：未偏转（无去极化） ----------
  hair-cell(950, 240, 610, tilt: -0.35, depol: false)
  T(P(950, 320), [无去极化], size: 11pt)
  // 囊泡（仍在细胞内，未释放）
  for (x, y) in ((910, 560), (950, 580), (990, 560)) {
    draw.circle(P(x, y), radius: 0.15, fill: rgb("#f4f4f4"), stroke: 1.4pt + black)
    for k in range(3) {
      draw.circle(P(x - 8 + k * 8, y + 2), radius: 0.035, fill: rgb("#3f9fd0"), stroke: none)
    }
  }
  // 传入轴突
  draw.bezier(P(870, 650), P(950, 660), P(900, 650), P(930, 655), stroke: 2pt + black)
  draw.bezier(P(950, 660), P(1030, 650), P(970, 668), P(1000, 660), stroke: 2pt + black)
  draw.bezier(P(1030, 650), P(1020, 690), P(1030, 675), P(1025, 688), stroke: 2pt + black)
  draw.bezier(P(1020, 690), P(880, 690), P(950, 700), P(910, 695), stroke: 2pt + black)
  draw.bezier(P(880, 690), P(870, 650), P(868, 675), P(868, 662), stroke: 2pt + black)
  T(P(830, 670), [传入], size: 11pt, anchor: "end")
  T(P(830, 698), [轴突], size: 11pt, anchor: "end")
})
