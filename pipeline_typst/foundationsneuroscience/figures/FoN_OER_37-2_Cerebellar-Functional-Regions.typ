// ============================================================
//  图：小脑的功能分区（FoN_OER_37-2_Cerebellar-Functional-Regions，1281x~550）
//  左：脊髓小脑（蚓部橙带、旁蚓区）与大脑小脑；右：前庭小脑
//  （绒球小结叶深色带）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 小脑轮廓（左右两半球，中间蚓部）
#let cerebellum(cx, cy, w, h, fillc: rgb("#f4f4f4")) = {
  draw.bezier(P(cx - w, cy + h * 0.15), P(cx - w * 0.85, cy - h * 0.45), P(cx - w * 0.98, cy - h * 0.15), P(cx - w * 0.92, cy - h * 0.35), stroke: 2.2pt + black)
  draw.bezier(P(cx - w * 0.85, cy - h * 0.45), P(cx - w * 0.3, cy - h * 0.7), P(cx - w * 0.65, cy - h * 0.62), P(cx - w * 0.45, cy - h * 0.68), stroke: 2.2pt + black)
  draw.bezier(P(cx - w * 0.3, cy - h * 0.7), P(cx, cy - h * 0.55), P(cx - w * 0.15, cy - h * 0.65), P(cx - w * 0.05, cy - h * 0.6), stroke: 2.2pt + black)
  draw.bezier(P(cx, cy - h * 0.55), P(cx + w * 0.3, cy - h * 0.7), P(cx + w * 0.05, cy - h * 0.6), P(cx + w * 0.15, cy - h * 0.65), stroke: 2.2pt + black)
  draw.bezier(P(cx + w * 0.3, cy - h * 0.7), P(cx + w * 0.85, cy - h * 0.45), P(cx + w * 0.45, cy - h * 0.68), P(cx + w * 0.65, cy - h * 0.62), stroke: 2.2pt + black)
  draw.bezier(P(cx + w * 0.85, cy - h * 0.45), P(cx + w, cy + h * 0.15), P(cx + w * 0.92, cy - h * 0.35), P(cx + w * 0.98, cy - h * 0.15), stroke: 2.2pt + black)
  draw.bezier(P(cx + w, cy + h * 0.15), P(cx + w * 0.45, cy + h * 0.5), P(cx + w * 0.8, cy + h * 0.4), P(cx + w * 0.65, cy + h * 0.5), stroke: 2.2pt + black)
  draw.bezier(P(cx + w * 0.45, cy + h * 0.5), P(cx + w * 0.2, cy + h * 0.35), P(cx + w * 0.35, cy + h * 0.45), P(cx + w * 0.25, cy + h * 0.4), stroke: 2.2pt + black)
  draw.bezier(P(cx + w * 0.2, cy + h * 0.35), P(cx, cy + h * 0.45), P(cx + w * 0.12, cy + h * 0.4), P(cx + w * 0.06, cy + h * 0.45), stroke: 2.2pt + black)
  draw.bezier(P(cx, cy + h * 0.45), P(cx - w * 0.2, cy + h * 0.35), P(cx - w * 0.06, cy + h * 0.45), P(cx - w * 0.12, cy + h * 0.4), stroke: 2.2pt + black)
  draw.bezier(P(cx - w * 0.2, cy + h * 0.35), P(cx - w * 0.45, cy + h * 0.5), P(cx - w * 0.25, cy + h * 0.4), P(cx - w * 0.35, cy + h * 0.45), stroke: 2.2pt + black)
  draw.bezier(P(cx - w * 0.45, cy + h * 0.5), P(cx - w, cy + h * 0.15), P(cx - w * 0.65, cy + h * 0.5), P(cx - w * 0.8, cy + h * 0.4), stroke: 2.2pt + black)
  // 叶片横纹
  for i in range(18) {
    let y = cy - h * 0.55 + i * h * 0.055
    let half = w * (0.3 + 0.6 * (1 - calc.abs(i - 8) / 12))
    if i < 16 {
      draw.bezier(P(cx - half, y + 10), P(cx - 15, y + 6), P(cx - half * 0.5, y + 2), P(cx - 30, y + 8), stroke: 1.1pt + rgb("#555555"))
      draw.bezier(P(cx + 15, y + 6), P(cx + half, y + 10), P(cx + 30, y + 8), P(cx + half * 0.5, y + 2), stroke: 1.1pt + rgb("#555555"))
    }
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 左：脊髓小脑 + 大脑小脑 ----------
  cerebellum(330, 300, 280, 220)
  // 蚓部橙色带
  draw.rect(P(300, 120), P(360, 480), fill: rgb("#f0c090"), stroke: 1.8pt + black, radius: 0.05)
  for i in range(14) {
    draw.bezier(P(302, 135 + i * 25), P(358, 130 + i * 25), P(325, 142 + i * 25), P(345, 138 + i * 25), stroke: 1pt + rgb("#a08060"))
  }
  // 虚线框（蚓部）
  draw.rect(P(285, 110), P(375, 490), fill: none, stroke: 1.8pt + black, radius: 0.05)

  // 标签
  T(P(330, 40), [脊髓小脑], size: 15.0pt)
  T(P(280, 90), [蚓部], size: 8pt, anchor: "east")
  T(P(400, 90), [大脑小脑], size: 8pt, anchor: "start")
  draw.line(P(395, 80), P(400, 100), stroke: 1.4pt + black)
  draw.line(P(395, 80), P(470, 80), stroke: 1.4pt + black)
  draw.line(P(470, 80), P(470, 100), stroke: 1.4pt + black)
  draw.line(P(330, 88), P(330, 115), stroke: 1.8pt + black)
  T(P(330, 520), [脊髓], size: 8.5pt)
  // 脊髓下端（小竖线）
  draw.line(P(310, 490), P(310, 520), stroke: 2pt + black)
  draw.line(P(350, 490), P(350, 520), stroke: 2pt + black)

  // ---------- 右：前庭小脑 ----------
  cerebellum(960, 300, 280, 220)
  // 绒球小结叶深色带（水平）
  draw.rect(P(880, 290), P(1040, 330), fill: rgb("#c0c0c0"), stroke: 1.8pt + black, radius: 0.05)
  // 虚线框
  draw.rect(P(870, 280), P(1050, 340), fill: none, stroke: 1.8pt + black, radius: 0.05)

  T(P(960, 60), [前庭小脑], size: 15.0pt)
  draw.line(P(960, 75), P(960, 275), stroke: 1.8pt + black)
})
