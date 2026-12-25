// =====================================================================
// 图 6.5 —— 观测到的上升音调哨声模波包在不同初始能量下引起的能量增益
// 原图：pipeline_typst/radiationbelts/figures/fig6_5.png（1161×951 px）
// (a) E_⊥ 回旋共振能量增益（0–230 keV）；(b) E_∥ Landau 共振增益（0–70 keV）。
// 横轴为初始电子能量（60–10^4 keV 对数）。黑：所有波包求和；红：单个
// 子波包最大增益；蓝：投掷角 >87°（v_r ≈ 0）粒子的增益（峰值 1480 keV）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 951
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let cred = rgb("#e03535")
#let cblu = rgb("#2f5fb5")

// 绘制带空心圆标记的曲线
#let marked-curve(ps, u, color, every: 3, r: 2.3) = {
  curve(ps, u, color: color, w: lw(1.4, u), seg: 6)
  for (i, p) in ps.enumerate() {
    if calc.rem(i, every) == 0 {
      draw.circle(P(p.at(0), p.at(1), u), radius: r * u, fill: white, stroke: (paint: color, thickness: lw(1.0, u)))
    }
  }
}

#canvas({
  bg(W, H, u)

  // 面板坐标函数：x 为 log10(E/keV)
  let panel(y0, y1, ymax, letter, title, ylabel) = {
    draw.content(P(40, y0 - 18, u), anchor: "center", text(font: pfont, size: 11pt)[#letter])
    draw.content(P(560, y0 - 24, u), anchor: "center", text(font: pfont, size: 14pt)[#title])
    let x0 = 105
    let x1 = 1110
    draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink, thickness: lw(1.2, u)))
    // 对数横轴：10^2, 10^3, 10^4 刻度（x 范围 60 … 10000）
    let lx(e) = x0 + (calc.log(e) - calc.log(60)) / (calc.log(10000) - calc.log(60)) * (x1 - x0)
    let Y(v) = y1 - v / ymax * (y1 - y0)
    for e in (100, 1000, 10000) {
      let xx = lx(e)
      draw.line(P(xx, y1, u), P(xx, y1 - 10 * u, u), stroke: (paint: ink, thickness: lw(1.0, u)))
      draw.line(P(xx, y0, u), P(xx, y0 + 10 * u, u), stroke: (paint: ink, thickness: lw(1.0, u)))
      let lab = if e == 100 { "10" } else if e == 1000 { "10" } else { "10" }
      draw.content(P(xx, y1 + 26, u), anchor: "center", text(font: pfont, size: 10pt)[$#lab^#(if e == 100 { 2 } else if e == 1000 { 3 } else { 4 })$])
    }
    draw.content(P((x0 + x1) / 2, y1 + 50, u), anchor: "center", text(font: pfont, size: 11pt)[初始电子能量（keV）])
    draw.content(P(42, (y0 + y1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
      text(font: pfont, size: 11pt)[#ylabel]))
    return (lx: lx, Y: Y)
  }

  // ================= (a) 回旋共振 =================
  let p1 = panel(45, 330, 230, "(a)", "E#sub[⊥] Cyclotron Energy Gain", "$Δ E_(\"cyclotron\")$ (keV)")
  for v in (0, 50, 100, 150, 200) {
    let yy = (p1.Y)(v)
    draw.line(P(105, yy, u), P(115, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(95, yy, u), anchor: "east", text(font: pfont, size: 10pt)[#v])
  }
  draw.content(P(250, 78, u), anchor: "center", text(font: pfont, size: 10pt)[RBSPA 2013-03-17 16:56:29.93 UTC])

  // 黑色：所有波包求和
  let black1 = ((60, 42), (100, 78), (150, 100), (220, 130), (330, 152), (500, 172), (720, 190), (980, 200), (1300, 203), (1800, 200), (2500, 195), (3500, 180), (5000, 175), (6500, 180), (8000, 176), (9000, 178))
  marked-curve(black1.map(p => ((p1.lx)(p.at(0)), (p1.Y)(p.at(1)))), u, ink, every: 2)
  // 红色：单个子波包
  let red1 = ((60, 12), (100, 24), (150, 35), (220, 48), (330, 60), (500, 72), (720, 84), (980, 90), (1400, 92), (2000, 86), (2800, 76), (3500, 68), (5000, 60), (6500, 55), (8000, 62), (9000, 70))
  marked-curve(red1.map(p => ((p1.lx)(p.at(0)), (p1.Y)(p.at(1)))), u, cred, every: 2)
  // 蓝色：>87°
  let blue1 = ((60, 0), (100, 0), (150, 0), (220, 0), (330, 0), (500, 2), (720, 25), (980, 90), (1300, 180), (1480, 202), (1800, 185), (2200, 120), (2800, 60), (3500, 20), (4300, 4), (5200, 0), (8000, 0), (9000, 0))
  marked-curve(blue1.map(p => ((p1.lx)(p.at(0)), (p1.Y)(p.at(1)))), u, cblu, every: 2)
  // 标注
  draw.content(P(420, 158, u), anchor: "center", text(font: pfont, size: 10pt, fill: cred)[红：单个子包最大 $Δ E_("Cyclotron")$])
  draw.content(P(400, 205, u), anchor: "center", text(font: pfont, size: 10pt, fill: cblu)[蓝：|PA| > 87（$v_r ~ 0$）])
  draw.content(P(820, 150, u), anchor: "center", text(font: pfont, size: 10pt, fill: cblu)[1480 keV])
  // 小箭头指向黑色曲线峰
  arrow((650, 82), (690, 112), u, color: ink, w: lw(1.1, u), scale: 0.7)

  // ================= (b) Landau 共振 =================
  let p2 = panel(500, 820, 70, "(b)", "E#sub[∥] Landau Energy Gain", "$Δ E_(\"Landau\")$ (keV)")
  for v in (0, 10, 20, 30, 40, 50, 60, 70) {
    let yy = (p2.Y)(v)
    draw.line(P(105, yy, u), P(115, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(95, yy, u), anchor: "east", text(font: pfont, size: 10pt)[#v])
  }
  let black2 = ((60, 64), (100, 56), (150, 48), (220, 39), (330, 32), (500, 26), (720, 20), (980, 13), (1300, 7), (1800, 3.5), (2500, 1.5), (3500, 0.6), (5000, 0.2), (8000, 0.1))
  marked-curve(black2.map(p => ((p2.lx)(p.at(0)), (p2.Y)(p.at(1)))), u, ink, every: 2)
  let red2 = ((60, 8.2), (100, 7.0), (150, 5.8), (220, 4.6), (330, 4.0), (500, 3.6), (720, 3.2), (980, 2.8), (1300, 2.2), (1800, 1.8), (2500, 1.2), (3500, 0.6), (5000, 0.2), (8000, 0.1))
  marked-curve(red2.map(p => ((p2.lx)(p.at(0)), (p2.Y)(p.at(1)))), u, cred, every: 2)
  draw.content(P(400, 690, u), anchor: "center", text(font: pfont, size: 10pt, fill: cred)[红：单个子包最大 $Δ E_("Landau")$])
})
