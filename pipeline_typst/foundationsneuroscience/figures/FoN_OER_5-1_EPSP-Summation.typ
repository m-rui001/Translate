// ============================================================
//  图：EPSP 的总和（FoN_OER_5-1_EPSP-Summation，1281x~560）
//  左：神经元与 4 个兴奋性输入；右：单 EPSP、时间总和（同输入
//  高频连续刺激）与空间总和（多个输入同时刺激）的膜电位曲线。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 560 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 简单神经元：cx,cy 胞体中心
#let neuron(cx, cy) = {
  draw.circle(P(cx, cy), radius: 0.14, fill: white, stroke: 2pt + black)
  draw.circle(P(cx, cy), radius: 0.055, fill: white, stroke: 1.6pt + black)
  for k in range(9) {
    let a = k * 40deg
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    draw.bezier(P(cx + dx * 35, cy + dy * 35), P(cx + dx * 90 + dy * 20, cy + dy * 90 - dx * 20), P(cx + dx * 60, cy + dy * 60), P(cx + dx * 80 + dy * 10, cy + dy * 80 - dx * 10), stroke: 1.8pt + black)
    // 分支
    draw.line(P(cx + dx * 70 + dy * 10, cy + dy * 70 - dx * 10), P(cx + dx * 95 + dy * 30, cy + dy * 95 - dx * 30), stroke: 1.6pt + black)
    draw.line(P(cx + dx * 70 + dy * 10, cy + dy * 70 - dx * 10), P(cx + dx * 85 - dy * 25, cy + dy * 85 + dx * 25), stroke: 1.6pt + black)
  }
}
// 刺激线：y0 基线，ticks 为 (x比例, 颜色)
#let stimline(x0, y, ticks) = {
  draw.line(P(x0, y), P(x0 + 240, y), stroke: 1.4pt + black)
  for (t, col) in ticks {
    let x = x0 + t * 240
    draw.line(P(x, y - 14), P(x, y + 14), stroke: 3pt + col)
  }
}
// 膜电位图：x0,y0 左上，w,h；pts 为 (t, mv)（-65 → 底，-50 → 顶）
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

  // ---------- 左：神经元 ----------
  neuron(230, 330)
  T(P(60, 160), [输入 1], size: 13pt)
  T(P(60, 275), [输入 2], size: 13pt)
  T(P(60, 400), [输入 3], size: 13pt)
  T(P(60, 505), [输入 4], size: 13pt)

  let blu = rgb("#2a7ad0")
  // 三列标题
  let cols = ((470, [单独 EPSP]), (750, [时间总和]), (1040, [空间总和]))
  for (cx, name) in cols {
    draw.line(P(cx - 30, 70), P(cx + 230, 70), stroke: 2pt + black)
    T(P(cx + 100, 50), name, size: 14pt)
    T(P(cx + 100, 100), [兴奋性刺激], size: 13pt)
    // 四行输入
    for r in range(4) {
      T(P(cx - 20, 140 + r * 42), [输入], size: 11pt, anchor: "end")
      T(P(cx + 10, 140 + r * 42), str(r + 1), size: 11pt, anchor: "start")
      if r == 0 { T(P(cx - 20, 140 + r * 42), [输入 1], size: 11pt, anchor: "end") }
    }
    T(P(cx + 90, 320), [突触后神经元], size: 12pt)
  }
  // 列 1：单 EPSP
  stimline(540, 140, ((0.5, blu),))
  for r in range(1, 4) { draw.line(P(540, 140 + r * 42), P(780, 140 + r * 42), stroke: 1.4pt + black) }
  vplot(520, 370, 200, 120, ((0.2, -65), (0.35, -60), (0.5, -58), (0.65, -60), (0.8, -65)))
  // 列 2：时间总和
  stimline(820, 140, ((0.3, blu), (0.36, blu), (0.42, blu), (0.48, blu)))
  for r in range(1, 4) { draw.line(P(820, 140 + r * 42), P(1060, 140 + r * 42), stroke: 1.4pt + black) }
  vplot(800, 370, 200, 120, ((0.15, -65), (0.25, -61), (0.3, -65), (0.34, -60), (0.38, -65), (0.42, -59), (0.46, -65), (0.52, -57), (0.58, -65), (0.7, -65)))
  // 列 3：空间总和
  stimline(1110, 140, ((0.4, blu),))
  for r in range(1, 4) {
    draw.line(P(1110, 140 + r * 42), P(1350, 140 + r * 42), stroke: 1.4pt + black)
    draw.line(P(1110 + 0.4 * 240, 140 + r * 42 - 14), P(1110 + 0.4 * 240, 140 + r * 42 + 14), stroke: 3pt + blu)
  }
  // 修正第四行位置：原图左侧 4 输入
  vplot(1090, 370, 200, 120, ((0.15, -65), (0.25, -62), (0.3, -64), (0.36, -59), (0.42, -64), (0.48, -57), (0.55, -65), (0.7, -65)))
})
