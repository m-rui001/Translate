// ============================================================
//  图：EPSP 与 IPSP 的总和（FoN_OER_5-2_EPSP-IPSP-Summation，1281x~560）
//  兴奋性与抑制性输入同时激活时，EPSP 与 IPSP 相互抵消，
//  膜电位净变化减小。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 560 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let neuron(cx, cy) = {
  draw.circle(P(cx, cy), radius: 0.14, fill: white, stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: 0.055, fill: white, stroke: 1.6pt + black)
  for k in range(9) {
    let a = k * 40deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    draw.bezier(P(cx + dx * 35, cy + dy * 35), P(cx + dx * 90 + dy * 20, cy + dy * 90 - dx * 20), P(cx + dx * 60, cy + dy * 60), P(cx + dx * 80 + dy * 10, cy + dy * 80 - dx * 10), stroke: 1.8pt + black)
  }
  // 轴突（向右下）
  draw.bezier(P(cx + 90, cy + 20), P(cx + 180, cy + 100), P(cx + 130, cy + 60), P(cx + 160, cy + 85), stroke: 2pt + black)
  for i in range(5) {
    draw.circle(P(cx + 105 + i * 18, cy + 35 + i * 12), radius: (9 * u, 5 * u), fill: rgb("#9a9a9a"), stroke: 1.2pt + black)
  }
}
#let stimline(x0, y, ticks) = {
  draw.line(P(x0, y), P(x0 + 240, y), stroke: 1.4pt + black)
  for (t, col) in ticks {
    let x = x0 + t * 240
    draw.line(P(x, y - 14), P(x, y + 14), stroke: 3pt + col)
  }
}
#let vplot(x0, y0, w, h, pts, col: rgb("#2a7ad0")) = {
  draw.line(P(x0, y0), P(x0, y0 + h), P(x0 + w, y0 + h), stroke: 1.4pt + black)
  T(P(x0 + 8, y0 + 36), [-50], size: 11pt, anchor: "start")
  T(P(x0 + 8, y0 + h - 18), [-65], size: 11pt, anchor: "start")
  draw.content(P(x0 - 30, y0 + h / 2), stack(dir: ttb, .."Membrane Potential (mV)".clusters().map(c => text(size: 10pt, c))))
  T(P(x0 + w / 2, y0 + h + 26), [时间（msec）], size: 11pt)
  let py(mv) = y0 + h - (mv + 65) / 15 * (h - 20) - 10
  let ppx(t) = x0 + 15 + t * (w - 30)
  let poly = (P(ppx(0), py(-65)),)
  for (t, mv) in pts { poly.push(P(ppx(t), py(mv))) }
  poly.push(P(ppx(1), py(-65)))
  draw.line(..poly, stroke: 2.4pt + col)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 560), fill: white, stroke: none)

  // 左神经元
  neuron(280, 300)
  T(P(60, 130), [输入 1], size: 14pt)
  T(P(60, 220), [输入 2], size: 14pt)
  T(P(60, 400), [输入 3], size: 14pt)
  let blu = rgb("#2a7ad0")
  let red = rgb("#c0302a")
  // 两列
  T(P(560, 50), [单独 EPSP], size: 15pt)
  draw.line(P(470, 70), P(750, 70), stroke: 2pt + black)
  T(P(560, 110), [兴奋性刺激], size: 13pt)
  for r in range(3) {
    T(P(450, 150 + r * 42), [输入 ], size: 11pt, anchor: "end")
    if r == 0 { T(P(450, 150), [输入 1], size: 12pt, anchor: "end") }
    if r == 1 { T(P(450, 192), [输入 2], size: 12pt, anchor: "end") }
    if r == 2 { T(P(450, 234), [输入 3], size: 12pt, anchor: "end") }
    draw.line(P(460, 150 + r * 42), P(720, 150 + r * 42), stroke: 1.4pt + black)
  }
  draw.line(P(460 + 0.4 * 260, 136), P(460 + 0.4 * 260, 164), stroke: 3pt + blu)
  T(P(570, 330), [突触后神经元], size: 12pt)
  vplot(470, 370, 230, 120, ((0.15, -65), (0.3, -60), (0.45, -58), (0.6, -60), (0.75, -65)))

  // 第二列：EPSP & IPSP
  T(P(900, 50), [EPSP 与 IPSP 总和], size: 15pt)
  draw.line(P(790, 70), P(1110, 70), stroke: 2pt + black)
  T(P(900, 110), [兴奋性刺激], size: 13pt)
  T(P(900, 140), [抑制性刺激], size: 13pt)
  for (r, lab) in ((0, "Input 1"), (1, "Input 2"), (2, "Input 3")) {
    T(P(770, 168 + r * 42), lab, size: 12pt, anchor: "end")
    draw.line(P(790, 168 + r * 42), P(1050, 168 + r * 42), stroke: 1.4pt + black)
  }
  draw.line(P(790 + 0.3 * 260, 154), P(790 + 0.3 * 260, 182), stroke: 3pt + blu)
  draw.line(P(790 + 0.5 * 260, 238), P(790 + 0.5 * 260, 266), stroke: 3pt + red)
  T(P(920, 360), [突触后神经元], size: 12pt)
  vplot(800, 390, 230, 120, ((0.15, -65), (0.28, -61), (0.4, -63), (0.5, -64), (0.65, -65)), col: red)
})
