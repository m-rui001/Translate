// =====================================================================
// p148_0 —— 干物质消化率（DM digestibility）与粗蛋白（Crude protein）关系散点图
// 原图：p148_0.jpg（978×643）
// 内容：横轴 DM digestibility (%) 30–80，纵轴 Crude protein (%) 0–30；
//       红色实心点（高蛋白组）与红实线；蓝色实心点与蓝实线；黑色空心圆点与黑虚线。
// 说明：坐标按原图像素量取（x 轴 30 → 216，每 1% 为 13px；y 轴 0 → 555，每 1% 为 17px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 978
#let H = 643
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let c-red = rgb("#b01020")
#let c-blue = rgb("#1f6fb0")
#let c-black = rgb("#222222")

// 像素换算：x 轴 30 → 216，每 1% 13px；y 轴 0 → 555，每 1% 17px
#let X(v) = 216 + (v - 30) * 13
#let Y(v) = 555 - v * 17

// 红色点、蓝色点、空心圆点（由原图逐点量取）
#let red-dots = ((504, 293), (532, 304), (616, 272), (658, 204), (664, 170), (714, 186), (810, 130))
#let blue-dots = ((270, 455), (306, 454), (358, 434), (430, 418), (481, 405), (528, 392), (569, 382), (621, 365), (680, 348))
#let open-dots = ((230, 508), (320, 475), (400, 470), (440, 440), (530, 420), (635, 355), (645, 285))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(90, 555), P(880, 555), stroke: st(rgb("#999999"), 0.8pt))
  draw.line(P(90, 555), P(90, 25), stroke: st(rgb("#999999"), 0.8pt))
  // x 刻度 30–80 每 10
  for i in range(0, 6) {
    let v = 30 + i * 10
    let x = 216 + i * 130
    draw.line(P(x, 555), P(x, 562), stroke: st(rgb("#999999"), 0.8pt))
    txt(x, 578, str(v), size: 7.4pt)
  }
  // y 刻度 0–30 每 5
  for i in range(0, 7) {
    let v = i * 5
    let y = 555 - v * 85
    draw.line(P(83, y), P(90, y), stroke: st(rgb("#999999"), 0.8pt))
    txt(77, y, if v == 0 {[0]} else {str(v)}, size: 7.4pt, anchor: "east")
  }
  // 轴标题
  txt(490, 618, [干物质消化率（%）], size: 8.2pt, weight: "bold")
  txt(32, 300, [粗蛋白（%）], size: 8.2pt, weight: "bold", angle: -90deg)

  // ---------------- 三条回归线 ----------------
  draw.line(P(504, 295), P(800, 120), stroke: st(c-red, 1.6pt))
  draw.line(P(290, 458), P(720, 325), stroke: st(c-blue, 1.6pt))
  draw.line(P(240, 535), P(760, 310), stroke: st(c-black, 1.6pt, dash: (array: (2.5pt, 2pt))))

  // ---------------- 散点 ----------------
  for p in open-dots {
    circle(p.at(0), p.at(1), 4.2, fill: white, stroke: st(c-black, 1pt))
  }
  for p in blue-dots {
    circle(p.at(0), p.at(1), 4.4, fill: c-blue, stroke: st(c-blue, 0.6pt))
  }
  for p in red-dots {
    circle(p.at(0), p.at(1), 4.4, fill: c-red, stroke: st(c-red, 0.6pt))
  }
})
