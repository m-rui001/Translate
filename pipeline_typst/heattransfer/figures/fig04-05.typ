// =====================================================================
// 图 4.5 —— 平板两侧对流边界下的无量纲温度解答（两种情形）
// 原图：figures/fig04-05.png（1811×1323 px）
// 左：T1 ≠ T2 但 h̄1 = h̄2（Eqn 4.25）；右：T1 = T2 且 h̄1 = h̄2（Eqn 4.26）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 1323
#let u = W / 1811
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1811, 1323), fill: white, stroke: none)

  // ================= 中上：物理构型 =================
  let bx0 = 770
  let bx1 = 1000
  let by0 = 100
  let by1 = 330
  // 剖面斜线
  for i in range(14) {
    let x = bx0 - 40 + i * 30
    let xc = calc.max(bx0, x)
    let yc = by0 + (xc - x)
    let xd = calc.min(bx1, x + (by1 - by0))
    let yd = by0 + (xd - x)
    if xd > xc {
      draw.line(P(xc, yc), P(xd, yd), stroke: 1.0pt)
    }
  }
  draw.line(P(bx0, by0), P(bx1, by0), stroke: 2pt)
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 2pt)
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 3pt)
  draw.line(P(bx1, by0), P(bx1, by1), stroke: 3pt)
  // 内部 q̇
  draw.line(P(835, 225), P(935, 225), stroke: 2pt)
  draw.line(P(935, 225), P(913, 216), stroke: 2pt)
  draw.line(P(935, 225), P(913, 234), stroke: 2pt)
  draw.content(P(885, 195), text(size: fs(22))[$dot(q)$], anchor: "center")
  // 两侧标注
  draw.content(P(795, 65), text(size: fs(22))[$(T_1)$], anchor: "center")
  draw.content(P(790, 115), text(size: fs(20))[$overline(h)_1$], anchor: "center")
  draw.line(P(800, 90), P(800, 100), stroke: 1.2pt)
  draw.content(P(980, 65), text(size: fs(22))[$(T_2)$], anchor: "center")
  draw.content(P(975, 115), text(size: fs(20))[$overline(h)_2$], anchor: "center")
  draw.line(P(985, 90), P(985, 100), stroke: 1.2pt)
  // x 轴
  draw.line(P(770, 350), P(1010, 350), stroke: 1.6pt)
  draw.line(P(1010, 350), P(990, 342), stroke: 1.6pt)
  draw.line(P(1010, 350), P(990, 358), stroke: 1.6pt)
  draw.content(P(785, 380), text(size: fs(20))[$x = 0$], anchor: "center")
  draw.content(P(990, 380), text(size: fs(20))[$x = L$], anchor: "center")
  draw.content(P(885, 410), text(size: fs(20))[物理构型], anchor: "center")

  // ================= 左图 =================
  let lx0 = 160
  let lx1 = 560
  let ly0 = 570
  let ly1 = 1180
  draw.line(P(lx0, ly1), P(lx0, ly0), stroke: 2pt)
  draw.line(P(lx0, ly1), P(lx1, ly1), stroke: 2pt)
  draw.line(P(lx0, ly0), P(lx0 - 8, ly0 + 18), stroke: 2pt)
  draw.line(P(lx0, ly0), P(lx0 + 8, ly0 + 18), stroke: 2pt)
  draw.line(P(lx1, ly1), P(lx1 - 18, ly1 - 8), stroke: 2pt)
  draw.line(P(lx1, ly1), P(lx1 - 18, ly1 + 8), stroke: 2pt)
  // 顶部标题
  draw.content(P(lx0 - 40, 480), text(size: fs(19))[$T_1 != T_2$ 但], anchor: "west")
  draw.content(P(lx0 - 40, 515), text(size: fs(19))[$overline(h)_1 = overline(h)_2$ 时的解，式 (4.25)], anchor: "west")
  // 轴标签
  draw.content(P(lx0 - 40, 780), text(size: fs(22))[$Theta equiv (T - T_2) / (T_1 - T_2)$], anchor: "center")
  draw.content(P((lx0 + lx1) / 2, ly1 + 40), text(size: fs(21))[$xi equiv x\/L$], anchor: "center")
  // 刻度 0,0.5,1 与 0,1,2
  for v in (0, 0.5, 1) {
    let x = lx0 + v * (lx1 - lx0)
    draw.line(P(x, ly1), P(x, ly1 - 10), stroke: 1.2pt)
    draw.content(P(x, ly1 + 25), text(size: fs(19))[#v], anchor: "center")
  }
  for v in (0, 1, 2) {
    let y = ly1 - v / 2 * (ly1 - ly0)
    draw.line(P(lx0, y), P(lx0 + 10, y), stroke: 1.2pt)
    draw.content(P(lx0 - 15, y), text(size: fs(19))[#v], anchor: "east")
  }
  // 曲线：Γ = 1, Bi = 1 上凸
  draw.line(..(P(lx0, ly1 - (ly1 - ly0) / 2), P(lx0 + 150, ly0 + 60), P(lx0 + 320, ly0 + 70), P(lx1, ly1 - 250)), curve: "catmull-rom", stroke: 2pt)
  draw.content(P(lx0 + 100, ly0 + 55), text(size: fs(18))[Γ = 1], anchor: "center")
  draw.content(P(lx0 + 110, ly0 + 90), text(size: fs(18))[Bi = 1], anchor: "center")
  // Γ = 0, Bi = 0 水平线
  draw.line(P(lx0, ly1 - (ly1 - ly0) / 2), P(lx1, ly1 - (ly1 - ly0) / 2), stroke: 1.8pt)
  // Γ = 0, Bi = 1 斜线
  draw.line(P(lx0, ly1 - (ly1 - ly0) / 2), P(lx1, ly1 - 180), stroke: 1.8pt)
  draw.line(P(lx0, ly1 - 280), P(lx1, ly1 - 60), stroke: 1.8pt)
  draw.content(P(lx1 + 15, ly1 - 220), text(size: fs(18))[Bi = 0], anchor: "west")
  draw.content(P(lx1 + 15, ly1 - 160), text(size: fs(18))[Bi = 1], anchor: "west")
  draw.content(P(lx1 + 15, ly1 - 100), text(size: fs(18))[Bi = $infinity$], anchor: "west")
  // 大括号精 Γ=0
  draw.line(P(lx1 + 5, ly1 - 240), P(lx1 + 5, ly1 - 80), stroke: 1.2pt)
  draw.content(P(lx1 + 30, ly1 - 40), text(size: fs(18))[Γ = 0], anchor: "west")
  // 内部标注 Γ=0, Bi=1/Γ=0.1
  draw.content(P(lx0 + 170, ly1 - 300), text(size: fs(18))[Γ = 0], anchor: "east")
  draw.content(P(lx0 + 170, ly1 - 265), text(size: fs(18))[Bi = 1], anchor: "east")
  draw.content(P(lx0 + 240, ly1 - 265), text(size: fs(18))[Γ = 0.1], anchor: "west")

  // ================= 右图 =================
  let rx0 = 1040
  let rx1 = 1440
  let ry0 = 570
  let ry1 = 1180
  draw.line(P(rx0, ry1), P(rx0, ry0), stroke: 2pt)
  draw.line(P(rx0, ry1), P(rx1, ry1), stroke: 2pt)
  draw.line(P(rx0, ry0), P(rx0 - 8, ry0 + 18), stroke: 2pt)
  draw.line(P(rx0, ry0), P(rx0 + 8, ry0 + 18), stroke: 2pt)
  draw.line(P(rx1, ry1), P(rx1 - 18, ry1 - 8), stroke: 2pt)
  draw.line(P(rx1, ry1), P(rx1 - 18, ry1 + 8), stroke: 2pt)
  draw.content(P(rx0 - 40, 480), text(size: fs(19))[$T_1 = T_2$ 且], anchor: "west")
  draw.content(P(rx0 - 40, 515), text(size: fs(19))[$overline(h)_1 = overline(h)_2$ 时的解，式 (4.26)], anchor: "west")
  draw.content(P(rx0 - 60, 860), text(size: fs(19))[$(T - T_1) overline(h)$], anchor: "center")
  draw.content(P(rx0 - 60, 895), text(size: fs(19))[$dot(q) L$], anchor: "center")
  draw.content(P((rx0 + rx1) / 2, ry1 + 40), text(size: fs(21))[$xi equiv x\/L$], anchor: "center")
  for v in (0, 0.5, 1) {
    let x = rx0 + v * (rx1 - rx0)
    draw.line(P(x, ry1), P(x, ry1 - 10), stroke: 1.2pt)
    draw.content(P(x, ry1 + 25), text(size: fs(19))[#v], anchor: "center")
  }
  for v in (0, 0.5, 1, 1.5, 2) {
    let y = ry1 - v / 2 * (ry1 - ry0)
    draw.line(P(rx0, y), P(rx0 + 10, y), stroke: 1.2pt)
    draw.content(P(rx0 - 15, y), text(size: fs(19))[#v], anchor: "east")
  }
  // Bi = 10 曲线（峰值约 1.85）
  draw.line(..(P(rx0, ry1 - 0.5 / 2 * (ry1 - ry0)), P(rx0 + 100, ry0 + 150), P(rx0 + 200, ry0 + 30), P(rx0 + 300, ry0 + 160), P(rx1, ry1 - 0.5 / 2 * (ry1 - ry0))), curve: "catmull-rom", stroke: 2pt)
  draw.content(P(rx0 + 270, ry0 + 70), text(size: fs(18))[Bi = 10], anchor: "west")
  // Bi = 1 曲线（峰值约 0.68）
  draw.line(..(P(rx0, ry1 - 0.5 / 2 * (ry1 - ry0)), P(rx0 + 100, ry0 + 450), P(rx0 + 200, ry0 + 360), P(rx0 + 300, ry0 + 440), P(rx1, ry1 - 0.5 / 2 * (ry1 - ry0))), curve: "catmull-rom", stroke: 2pt)
  draw.content(P(rx0 + 250, ry0 + 400), text(size: fs(18))[Bi = 1], anchor: "west")
  // Bi = 0 水平线
  draw.line(P(rx0, ry1 - 0.5 / 2 * (ry1 - ry0)), P(rx1, ry1 - 0.5 / 2 * (ry1 - ry0)), stroke: 1.8pt)
  draw.content(P((rx0 + rx1) / 2, ry1 - 0.5 / 2 * (ry1 - ry0) + 35), text(size: fs(18))[Bi = 0], anchor: "center")
})
