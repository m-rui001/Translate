// =====================================================================
// 图 5.3 —— 哨声模波的共振椭圆和单波特征线（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig5_3.png（1161×753 px）
// 坐标：横轴 v_∥/c（-1…1），纵轴 v_⊥/c（0…1）。
//   * 紫色阴影 = 热/超热电子的薄饼分布函数 f；
//   * 蓝色虚线 = 等能面（10 keV–3 MeV），自内向外能量升高；
//   * 红色椭圆 = 0.1 f_ce（较窄）与 0.5 f_ce（较宽）的共振椭圆；
//   * 黑色斜线 = 单波特征线；另有 v_ph1/v_ph2 及 v_∥^res 等标注；
//   * 右侧色条 log10(f)：0 … -3。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 753
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let cpur = rgb("#4a3f9a")
#let cblue = rgb("#2f5fb5")
#let cred = rgb("#d62728")

#canvas({
  bg(W, H, u)

  // 绘图区：x 145..1040 对应 v_∥/c = -1..1；y 660..70 对应 v_⊥/c = 0..1
  let x0 = 145
  let x1 = 1040
  let y0 = 660
  let y1 = 70
  let X(v) = x0 + (v + 1) / 2 * (x1 - x0)
  let Y(v) = y0 - v * (y0 - y1)

  // 坐标框与刻度
  draw.rect(P(x0, y1, u), P(x1, y0, u), fill: none, stroke: (paint: ink, thickness: lw(1.0, u)))
  for v in (-1.0, -0.5, 0.0, 0.5, 1.0) {
    let xx = X(v)
    draw.line(P(xx, y0, u), P(xx, y0 - 8 * u, u), stroke: (paint: ink, thickness: lw(0.9, u)))
    draw.line(P(xx, y1, u), P(xx, y1 + 8 * u, u), stroke: (paint: ink, thickness: lw(0.9, u)))
    let lab = if v == 0.0 { "0" } else if calc.abs(v) == 1.0 { if v < 0 { "-1" } else { "1" } } else if v < 0 { "-0.5" } else { "0.5" }
    draw.content(P(xx, y0 + 24, u), anchor: "center", text(font: pfont, size: 9pt)[#lab])
  }
  for v in (0.0, 0.5, 1.0) {
    let yy = Y(v)
    draw.line(P(x0, yy, u), P(x0 + 8 * u, yy, u), stroke: (paint: ink, thickness: lw(0.9, u)))
    draw.line(P(x1, yy, u), P(x1 - 8 * u, yy, u), stroke: (paint: ink, thickness: lw(0.9, u)))
    draw.content(P(x0 - 12, yy, u), anchor: "east", text(font: pfont, size: 9pt)[#v])
  }
  draw.content(P((x0 + x1) / 2, y0 + 62, u), anchor: "center", text(font: pfont, size: 11pt)[$v_∥ \/ c$])
  draw.content(P(x0 - 70, (y0 + y1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 11pt)[$v_⊥ \/ c$]))

  // ---------- 薄饼分布（紫色同心椭圆，中心在原点、沿 v_∥ 拉长） ----------
  for (k, col) in ((1.0, rgb("#e7e3f3")), (0.82, rgb("#cfc8e8")), (0.64, rgb("#b3a9db")), (0.46, rgb("#9488cc"))) {
    oval(X(0), Y(0), 0.82 * k * (x1 - x0) / 2, 0.55 * k * (y0 - y1), u, fill: col, color: none, w: 0pt)
  }
  // 注：椭圆以 (v_∥, v_⊥) 像素中心绘制，v_⊥ 方向压扁体现薄饼各向异性
  // 等能面（蓝色虚线弧：以原点为中心的半椭圆，从内到外标注 10 keV–3 MeV）
  let energies = ("10 keV", "30 keV", "100 keV", "300 keV", "1 MeV", "3 MeV")
  for (i, lab) in energies.enumerate() {
    let rx = 0.34 + i * 0.115
    let ps = ()
    for k in range(0, 61) {
      let t = k / 60 * calc.pi
      // 能量等值线：略向右平移的椭圆（高能端向右下延伸）
      let vx = rx * calc.cos(t) - 0.10 * rx * calc.sin(t) * calc.sin(t)
      let vy = 0.92 * rx * calc.sin(t) * (0.88 + 0.02 * i)
      ps.push((X(vx), Y(vy)))
    }
    draw.line(..tr(ps, u), stroke: (paint: cblue, thickness: lw(1.1, u), dash: (4pt, 2.5pt)))
    // 标签沿对角线放在椭圆外侧
    let lx = X(0.30 + i * 0.17)
    draw.content(P(lx, Y(0.10 + i * 0.025), u), anchor: "west", text(font: pfont, size: 8pt, fill: cblue)[#lab])
  }

  // ---------- 红色共振椭圆（0.1 f_ce 窄、0.5 f_ce 宽，向右偏移） ----------
  let res-ell(cx, cy, rx, ry, w) = {
    oval(X(cx), Y(cy), rx * (x1 - x0) / 2, ry * (y0 - y1), u, fill: none, color: cred, w: lw(w, u))
  }
  res-ell(0.26, 0.34, 0.30, 0.44, 1.4)
  res-ell(0.42, 0.44, 0.40, 0.58, 1.4)
  draw.content(P(X(0.74), Y(0.87), u), anchor: "center", text(font: pfont, size: 9pt, fill: cred)[R1])
  draw.content(P(X(0.87), Y(0.55), u), anchor: "center", text(font: pfont, size: 9pt, fill: cred)[R2])

  // ---------- 单波特征线（黑色斜线，从原点向右上） ----------
  draw.line(P(X(0.0), Y(0.0), u), P(X(0.72), Y(0.82), u), stroke: (paint: ink, thickness: lw(1.4, u)))
  // 两个共振点/相速标注
  arrow((X(0.16), Y(0.06)), (X(0.76), Y(0.20)), u, color: ink, w: lw(1.2, u), scale: 0.7)
  draw.content(P(X(0.68), Y(0.02), u), anchor: "center", text(font: pfont, size: 9pt)[$v_("ph1")$])
  draw.content(P(X(0.90), Y(0.08), u), anchor: "center", text(font: pfont, size: 9pt)[$v_("ph2")$])
  draw.content(P(X(-0.32), Y(0.08), u), anchor: "center", text(font: pfont, size: 9pt)[$v_∥^"res"$])
  // 损失锥虚线
  curve(((X(0), Y(0)), (X(0.28), Y(0.55)), (X(0.38), Y(0.92))), u, color: ink, w: lw(1.0, u), dash: (4pt, 3pt))

  // ---------- 右侧色条 log10(f)：0 … -3 ----------
  let cbx = 1090
  let cby = 70
  let cbh = 560
  for k in range(0, 30) {
    let t = k / 30
    let r = int(255 * (1 - t) + 74 * t)
    let g = int(255 * (1 - t) + 63 * t)
    let bl = int(255 * (1 - t) + 154 * t)
    draw.rect(P(cbx, cby + k * cbh / 30, u), P(cbx + 26, cby + (k + 1) * cbh / 30, u),
      fill: rgb(r, g, bl), stroke: none)
  }
  draw.content(P(cbx + 13, cby - 18, u), anchor: "center", text(font: pfont, size: 8pt)[$log_10(f)$])
  for (v, lab) in ((0, "0"), (1, "-1"), (2, "-2"), (3, "-3")) {
    let yy = cby + v / 3 * cbh
    draw.content(P(cbx + 34, yy, u), anchor: "west", text(font: pfont, size: 8pt)[#lab])
    draw.line(P(cbx + 26, yy, u), P(cbx + 31, yy, u), stroke: (paint: ink, thickness: lw(0.8, u)))
  }
})
