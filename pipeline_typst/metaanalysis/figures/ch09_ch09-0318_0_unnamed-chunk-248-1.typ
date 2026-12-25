// ============================================================
// 图 9.8 MCMC 后验密度图（中心 t 与非中心 t 分布对比）
// 原图：ch09_ch09-0318_0_unnamed-chunk-248-1.png（1152×576）
// 灰色中心 t(δ=0) 与浅灰色非中心 t(δ=5) 密度曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1152
#let H = 576
#let k = kit(W, H, wcm: 11.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 坐标映射：x∈[-6,13.5] → [97,1135]；y∈[0,0.35] → [465,15]
#let px(x) = 408 + x * 53.9
#let py(y) = 465 - y * 1290
// t 分布形状（未归一化，按峰值缩放）
#let glow(x) = calc.exp(-((x - 0.0) * (x - 0.0)) / (2 * 1.25 * 1.25)) * (1 + 0.0 * x)
#let gright(x) = calc.exp(-((x - 5.0) * (x - 5.0)) / (2 * 2.35 * 2.35)) * (1 + 0.02 * (x - 5))

#let curve-pts(f, peak-y, xmin, xmax) = range(0, 200).map(i => {
  let x = xmin + i * (xmax - xmin) / 199
  (px(x), 465 - (465 - peak-y) * f(x))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 右侧非中心 t（浅灰） ----
  let cr = curve-pts(gright, 185, -1.0, 13.4)
  let pr = ((px(-1.0), 465),) + cr + ((px(13.4), 465),)
  draw.line(..pr.map(p => P(p.at(0), p.at(1))), fill: rgb("#d8d8d8"), stroke: none, close: true)
  draw.line(..cr.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#a8a8a8"), 1.4pt))

  // ---- 左侧中心 t（深灰） ----
  let cl = curve-pts(glow, 30, -6.0, 4.5)
  let pl = ((px(-6.0), 465),) + cl + ((px(4.5), 465),)
  draw.line(..pl.map(p => P(p.at(0), p.at(1))), fill: rgb("#9e9e9e"), stroke: none, close: true)
  draw.line(..cl.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#222222"), 1.6pt))

  // ---- 坐标轴 ----
  ln((60, 15), (60, 480), stroke: st(ink, 1.4pt))
  ln((60, 480), (1135, 480), stroke: st(ink, 1.4pt))
  ln((px(0), 15), (px(0), 470), stroke: st(ink, 1.6pt, dash: (6pt, 5pt)))
  for (x, lab) in ((-5, "-5"), (0, "0"), (5, "5"), (10, "10")) {
    ln((px(x), 480), (px(x), 490), stroke: st(ink, 1.2pt))
    txt(px(x), 512, lab, size: 12pt)
  }
  for (y, lab) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3")) {
    ln((50, py(y)), (60, py(y)), stroke: st(ink, 1.2pt))
    txt(38, py(y), lab, size: 12pt, anchor: "east")
  }
  txt(26, 240, [$P(t)$], size: 14pt, angle: -90deg)
  txt(600, 548, [$t_("d.f." = 9)$], size: 14pt)

  // ---- 标注与箭头 ----
  txt(520, 42, [Central $t$ distribution ( $delta = 0$ )], size: 14pt, anchor: "west")
  draw.catmull(P(505, 42), P(478, 60), P(464, 78), P(456, 96), stroke: st(ink, 1.4pt))
  ln((462, 82), (455, 100), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(720, 168, [Non-central $t$ distribution ( $delta = 5$ )], size: 14pt, anchor: "west")
  draw.catmull(P(795, 168), P(770, 195), P(758, 225), P(750, 255), stroke: st(ink, 1.4pt))
  ln((753, 240), (749, 260), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))
})
