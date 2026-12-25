// =====================================================================
//  图 ch16_fig03 —— 多稳态/混沌动力学系统的状态空间与时间序列
//  (a) 三维状态空间中的吸引子轨迹（蓝色曲线，ξ1/ξ2/ξ3 轴）；
//  (b) 5 组变量（ξ1–ξ5 或类似）的时间序列；
//  (c) 二维投影（ξ2–ξ1）上的蓝色/红色轨迹
//  原图：figures/ch16_fig03.png（685×246）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 246, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 246 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let redc = rgb("#c04040")

#context canvas({
  draw.rect(P(0, 0), P(685, 246), fill: white, stroke: none)

  // ================= (a) 三维相空间 =================
  txt(4, 14, [(a)], size: 9pt)
  let ox = 130
  let oy = 190
  // 三个坐标轴
  draw.line(P(ox, oy), P(ox - 58, oy + 34), stroke: st(rgb("#888888"), 0.7pt), mark: (end: "stealth", scale: 0.3, fill: rgb("#888888")))
  draw.line(P(ox, oy), P(ox + 100, oy + 44), stroke: st(rgb("#888888"), 0.7pt), mark: (end: "stealth", scale: 0.3, fill: rgb("#888888")))
  draw.line(P(ox, oy), P(ox + 12, oy - 150), stroke: st(rgb("#888888"), 0.7pt), mark: (end: "stealth", scale: 0.3, fill: rgb("#888888")))
  txt(ox - 58, oy + 48, [ξ₁], size: 8pt)
  txt(ox + 104, oy + 52, [ξ₂], size: 8pt)
  txt(ox + 14, oy - 162, [ξ₃], size: 8pt)
  // 吸引子：多圈蝴蝶状轨迹
  let pts = ()
  for i in range(180) {
    let a = i * 0.19
    let r = 0.55 + 0.25 * calc.sin(3.1 * a)
    let x = ox + 30 + r * 80 * calc.sin(a) + 15 * calc.sin(2.3 * a)
    let y = oy - 80 + r * 46 * calc.cos(1.7 * a) - 28 * calc.cos(2.9 * a)
    pts.push((x, y))
  }
  pl(pts, stroke: st(bluec, 0.9pt))

  // ================= (b) 5 个时间序列小图 =================
  txt(250, 14, [(b)], size: 9pt)
  let names = ([ξ₁], [ξ₂], [ξ₃], [ξ₄], [ξ₅])
  for i in range(5) {
    let y0 = 16 + i * 30
    let x0 = 280
    let x1 = 468
    let h = 24
    draw.line(P(x0, y0), P(x0, y0 + h), stroke: st(ink, 0.6pt))
    draw.line(P(x0, y0 + h), P(x1, y0 + h), stroke: st(ink, 0.6pt))
    txt(x0 - 18, y0 + h / 2, names.at(i), size: 7pt)
    for t in range(5) {
      let x = x0 + t / 4 * (x1 - x0)
      draw.line(P(x, y0 + h), P(x, y0 + h + 2), stroke: st(ink, 0.4pt))
      txt(x, y0 + h + 7, [#(calc.round(t, digits: 0))], size: 5pt)
    }
    txt(x1 + 8, y0 + h / 2, [t], size: 6pt, style: "italic")
    let cpts = ()
    for j in range(80) {
      let t = j / 79 * 4
      let v = 0.5 + 0.35 * calc.sin(t * 2.2 + i) * calc.exp(-((t - 2) * (t - 2)) * 0.08)
      cpts.push((x0 + t / 4 * (x1 - x0), y0 + h - v * h))
    }
    pl(cpts, stroke: st(if i < 3 { bluec } else { redc }, 0.8pt))
  }

  // ================= (c) 二维投影 =================
  txt(500, 14, [(c)], size: 9pt)
  let cx0 = 530
  let cy0 = 170
  draw.line(P(cx0, cy0), P(cx0, 30), stroke: st(ink, 0.7pt))
  draw.line(P(cx0, cy0), P(cx0 + 130, cy0), stroke: st(ink, 0.7pt))
  txt(cx0 - 10, 24, [ξ₂], size: 8pt)
  txt(cx0 + 138, cy0 + 6, [ξ₁], size: 8pt)
  // 蓝色轨迹
  let c1 = ()
  for i in range(120) {
    let a = i * 0.16
    let x = cx0 + 40 + 55 * calc.cos(a) + 20 * calc.cos(2.1 * a)
    let y = cy0 - 62 + 38 * calc.sin(a) + 16 * calc.sin(2.5 * a)
    c1.push((x, y))
  }
  pl(c1, stroke: st(bluec, 0.9pt))
  // 红色轨迹（后半段）
  let c2 = ()
  for i in range(80) {
    let a = i * 0.17 + 2
    let x = cx0 + 42 + 48 * calc.cos(a + 0.6) + 14 * calc.cos(2.4 * a)
    let y = cy0 - 60 + 34 * calc.sin(a + 0.4) + 12 * calc.sin(2.8 * a)
    c2.push((x, y))
  }
  pl(c2, stroke: st(redc, 0.9pt))
  // 初始点小圆
  circle(cx0 + 30, cy0 - 30, 3, fill: ink, stroke: none)
})