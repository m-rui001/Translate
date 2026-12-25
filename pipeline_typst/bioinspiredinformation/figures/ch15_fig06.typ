// =====================================================================
//  图 ch15_fig06 —— 神经形态振荡器的膜电位波形与三维相空间轨迹
//  (a) 膜电位在约 −1.3 V 与 −0.4 V 之间快速振荡；
//  (b) 相空间三维投影：膜电位 V_mem、慢变量和回收电流构成的闭合极限环
//  原图：figures/ch15_fig06.png（685×849）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 849, wcm: 12.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 12.0cm, height: 849 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 849), fill: white, stroke: none)

  // ================= (a) 时间波形 =================
  txt(4, 18, [(a)], size: 11pt)
  let x0 = 100
  let x1 = 664
  let y0 = 30
  let y1 = 240
  let X(t) = x0 + t * (x1 - x0) // t 0..1 (×10^-4)
  let Y(v) = y1 - (v + 1.5) / 1.25 * (y1 - y0) // approximately -1.5..0
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.8pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.8pt))
  for v in (-1.5, -1.0, -0.5, 0) {
    let y = Y(v)
    draw.line(P(x0, y), P(x0 - 4, y), stroke: st(ink, 0.6pt))
    txt(x0 - 6, y, [#(calc.round(v, digits: 1))], size: 7pt, anchor: "east")
  }
  for t in (0, 0.2, 0.4, 0.6, 0.8) {
    let x = X(t)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: st(ink, 0.6pt))
    txt(x, y1 + 12, [#(calc.round(t, digits: 1))], size: 7pt)
  }
  txt((x0 + x1) / 2, y1 + 30, [时间 [s]], size: 8pt)
  txt(x1 + 14, y1 + 8, [×10⁻⁴], size: 7.5pt)
  txt(x0 - 30, 130, [膜电压 [V]], size: 8pt, angle: 90deg)

  // 振荡：0–0.19 静息，之后密集脉冲
  let bluec = rgb("#4a90c8")
  let pts = ((0, -1.5), (0.05, -1.42), (0.1, -1.36), (0.15, -1.32), (0.19, -1.25))
  for i in range(1, 420) {
    let t = 0.19 + i / 420 * 0.81
    let ph = calc.rem(i, 8)
    let v = if ph == 0 { -0.35 } else if ph == 1 { -1.0 } else { -1.25 + 0.06 * calc.sin(i * 0.9) }
    pts.push((t, v))
  }
  pl(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(bluec, 0.45pt))

  // ================= (b) 三维相空间 =================
  txt(4, 320, [(b)], size: 11pt)
  // 三维坐标轴投影：原点 O，V 轴向右，慢变量轴向左下，回收电流轴向上
  let ox = 420
  let oy = 700
  // 底面斜坐标
  let ax = (ox - 150, oy + 100) // 慢变量 S 方向
  let ay = (ox + 170, oy + 40) // 膜电位 V 方向（近水平）
  let az = (ox - 10, oy - 210) // 回收电流 I 方向
  draw.line(P(ox, oy), P(ox - 170, oy + 112), stroke: st(rgb("#888888"), 0.7pt), mark: (end: "stealth", scale: 0.35, fill: rgb("#888888")))
  draw.line(P(ox, oy), P(ox + 180, oy + 42), stroke: st(rgb("#888888"), 0.7pt), mark: (end: "stealth", scale: 0.35, fill: rgb("#888888")))
  draw.line(P(ox, oy), P(ox - 10, oy - 230), stroke: st(rgb("#888888"), 0.7pt), mark: (end: "stealth", scale: 0.35, fill: rgb("#888888")))
  txt(ox - 130, oy + 132, [慢变量 [V]], size: 8pt, angle: -33deg)
  txt(ox + 150, oy + 62, [膜电压 [V]], size: 8pt, angle: 13deg)
  txt(ox - 44, oy - 180, [循环电流 [mA]], size: 8pt, angle: 90deg)
  // 网格与刻度
  for t in (-1.5, -1.2, -0.9, -0.6, -0.3, 0) {
    let f = (t + 1.5) / 1.5
    draw.line(P(ox + f * 170, oy + f * 40), P(ox + f * 170 - 8, oy + f * 40), stroke: st(rgb("#aaaaaa"), 0.5pt))
    txt(ox + f * 170 + 6, oy + f * 40 + 8, [#(calc.round(t, digits: 1))], size: 6.5pt)
  }
  for t in (-0.8, -1.0, -1.2) {
    let f = (t + 0.8) / -0.6
    draw.line(P(ox + f * -150, oy + f * 100), P(ox + f * -150 + 14, oy + f * 100), stroke: st(rgb("#aaaaaa"), 0.5pt))
  }

  // 极限环（椭圆状三维闭合曲线）
  let ring = ()
  for i in range(61) {
    let a = i * 6deg
    // 慢变量 s = -1.1 + 0.3 cos a；膜电位 v = -0.9 + 0.45 sin a；电流 I = 0.2 + 0.12 sin(2a)
    let s = -1.1 + 0.32 * calc.cos(a)
    let v = -0.9 + 0.45 * calc.sin(a)
    let ii = 0.20 + 0.12 * calc.sin(2 * a)
    let px = ox + (s + 1.1) / 0.6 * -130 + (v + 1.5) / 1.5 * 160
    let py = oy + (s + 1.1) / 0.6 * 86 + (v + 1.5) / 1.5 * 38 - ii / 0.35 * 190
    ring.push((px, py))
  }
  pl(ring, stroke: st(bluec, 1.0pt), close: false)
})