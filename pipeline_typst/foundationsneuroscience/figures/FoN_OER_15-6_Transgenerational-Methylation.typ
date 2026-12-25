// ============================================================
//  图：跨代甲基化遗传（FoN_OER_15-6_Transgenerational-Methylation，1281x632）
//  家系图：应激（橙色闪电）作用于带甲基化标记的雌性亲代，
//  其子代及部分后代表现出甲基化标记（圆圈/方框内的黑色圆点）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 632 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 家系符号：带 4 个甲基化黑点的圆圈或方框
#let person(cx, cy, female: true, marked: false, w: 96, h: 80) = {
  if female {
    draw.circle(P(cx, cy), radius: (w / 2 * u), fill: white, stroke: 2pt + black)
  } else {
    draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: white, stroke: 2pt + black)
  }
  if marked {
    for (dx, dy) in ((-15, -14), (15, -14), (-15, 14), (15, 14)) {
      draw.circle(P(cx + dx, cy + dy), radius: 0.085, fill: rgb("#2a2a2a"), stroke: none)
    }
  }
}
// 水平/垂直连线
#let link(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 1.8pt + black)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 632), fill: white, stroke: none)

  // 应激标识
  T(P(100, 105), [应激], size: 14pt)
  // 两个橙色闪电箭头指向雌性亲代
  for dy in (-30, 10) {
    let pts = (P(165, 95 + dy), P(200, 80 + dy), P(185, 100 + dy), P(215, 100 + dy), P(180, 125 + dy), P(195, 105 + dy))
    draw.line(..pts, close: true, fill: rgb("#e0552a"), stroke: 1pt + DRED)
  }
  // 亲代：标记雌性 + 未标记雄性
  person(250, 100, female: true, marked: true)
  person(360, 100, female: false, marked: false)
  link(298, 100, 312, 100)
  link(250, 145, 250, 195)
  link(360, 145, 360, 195)
  link(250, 195, 360, 195)
  link(305, 195, 305, 240)

  // 第二代：3 个子女（2 女 1 男，均标记）
  link(145, 240, 465, 240)
  person(145, 290, female: true, marked: true)
  person(305, 290, female: true, marked: true)
  person(465, 290, female: false, marked: true)
  for x in (145, 305, 465) { link(x, 240, x, 250) }

  // 第二代配偶（左侧未标记雄性；右侧与第三代相连的未标记个体）
  person(60, 290, female: false, marked: false)
  link(108, 290, 97, 290)
  link(35, 330, 35, 395)
  link(35, 395, 105, 395)

  // 第三代：左侧分支（未标记雄性 × 标记雌性 → 4 个后代）
  link(170, 395, 280, 395)
  link(225, 395, 225, 450)
  link(145, 450, 305, 450)
  person(145, 505, female: false, marked: true)
  person(305, 505, female: false, marked: true)

  // 右侧家系：未标记雌雄婚配
  person(700, 100, female: true, marked: false)
  person(800, 100, female: false, marked: false)
  link(748, 100, 752, 100)
  link(700, 145, 700, 200)
  link(800, 145, 800, 200)
  link(700, 200, 800, 200)
  link(750, 200, 750, 240)
  link(660, 240, 850, 240)
  person(660, 290, female: true, marked: false)
  person(750, 290, female: false, marked: false)
  person(850, 290, female: true, marked: false)

  // 右侧第三代交配
  link(750, 330, 750, 395)
  link(660, 330, 660, 395)
  link(660, 395, 750, 395)
  link(705, 395, 705, 440)
  link(600, 440, 810, 440)
  person(600, 500, female: true, marked: false)
  person(810, 500, female: true, marked: false)
  person(705, 500, female: false, marked: false)
  // 标记男性与未标记女性连接
  link(465, 290, 560, 290)
  link(560, 290, 560, 330)
  link(560, 330, 600, 330)
  link(600, 330, 600, 440)
})
