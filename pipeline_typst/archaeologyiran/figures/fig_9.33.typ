// =====================================================================
// 图 9.33 —— 青铜鹿首/兽首权杖头（Staff Head）
// 原图：figures/fig_9.33.jpg（291×743）
// 竖直权杖头：顶端圆帽与花卉纹，肩部双兽（鹿/羊）夹一跪姿人物，
// 三角形杖身布满鳞纹/连珠纹，下接长柄；右下为 0–10 METRIC 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 291
#let H = 743
#let u = 9.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#d4d4d4")
#let thin = (paint: ink, thickness: 0.6pt)
#let lw = (paint: ink, thickness: 1.2pt)

// 卷草/花卉纹
#let rosette(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, stroke: thin)
  for i in range(6) { let a = i * 60deg; draw.circle(P(x + r * 0.62 * calc.cos(a), y + r * 0.62 * calc.sin(a)), radius: r * 0.36 * u, stroke: thin) }
  draw.circle(P(x, y), radius: r * 0.3 * u, fill: ink, stroke: none)
}
// 兽形（有角四足，侧视）
#let ibex(x, y, s: 1, flip: false) = {
  let X(dx) = x + dx * s * (if flip { -1 } else { 1 })
  let Y(dy) = y + dy * s
  draw.line(P(X(-28), Y(4)), P(X(-14), Y(-12)), P(X(10), Y(-14)), P(X(24), Y(-4)), P(X(22), Y(8)), P(X(6), Y(14)), P(X(-10), Y(12)), P(X(-20), Y(18)), close: true, stroke: lw, fill: white)
  draw.line(P(X(-16), Y(14)), P(X(-20), Y(34)), stroke: lw)
  draw.line(P(X(8), Y(14)), P(X(14), Y(36)), stroke: lw)
  // 角（后弯）
  draw.line(P(X(18), Y(-10)), P(X(12), Y(-36)), P(X(0), Y(-44)), P(X(-6), Y(-34)), stroke: lw)
  draw.line(P(X(20), Y(-12)), P(X(30), Y(-32)), P(X(22), Y(-42)), stroke: lw)
  draw.circle(P(X(18), Y(-2)), radius: 2.2 * u, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶端圆帽 =================
  draw.line(P(122, 24), P(110, 30), P(104, 50), P(108, 76), P(120, 86), P(150, 86), P(162, 76), P(166, 50), P(160, 30), P(148, 24), close: true, fill: gray, stroke: lw)
  draw.line(P(116, 58), P(128, 50), P(142, 54), P(154, 48), P(162, 60), stroke: thin)

  // ================= 肩部花卉纹带 =================
  draw.line(P(44, 108), P(64, 96), P(120, 90), P(170, 94), P(210, 108), P(246, 122), stroke: lw)
  rosette(80, 112, 15); rosette(114, 104, 12); rosette(146, 102, 12); rosette(180, 106, 13); rosette(212, 116, 14)

  // ================= 三角杖身 =================
  // 外轮廓：上宽下尖
  draw.line(P(42, 112), P(28, 132), P(34, 152), P(112, 320), P(134, 340), P(158, 320), P(236, 152), P(242, 132), P(228, 112), close: true, fill: rgb("#f8f8f8"), stroke: lw)
  // 上缘连珠
  for i in range(16) { draw.circle(P(40 + i * 12.6, 128 + calc.sin(i * 1.0) * 3), radius: 3.2 * u, stroke: thin) }
  // 内部边框线
  draw.line(P(42, 140), P(228, 140), stroke: thin)
  draw.line(P(48, 160), P(222, 160), stroke: thin)

  // 中央跪姿人物（带角/发）
  draw.circle(P(134, 184), radius: 18 * u, fill: gray, stroke: lw)
  draw.line(P(118, 170), P(110, 150), P(118, 140), P(128, 154), stroke: lw)
  draw.line(P(148, 170), P(158, 150), P(150, 138), P(140, 154), stroke: lw)
  // 眼睛/鼻/嘴
  draw.line(P(126, 182), P(134, 182), stroke: thin); draw.line(P(140, 182), P(150, 180), stroke: thin)
  draw.line(P(134, 182), P(138, 192), P(144, 188), stroke: thin)
  draw.line(P(128, 200), P(142, 202), stroke: lw)
  // 身体/手臂/腿（跪姿）
  draw.line(P(130, 204), P(112, 230), P(96, 248), P(108, 262), P(132, 250), P(150, 262), P(172, 250), P(160, 228), P(140, 206), stroke: lw)
  // 项圈
  draw.line(P(122, 208), P(134, 218), P(150, 208), stroke: thin)
  draw.circle(P(132, 224), radius: 3 * u, stroke: thin)

  // 左右双兽（鹿/羊）
  ibex(78, 184, s: 0.95, flip: false)
  ibex(196, 184, s: 0.95, flip: true)
  // 兽身点纹
  for i in range(6) { draw.circle(P(62 + i * 6, 178 + i * 1), radius: 1.6 * u, stroke: thin); draw.circle(P(210 - i * 6, 178 + i * 1), radius: 1.6 * u, stroke: thin) }
  // 周围小花草
  for (x, y) in ((52, 210), (90, 220), (180, 220), (220, 208), (64, 240), (206, 242)) {
    draw.line(P(x, y + 10), P(x, y - 6), stroke: thin)
    draw.circle(P(x, y - 8), radius: 3 * u, stroke: thin)
    draw.line(P(x, y + 2), P(x - 6, y - 2), stroke: thin); draw.line(P(x, y + 4), P(x + 6, y), stroke: thin)
  }
  // 下方三角框（人物坐下）
  draw.line(P(108, 264), P(160, 264), P(134, 246), close: true, fill: ink, stroke: none)
  draw.line(P(120, 258), P(148, 258), stroke: (paint: white, thickness: 1.0pt))

  // 杖身下半鳞纹/连珠纹
  for j in range(4) {
    let y = 280 + j * 10
    let w = 48 - j * 8
    for i in range(6 - j) { draw.circle(P(134 - w + i * (2 * w / (5 - j)), y), radius: 3.6 * u, stroke: thin) }
  }
  // 斜向叶脉纹
  for i in range(5) { draw.line(P(112, 262 + i * 8), P(134, 274 + i * 8), P(156, 262 + i * 8), stroke: thin) }

  // ================= 长柄 =================
  draw.line(P(128, 330), P(120, 420), P(116, 560), P(120, 680), P(128, 706), P(140, 710), P(150, 702), P(154, 560), P(150, 420), P(142, 330), close: true, fill: gray, stroke: lw)
  draw.line(P(132, 346), P(130, 520), P(132, 690), stroke: thin)
  // 柄上端装饰环
  draw.line(P(118, 356), P(136, 350), P(154, 356), stroke: lw)
  draw.line(P(116, 366), P(136, 360), P(154, 366), stroke: thin)

  // ================= 比例尺 =================
  draw.line(P(210, 700), P(270, 700), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(210, 690), P(210, 710), stroke: thin); draw.line(P(270, 690), P(270, 710), stroke: thin)
  draw.content(P(240, 720), text(size: 5.6pt)[10 METRIC], anchor: "center")
  for i in range(6) { draw.line(P(210 + i * 12, 700), P(210 + i * 12, 706), stroke: thin) }
})