// =====================================================================
// 图 6.3 —— 电子与 m=2 环向（左）和极向（右）模波电场的漂移共振示意
// 原图：pipeline_typst/radiationbelts/figures/fig6_3.png（1161×435 px）
// 左：Toroidal-mode electric field (m = 2)；右：Poloidal-mode electric field (m = 2)。
// 每个面板：中央地球（半黑，左白右黑），dusk 上、dawn 下；三个虚线圆；
// 蓝色 m=2 扰动椭圆；红色 δE 箭头；蓝色 v 箭头；e^- 沿椭圆漂移。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 435
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let cblu = rgb("#3050c0")
#let cred = rgb("#d02020")

// 绘制单个 m=2 模面板
#let modepanel(cx, cy, title, toroidal: true) = {
  // 标题
  draw.content(P(cx, 30, u), anchor: "center", text(font: pfont, size: 13pt)[#title])
  // 三个虚线同心圆
  for r in (62, 104, 148) {
    oval(cx, cy, r, r, u, fill: none, color: ink, w: lw(1.3, u), dash: (5pt, 3pt))
  }
  // 蓝色 m=2 扰动椭圆（左右略鼓、上下略扁）
  oval(cx, cy, 118, 108, u, fill: none, color: cblu, w: lw(2.2, u))
  // 地球（半黑：右半黑）
  circ(cx, cy, 20, u, fill: white, color: ink, w: lw(1.2, u))
  let half = ()
  for k in range(0, 19) {
    let a = -90deg + k * 10deg
    half.push((cx + 20 * calc.cos(a), cy + 20 * calc.sin(a)))
  }
  poly(half, u, fill: ink, color: ink, w: 0.1pt)
  // dusk / dawn 标签
  draw.content(P(cx, cy - 62, u), anchor: "center", text(font: pfont, size: 10pt)[黄昏])
  draw.content(P(cx, cy + 68, u), anchor: "center", text(font: pfont, size: 10pt)[黎明])

  if toroidal {
    // 上下对称的径向扰动 δE_r（红）与径向速度 v_r（蓝）
    arrow((cx, cy - 110), (cx, cy - 150), u, color: cred, w: lw(1.8, u), scale: 0.75)
    draw.content(P(cx + 38, cy - 138, u), anchor: "center", text(font: pfont, size: 11pt, fill: cred)[$δ E_r$])
    arrow((cx, cy - 130), (cx, cy - 88), u, color: cblu, w: lw(1.8, u), scale: 0.75)
    draw.content(P(cx + 32, cy - 112, u), anchor: "center", text(font: pfont, size: 11pt, fill: cblu)[$v_r$])
    arrow((cx, cy + 110), (cx, cy + 150), u, color: cred, w: lw(1.8, u), scale: 0.75)
    draw.content(P(cx + 38, cy + 138, u), anchor: "center", text(font: pfont, size: 11pt, fill: cred)[$δ E_r$])
    arrow((cx, cy + 130), (cx, cy + 88), u, color: cblu, w: lw(1.8, u), scale: 0.75)
    draw.content(P(cx + 32, cy + 112, u), anchor: "center", text(font: pfont, size: 11pt, fill: cblu)[$v_r$])
  } else {
    // 左右两侧的方位角扰动 δE_φ（红）与速度 v_φ（蓝）
    arrow((cx - 100, cy + 20), (cx - 112, cy - 28), u, color: cred, w: lw(1.8, u), scale: 0.75)
    draw.content(P(cx - 128, cy - 40, u), anchor: "center", text(font: pfont, size: 11pt, fill: cred)[$δ E_φ$])
    arrow((cx - 108, cy - 16), (cx - 92, cy + 35), u, color: cblu, w: lw(1.8, u), scale: 0.75)
    draw.content(P(cx - 126, cy + 58, u), anchor: "center", text(font: pfont, size: 11pt, fill: cblu)[$v_φ$])
    arrow((cx + 105, cy - 30), (cx + 112, cy + 20), u, color: cred, w: lw(1.8, u), scale: 0.75)
    draw.content(P(cx + 136, cy - 48, u), anchor: "center", text(font: pfont, size: 11pt, fill: cred)[$δ E_φ$])
    arrow((cx + 110, cy + 12), (cx + 95, cy + 55), u, color: cblu, w: lw(1.8, u), scale: 0.75)
    draw.content(P(cx + 128, cy + 76, u), anchor: "center", text(font: pfont, size: 11pt, fill: cblu)[$v_φ$])
  }
  // 电子（e^-）沿蓝色椭圆漂移的箭头（右下方）
  arrow((cx + 88, cy + 92), (cx + 58, cy + 108), u, color: cblu, w: lw(1.8, u), scale: 0.75)
  draw.content(P(cx + 110, cy + 110, u), anchor: "center", text(font: pfont, size: 11pt, fill: cblu)[$e^-$])
}

#canvas({
  bg(W, H, u)
  modepanel(285, 225, "环向模电场（m = 2）")
  modepanel(850, 225, "极向模电场（m = 2）")
})
