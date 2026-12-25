// ============================================================
//  图：动作电位的时相（FoN_OER_6-3_Action-Potential-Phases，1281x~500）
//  膜电位曲线：静息 → 阈下去极化 → 上升相（超射）→ 下降相 →
//  后超极化 → 回到静息。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(200, 430), P(200, 40), stroke: 2pt + black)
  draw.line(P(200, 430), P(1100, 430), stroke: 2pt + black)
  // y 轴刻度 0
  draw.line(P(190, 120), P(230, 120), stroke: 1.8pt + black)
  T(P(170, 120), [0], size: 16pt, anchor: "end")
  draw.content(P(120, 280), stack(dir: ttb, .."Membrane Potential (mV)".clusters().map(c => text(size: 13pt, c))))

  // 虚线：阈电位 与 静息膜电位
  for i in range(34) {
    draw.line(P(640 + i * 14, 250), P(650 + i * 14, 250), stroke: 1.6pt + rgb("#666666"))
    draw.line(P(440 + i * 14, 360), P(450 + i * 14, 360), stroke: 1.6pt + rgb("#666666"))
  }

  // 膜电位曲线
  let oc = 2.4pt + black
  // 静息段
  draw.line(P(210, 365), P(600, 365), stroke: oc)
  // 阈下去极化小波（几个渐高）
  draw.bezier(P(600, 360), P(370, 290), P(640, 330), P(650, 310), stroke: oc)
  draw.bezier(P(640, 330), P(690, 320), P(655, 340), P(680, 330), stroke: oc)
  draw.bezier(P(690, 320), P(720, 280), P(700, 310), P(715, 295), stroke: oc)
  draw.bezier(P(720, 280), P(750, 300), P(730, 290), P(742, 298), stroke: oc)
  // 上升相：陡升至超射
  draw.bezier(P(750, 300), P(800, 80), P(760, 180), P(785, 100), stroke: oc)
  draw.bezier(P(800, 80), P(815, 90), P(808, 82), P(812, 85), stroke: oc)
  // 下降相：陡降
  draw.bezier(P(815, 90), P(845, 340), P(835, 170), P(838, 260), stroke: oc)
  // 后超极化（undershoot）
  draw.bezier(P(845, 340), P(890, 400), P(855, 385), P(875, 400), stroke: oc)
  draw.bezier(P(890, 400), P(940, 380), P(905, 405), P(925, 395), stroke: oc)
  // 回到静息
  draw.line(P(940, 380), P(1040, 365), stroke: oc)

  // 标签
  T(P(860, 55), [超射], size: 22pt)
  T(P(760, 200), [上升相], size: 18pt, anchor: "start")
  T(P(865, 230), [下降相], size: 18pt, anchor: "start")
  T(P(900, 450), [后超极化], size: 22pt)
  T(P(1120, 255), [阈值], size: 20pt, anchor: "start")
  T(P(1120, 365), [静息膜], size: 20pt, anchor: "start")
  T(P(1120, 395), [电位], size: 20pt, anchor: "start")
})
