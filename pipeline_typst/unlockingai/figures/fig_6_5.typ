// =====================================================================
// 图 6.5  证据集 2（25000 粒子）上各活动的概率柱状图（ggplot 风格）
// 原图：fig_6_5.png（1032×932? 实测 728×871）四面板 act_0–act_3。
// 柱高：act_0: 位置 1 = 1.00；act_1: 位置 3 = 1.00；
//       act_2: 位置 3 = 0.90, NO = 0.10；
//       act_3: 位置 3 = 0.10, 位置 4 = 0.37, NO = 0.55。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 728
#let H = 871
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let panel-bg = rgb("#ebebeb")
#let head-bg = rgb("#d9d9d9")
#let bar-col = rgb("#595959")

#canvas({
  draw.rect(P(0, 0), P(728, 871), fill: white, stroke: none)
  // 主标题
  draw.content(P(364, 22), text(size: 12pt)[证据集 2 柱状图（25000 个粒子）], anchor: "center")
  // 面板几何：每面板 x 范围宽 290、高 285
  let panels = (
    (x: 88, y: 58, title: [act_0], bars: ((1, 1.0),)),
    (x: 395, y: 58, title: [act_1], bars: ((3, 1.0),)),
    (x: 88, y: 468, title: [act_2], bars: ((3, 0.90), (11, 0.10))),
    (x: 395, y: 468, title: [act_3], bars: ((3, 0.10), (4, 0.37), (11, 0.55))),
  )
  let pw = 290; let ph = 285
  for pn in panels {
    let x0 = pn.x; let y0 = pn.y
    // 面板背景与标题条
    draw.rect(P(x0, y0), P(x0 + pw, y0 + ph), fill: panel-bg, stroke: none)
    draw.rect(P(x0, y0), P(x0 + pw, y0 + 26), fill: head-bg, stroke: none)
    draw.content(P(x0 + pw / 2, y0 + 13), text(size: 8.5pt, pn.title), anchor: "center")
    // 绘图区（y 值 0..1.05 映射到 y0+36 .. y0+ph-25）
    let py(v) = y0 + ph - 25 - v / 1.05 * (ph - 60)
    // 网格线
    for g in (0, 0.25, 0.5, 0.75, 1.0) {
      if g > 0 {
        draw.line(P(x0, py(g)), P(x0 + pw, py(g)), stroke: 0.6pt + white)
      }
    }
    // x 轴类别：1..10, NO
    for k in range(11) {
      let cx = x0 + 20 + k * (pw - 30) / 11
      draw.line(P(cx, py(0)), P(cx, y0 + ph - 18), stroke: 0.5pt + luma(180))
      let lab = if k == 10 { [NO] } else { str(k + 1) }
      draw.content(P(cx, y0 + ph - 8), text(size: 6.5pt)[#lab], anchor: "center")
    }
    // 红色 y=1 参考线
    draw.line(P(x0, py(1)), P(x0 + pw, py(1)), stroke: 0.9pt + rgb("#e41a1c"))
    // 柱
    for (k, v) in pn.bars {
      let cx = x0 + 20 + (k - 1) * (pw - 30) / 11
      let bw = 13
      draw.rect(P(cx - bw / 2, py(v)), P(cx + bw / 2, py(0)), fill: bar-col, stroke: 0.7pt + black)
    }
  }
  // y 轴刻度（左侧两面板外）
  for g in (0, 0.25, 0.5, 0.75, 1.0) {
    for y0 in (58, 468) {
      let yy = y0 + 285 - 25 - g / 1.05 * 225
      draw.content(P(78, yy), text(size: 7.5pt, fill: luma(70))[#if g == 0 { "0.00" } else { str(g) }], anchor: "east")
    }
  }
  // 轴标题
  draw.content(P(24, 400), text(size: 11pt, rotate(-90deg)[概率]), anchor: "center")
  draw.content(P(364, 852), text(size: 11pt)[位置], anchor: "center")
})
