// =====================================================================
//  图 ch16_fig06 —— 耦合时空系统的同步误差与耦合事件
//  (a) 同步误差 ε_i(t) 的时空热图（t 0–5000，i 0–3000），红竖线标出耦合时刻；
//  (b) 同步误差 L² 范数随时间衰减（在耦合时刻出现尖峰后快速回落）
//  原图：figures/ch16_fig06.png（685×239）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 239, wcm: 14.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 14.0cm, height: 239 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let colmap(v) = {
  let vv = calc.min(1, calc.max(0, v))
  // 深蓝 -> 绿 -> 黄
  let r = calc.round(20 + 220 * vv * vv)
  let g = calc.round(70 + 170 * vv * (2 - vv))
  let b = calc.round(120 - 100 * vv * vv)
  rgb(int(r), int(g), int(b))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 239), fill: white, stroke: none)

  // ================= (a) 误差热图 =================
  let x0 = 66
  let y0 = 28
  let w = 190
  let h = 150
  let nx = 70
  let ny = 46
  for i in range(nx) {
    for j in range(ny) {
      let tt = (i + 0.5) / nx * 5000
      let ii = (j + 0.5) / ny * 3000
      // 误差在低 i 区较大，且随时间缓慢衰减
      let e = 0.14 + 0.55 * calc.exp(-tt / 1800) * (0.45 + 0.55 * calc.cos(ii / 3000 * 3.14159)) + 0.05 * calc.sin(tt * 0.01 + ii * 0.02)
      let xa = x0 + i * w / nx
      let ya = y0 + (ny - 1 - j) * h / ny
      draw.rect(P(xa, ya), P(xa + w / nx + 0.3, ya + h / ny + 0.3), fill: colmap(e), stroke: none)
    }
  }
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: none, stroke: st(rgb("#333333"), 0.7pt))
  // 红竖线标出耦合时刻
  for tt in (1050, 3150, 4050) {
    let x = x0 + tt / 5000 * w
    draw.line(P(x, y0), P(x, y0 + h), stroke: st(rgb("#d02020"), 1.2pt))
  }
  for tt in (0, 1000, 2000, 3000, 4000, 5000) {
    let x = x0 + tt / 5000 * w
    txt(x, y0 + h + 12, [#tt], size: 6pt)
  }
  for ii in (0, 1000, 2000, 3000) {
    let y = y0 + h - ii / 3000 * h
    txt(x0 - 4, y, [#ii], size: 6pt, anchor: "east")
  }
  txt(x0 + w / 2, y0 - 10, [t], size: 7pt)
  txt(x0 - 24, y0 + h / 2, [i], size: 7pt, angle: 90deg)
  // 色标 0..1
  let cx = x0 + w + 12
  for i in range(30) {
    draw.rect(P(cx, y0 + h - (i + 1) * h / 30), P(cx + 9, y0 + h - i * h / 30), fill: colmap(i / 29), stroke: none)
  }
  draw.rect(P(cx, y0), P(cx + 9, y0 + h), fill: none, stroke: st(ink, 0.6pt))
  for v in (0, 0.5, 1) {
    txt(cx + 12, y0 + h - v * h, [#(calc.round(v, digits: 1))], size: 6pt, anchor: "west")
  }
  txt(cx - 2, y0 - 12, [ε], size: 7pt)
  // 图注
  txt(x0 + w / 2, 210, [(a) 同步误差 ε。耦合位置], size: 6.5pt)
  txt(x0 + w / 2, 222, [用红线标出。], size: 6.5pt)

  // ================= (b) 误差范数随时间 =================
  let bx0 = 350
  let by0 = 34
  let bw = 250
  let bh = 140
  draw.line(P(bx0, by0), P(bx0, by0 + bh), stroke: st(ink, 0.8pt))
  draw.line(P(bx0, by0 + bh), P(bx0 + bw, by0 + bh), stroke: st(ink, 0.8pt))
  for tt in (0, 1000, 2000, 3000, 4000, 5000) {
    let x = bx0 + tt / 5000 * bw
    draw.line(P(x, by0 + bh), P(x, by0 + bh + 4), stroke: st(ink, 0.6pt))
    txt(x, by0 + bh + 12, [#tt], size: 6pt)
  }
  txt(bx0 + bw / 2, by0 + bh + 26, [t], size: 7pt)
  txt(bx0 - 34, by0 + bh / 2, [||ε(t,·)|| + ||ε̃(t,·)||], size: 6.5pt, angle: 90deg)
  // 曲线：多频振荡衰减 + 耦合时刻尖峰
  let pts = ()
  for i in range(300) {
    let tt = i / 299 * 5000
    let base = 1.15 * calc.exp(-tt / 700) * (0.55 + 0.45 * calc.cos(tt * 0.06)) + 0.14
    for tine in (1050, 3150, 4050) {
      if tt >= tine {
        base += 0.42 * calc.exp(-(tt - tine) / 130)
      }
    }
    pts.push((bx0 + tt / 5000 * bw, by0 + bh - base * 105))
  }
  pl(pts, stroke: st(rgb("#c04040"), 0.8pt))
  // 图注
  txt(bx0 + bw / 2, 210, [(b) 同步误差之和的 L² 范数时间序列], size: 6.5pt)
  txt(bx0 + bw / 2, 222, [同步误差 ||ε(t,·)|| + ||ε̃(t,·)||。], size: 6.5pt)
})