// ============================================================
//  图：脊髓的分段（FoN_OER_20-3_Spinal-Cord，1281x826）
//  左侧脑与脊柱侧面：颈段（绿/紫）、胸段（灰）、腰段（蓝）、骶段（橙）；
//  右侧为四个代表性脊髓横断面（灰质蝴蝶形 + 白质）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 826 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 椎骨小块
#let vert(x, y, col, w: 42, h: 20) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: col, stroke: 1pt + black, radius: 0.04)
}
// 脊髓横断面：cx, cy 中心，r 半径，形状：cervical/thoracic/lumbar/sacral
#let section(cx, cy, r, kind) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 2pt + black)
  // 灰质蝴蝶形
  let w = r * 0.28
  let h = r * 0.45
  // 四角（背角/腹角）
  let horn = if kind == "cervical" or kind == "lumbar" { 1.0 } else if kind == "thoracic" { 0.55 } else { 0.85 }
  draw.line(..(P(cx - w, cy - h * horn), P(cx - w * 0.3, cy - h * 0.5), P(cx, cy - h * 0.25), P(cx + w * 0.3, cy - h * 0.5), P(cx + w, cy - h * horn),
    P(cx + w * 1.2, cy + h * 0.2), P(cx + w * 0.7, cy + h * 0.55), P(cx, cy + h * 0.25), P(cx - w * 0.7, cy + h * 0.55), P(cx - w * 1.2, cy + h * 0.2)), close: true, fill: rgb("#b9b9b9"), stroke: 1.4pt + black)
  draw.circle(P(cx, cy), radius: 0.05, fill: white, stroke: 0.8pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 826), fill: white, stroke: none)

  // ---------- 左侧：脑与脊柱 ----------
  // 脑（小）
  draw.circle(P(300, 90), radius: (62 * u, 46 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(330, 120), radius: 24 * u, fill: rgb("#c9c9c9"), stroke: 1.2pt + black)
  for i in range(5) {
    draw.bezier(P(250, 70 + i * 12), P(300, 66 + i * 12), P(270, 68 + i * 12), P(295, 64 + i * 12), stroke: 0.9pt + black)
  }
  // 脊柱曲线（C 形，向后弯曲）
  let spine = (
    P(300, 130), P(310, 190), P(325, 250), P(350, 320), P(370, 400),
    P(375, 480), P(365, 560), P(355, 640), P(350, 720), P(360, 810),
  )
  draw.line(..spine, stroke: 26pt + rgb("#f0e6d2"))
  draw.line(..spine, stroke: 22pt + white)
  // 各段椎骨块（沿曲线排列）
  // 颈段 C1-C8（绿色/紫色交替）
  for i in range(8) {
    let t = i / 8
    let x = 300 + 12 * i
    let y = 140 + i * 21
    vert(x, y, if i < 4 { rgb("#5a8a3a") } else { rgb("#7a4a9a") })
  }
  // 胸段 T1-T12（灰紫色）
  for i in range(12) {
    let x = 315 + i * 5.2
    let y = 315 + i * 22
    vert(x, y, rgb("#8a7a9a"))
  }
  // 腰段 L1-L5（蓝色）
  for i in range(5) {
    let x = 370 - i * 2
    let y = 582 + i * 22
    vert(x, y, rgb("#4a9fd8"), w: 48, h: 22)
  }
  // 骶段 S1-S5（橙色）
  for i in range(5) {
    let x = 358 - i * 1
    let y = 700 + i * 17
    vert(x, y, rgb("#e8a03a"), w: 34, h: 15)
  }

  // 分段括号与标签
  let bracket(x, y1, y2, label, sub) = {
    draw.line(P(x, y1), P(x + 30, y1), stroke: 1.4pt + black)
    draw.line(P(x, y1), P(x, y2), stroke: 1.4pt + black)
    draw.line(P(x, y2), P(x + 30, y2), stroke: 1.4pt + black)
    T(P(x + 55, (y1 + y2) / 2), label, size: 11pt, anchor: "start")
    T(P(x + 55, (y1 + y2) / 2 + 32), sub, size: 11pt, anchor: "start")
  }
  bracket(430, 140, 290, [颈段], [(C1-C8)])
  bracket(440, 315, 565, [胸段], [(T1-T12)])
  bracket(440, 580, 690, [腰段], [(L1-L5)])
  bracket(420, 705, 790, [骶段], [(S1-S5)])

  // ---------- 右侧：四个脊髓横断面 ----------
  section(920, 130, 90, "cervical")
  section(920, 310, 72, "thoracic")
  section(920, 480, 72, "lumbar")
  section(920, 660, 62, "sacral")
})
