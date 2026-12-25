// ============================================================
//  图：肌梭（FoN_OER_28-1_Muscle-Spindle，1281x~750）
//  骨骼肌纵剖面：梭外肌纤维（粉色带纹）、梭内肌纤维与肌梭（中央蓝绿囊），
//  右侧进入 Ia/II 类传入轴突（紫色）与 γ 运动神经元（绿色）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 750 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 750), fill: white, stroke: none)

  // ---------- 梭外肌纤维（左右两束纵向粉色带 + 横纹） ----------
  for side in (-1, 1) {
    let x0 = 560 + side * 130
    draw.rect(P(x0 - 55, 40), P(x0 + 55, 720), fill: rgb("#f2dcd0"), stroke: 1.6pt + black, radius: 0.1)
    for i in range(30) {
      draw.line(P(x0 - 52, 55 + i * 22), P(x0 + 52, 55 + i * 22), stroke: 0.8pt + rgb("#c8a898"))
    }
    // 肌纤维轮廓（纵向多条）
    for k in range(4) {
      draw.line(P(x0 - 40 + k * 26, 45), P(x0 - 40 + k * 26, 715), stroke: 1pt + rgb("#b89a8a"))
    }
  }

  // ---------- 肌梭（中央，蓝绿色纺锤形囊） ----------
  draw.line(..(P(560, 170), P(600, 210), P(610, 340), P(600, 470), P(560, 510), P(520, 470), P(510, 340), P(520, 210)), close: true, fill: rgb("#cfe8e0"), stroke: 2pt + black)
  // 梭内肌纤维（内部细纵条，带横纹）
  for k in range(3) {
    let x = 535 + k * 25
    draw.rect(P(x - 7, 220), P(x + 7, 460), fill: rgb("#f4f4f4"), stroke: 1.2pt + black, radius: 0.05)
    for i in range(14) {
      draw.line(P(x - 6, 230 + i * 17), P(x + 6, 230 + i * 17), stroke: 0.6pt + DGRAY)
    }
  }
  // 中央核袋区（深色）
  draw.rect(P(525, 300), P(595, 350), fill: rgb("#7a9a9a"), stroke: 1pt + black, radius: 0.05)
  for i in range(6) {
    draw.circle(P(535 + i * 10, 325), radius: 0.035, fill: rgb("#3a5a5a"), stroke: none)
  }

  // ---------- 传入轴突（紫色）：Group Ia 与 Group II ----------
  // Group Ia：自右下方向左上弯入肌梭中央
  for k in range(3) {
    draw.bezier(P(760, 70 + k * 12), P(660, 240 + k * 10), P(710, 150 + k * 10), P(680, 200 + k * 10), stroke: 2.2pt + rgb("#c060a0"))
    draw.bezier(P(660, 240 + k * 10), P(620, 320 + k * 8), P(640, 280 + k * 8), P(630, 300 + k * 8), stroke: 2.2pt + rgb("#c060a0"))
  }
  // Group II：自右上方向下弯入肌梭
  for k in range(2) {
    draw.bezier(P(760, 130 + k * 14), P(700, 260 + k * 10), P(730, 190 + k * 10), P(715, 225 + k * 10), stroke: 2.2pt + rgb("#8a4aa0"))
    draw.bezier(P(700, 260 + k * 10), P(640, 380 + k * 8), P(670, 320 + k * 8), P(655, 355 + k * 8), stroke: 2.2pt + rgb("#8a4aa0"))
  }
  // 轴突上的小环（髓鞘/分支示意）
  for (x, y) in ((710, 150), (735, 195), (720, 240)) {
    draw.circle(P(x, y), radius: 0.07, fill: rgb("#f4d0e8"), stroke: 1.2pt + rgb("#8a4aa0"))
    draw.circle(P(x - 12, y + 4), radius: 0.07, fill: rgb("#f4d0e8"), stroke: 1.2pt + rgb("#8a4aa0"))
  }
  // γ 运动神经元（绿色）：自右下进入肌梭下半部
  for k in range(2) {
    draw.bezier(P(850, 420 + k * 16), P(760, 470 + k * 12), P(805, 445 + k * 12), P(780, 460 + k * 12), stroke: 2.2pt + rgb("#3fa55a"))
    draw.bezier(P(760, 470 + k * 12), P(620, 455 + k * 8), P(690, 470 + k * 10), P(650, 462 + k * 8), stroke: 2.2pt + rgb("#3fa55a"))
  }

  // ---------- 标签 ----------
  T(P(100, 60), [梭外], size: 11pt)
  T(P(100, 88), [肌纤维], size: 11pt)
  ARR(P(260, 75), P(455, 95), stroke: 0.9pt + black, scale: 0.42)
  T(P(100, 200), [梭内], size: 11pt)
  T(P(100, 228), [肌纤维], size: 11pt)
  ARR(P(255, 210), P(365, 235), stroke: 0.9pt + black, scale: 0.42)
  T(P(880, 90), [II 类], size: 11pt, anchor: "start")
  T(P(880, 118), [传入轴突], size: 11pt, anchor: "start")
  ARR(P(875, 100), P(800, 110), stroke: 0.9pt + black, scale: 0.42)
  T(P(880, 255), [Ia 类], size: 11pt, anchor: "start")
  T(P(880, 283), [传入轴突], size: 11pt, anchor: "start")
  ARR(P(875, 265), P(815, 265), stroke: 0.9pt + black, scale: 0.42)
  T(P(880, 385), [肌梭], size: 11pt, anchor: "start")
  ARR(P(875, 385), P(630, 390), stroke: 0.9pt + black, scale: 0.42)
  T(P(880, 470), [γ 运动], size: 11pt, anchor: "start")
  T(P(880, 498), [神经元], size: 11pt, anchor: "start")
  ARR(P(875, 478), P(800, 465), stroke: 0.9pt + black, scale: 0.42)
})
