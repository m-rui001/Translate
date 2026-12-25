// =====================================================================
// 图 11.29 —— 错误概率随阈值 X 与参数 ε 的变化（透视示意）
// 原图：figures/11.29.png（758×515）
// 四条正态型曲线（红/黄/绿/蓝）沿 ε 轴依次偏移；地面网格上的
// 星号为各曲线的极小点，黑线连接这些极小点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 758
#let H = 515
#let wcm = 16.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, rtxt, mark, bg, st) = (K.P, K.L, K.line, K.txt, K.rtxt, K.mark, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let yel = rgb("#e8e800")
  let grn = rgb("#00e000")
  // 透视基底：x 右向 0..7，深度轴 ε 向右上 0..6（原点在左下 (118,425)）
  let ox = 118
  let oy = 428
  let sx = 52.0     // x 方向每单位像素
  let dx = 40.0     // 深度每单位 x 位移
  let dy = 17.5     // 深度每单位 y 位移（向上）
  let pt(xv, ev, zv: 0) = (ox + xv * sx + ev * dx, oy - ev * dy - zv)

  // 地面网格（浅灰）
  for i in range(7) {
    draw.line(P(pt(0, i, zv: 0).at(0), pt(0, i, zv: 0).at(1)), P(pt(6.2, i, zv: 0).at(0), pt(6.2, i, zv: 0).at(1)), stroke: st(c: rgb("#cccccc"), w: 2.2))
  }
  for j in range(7) {
    draw.line(P(pt(j, 0, zv: 0).at(0), pt(j, 0, zv: 0).at(1)), P(pt(j, 6.2, zv: 0).at(0), pt(j, 6.2, zv: 0).at(1)), stroke: st(c: rgb("#cccccc"), w: 2.2))
  }
  // 轴刻度
  for j in range(7) {
    let p = pt(j, 0)
    txt(p.at(0), oy + 22, str(j), px: 20)
  }
  for ii in range(-1, 4) {
    let i = ii * 2
    let p = pt(0, i + 0.5)
    txt(p.at(0) - 26, p.at(1), str(i), px: 20)
  }
  // 轴标签
  txt(ox + 150, oy + 60, [X], px: 26)
  txt(pt(6.3, 4.6).at(0) + 42, pt(6.3, 4.6).at(1) - 8, [ε  >], px: 26)
  rtxt(34, 190, 90deg, [错误概率], px: 26)

  // 四条高斯型曲线：不同深度 ε = 0, 2, 4, 6，峰位沿 x 移动
  let curves = (
    (0.3, 2.25, red, 3.05),
    (1.6, 2.95, yel, 3.55),
    (2.9, 3.45, grn, 4.15),
    (4.2, 3.95, blue, 4.55),
  )
  let mins = ()
  for (ev, mu, col, xmin) in curves {
    let p0 = pt(0.9, ev)
    let pts = ()
    for i in range(81) {
      let xv = 0.9 + i / 80 * 4.3
      let hgt = 300 * calc.exp(-0.5 * calc.pow((xv - mu) / 0.72, 2))
      let p = pt(xv, ev, zv: hgt)
      pts.push((p.at(0), p.at(1)))
    }
    line(pts, c: col, w: 2.4)
    // 竖直黑线：从曲线峰到地面极小点
    let top = pt(mu, ev, zv: 300)
    let bot = pt(xmin, ev, zv: 0)
    draw.line(P(top.at(0), top.at(1)), P(bot.at(0), bot.at(1) - 4), stroke: st(c: black, w: 2.4))
    // 红色星号
    mark(bot.at(0) - 8, bot.at(1) - 14, kind: "x", r: 9, c: red, w: 2.8)
    mark(bot.at(0) + 1, bot.at(1) - 12, kind: "x", r: 9, c: red, w: 2.8)
    mins.push((bot.at(0) - 4, bot.at(1) - 18))
  }
  // 连接极小点的黑色折线
  line(mins, c: black, w: 2.4)
})
