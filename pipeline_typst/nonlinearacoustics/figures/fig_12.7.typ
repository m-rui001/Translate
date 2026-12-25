// =====================================================================
// 图 12.7 —— 线性波与有限振幅波的射线速度矢量合成
// 原图：figures/fig_12.7.png（1034×430 px）
//   (a) 线性：cn + w = v_g（Resultant vector）
//   (b) 有限振幅：c₀n₀ + w = v_go（线性，虚线分解）与 c₀n₀ + w + v_w n = v_g
//       右侧大括号标注 Ray velocity（Linear / Finite amplitude）
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1034
#let H = 430
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 带箭头的矢量线段
#let vec(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.9pt)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let hx = b.at(0) - 13 * ux
  let hy = b.at(1) - 13 * uy
  let nx = -uy * 5
  let ny = ux * 5
  draw.line(P(hx + nx, hy + ny), P(b.at(0), b.at(1)), P(hx - nx, hy - ny), stroke: 1.9pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  draw.content(P(22, 355), text(size: 12pt)[(a)], anchor: "west")
  // 三角形：A(28,22) → M(148,252) → R(320,252) → A
  vec((28, 22), (148, 252))
  vec((148, 252), (320, 252))
  vec((28, 22), (320, 252))
  draw.content(P(45, 148), text(size: 12pt)[c n], anchor: "center")
  draw.content(P(225, 292), text(size: 12pt, weight: "bold")[w], anchor: "center")
  draw.content(P(185, 148), text(size: 12pt, weight: "bold")[v#sub[g]], anchor: "center")
  draw.content(P(205, 140), text(size: 12pt)[合成矢量], anchor: "center")

  // ================= (b) =================
  draw.content(P(505, 355), text(size: 12pt)[(b)], anchor: "west")
  // 主三角形：起点 A2(500,22) → M2(640,252) → R2(825,252) → A2
  vec((500, 22), (640, 252))
  vec((640, 252), (825, 252))
  vec((500, 22), (825, 252))
  draw.content(P(524, 168), text(size: 12pt)[c#sub[0] n#sub[0]], anchor: "center")
  draw.content(P(735, 292), text(size: 12pt, weight: "bold")[w], anchor: "center")
  draw.content(P(672, 142), text(size: 12pt, weight: "bold")[v#sub[go]], anchor: "center")

  // 虚线分解：w' 从 M2 向下到 (712,305)；v_w n 从 A2 到 (712,305)；w' 底边到 (890,305)
  draw.line(P(500, 22), P(712, 305), stroke: (paint: black, thickness: 1.8pt, dash: (8pt, 5pt)))
  draw.line(P(640, 252), P(712, 305), stroke: (paint: black, thickness: 1.8pt, dash: (8pt, 5pt)))
  draw.line(P(712, 305), P(890, 305), stroke: (paint: black, thickness: 1.8pt, dash: (8pt, 5pt)))
  // v_g 矢量：从 A2 到 (890,305)
  vec((500, 22), (890, 305))
  draw.content(P(618, 235), text(size: 11.5pt, weight: "bold")[v#sub[w] n], anchor: "center")
  draw.content(P(790, 340), text(size: 12pt, weight: "bold")[w], anchor: "center")
  draw.content(P(760, 260), text(size: 12pt, weight: "bold")[v#sub[g]], anchor: "center")

  // 右侧说明：Ray velocity 大括号 + Linear / Finite amplitude
  draw.content(P(830, 40), text(size: 12.5pt)[射线速度], anchor: "center")
  // 大括号（用折线近似）
  draw.line(P(720, 62), P(728, 70), P(728, 90), P(736, 96), P(728, 102), P(728, 122), P(720, 130), stroke: 1.3pt)
  draw.content(P(790, 100), text(size: 12pt)[线性], anchor: "center")
  draw.content(P(930, 100), text(size: 12pt)[有限], anchor: "center")
  draw.content(P(930, 128), text(size: 12pt)[振幅], anchor: "center")
  // 指示折线
  draw.line(P(790, 115), P(790, 175), P(805, 245), stroke: 1.6pt)
  draw.line(P(930, 145), P(930, 270), P(890, 305), stroke: 1.6pt)
})
