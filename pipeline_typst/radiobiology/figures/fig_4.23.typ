// =====================================================================
// 图 4.23 —— 克隆 A（亲本系）单次与分次照射后的存活及亚致死损伤修复
// 原图：pipeline_typst/radiobiology/figures/fig_4.23.png（617×563 px）
// 下轴：单次剂量 0–1.4 krad；上轴：分次照射剂量 0–8 krad；
// 两条曲线的对比显示 37 °C 孵育 18.1 h 后存活增加（修复亚致死损伤）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 617
#set page(width: W * 1cm, height: 563 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 坐标：x 0..1.4 → 90..560；y log 2..0.002 → 60..500
#let gx(v) = 90 + v / 1.4 * 470
#let gy(s) = 60 - 440 * calc.log(s, base: 10) / calc.log(2 / 0.002, base: 10)

#context canvas({
  draw.rect(P(0, 0), P(617, 563), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(90, 515), P(90, 30), P(560, 30), stroke: 1.6pt + black)
  // y 轴对数刻度
  for (t, s) in (("2", 2.0), ("1.0", 1.0), (".5", 0.5), (".1", 0.1), (".05", 0.05), (".01", 0.01), (".005", 0.005), (".001", 0.001), (".002", 0.002)) {
    let y = gy(s)
    draw.line(P(83, y), P(90, y), stroke: 0.8pt + black)
    draw.line(P(90, y), P(560, y), stroke: 0.4pt + rgb(210, 210, 210))
    draw.content(P(78, y), text(size: 8.5pt)[#t], anchor: "mid-east")
  }
  // 下轴刻度 0..1.4
  let xticks = ("0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2", "1.4")
  for k in range(8) {
    let d = k * 0.2
    let x = gx(d)
    draw.line(P(x, 515), P(x, 508), stroke: 0.8pt + black)
    draw.content(P(x, 530), text(size: 8pt)[#xticks.at(k)], anchor: "center")
  }
  draw.content(P(325, 555), text(size: 10pt)[剂量（krad）], anchor: "center")
  // 上轴刻度 0..8
  draw.line(P(90, 30), P(560, 30), stroke: 1.2pt + black)
  for k in range(5) {
    let d = k * 2
    let x = 90 + d / 8 * 470
    draw.line(P(x, 30), P(x, 38), stroke: 0.8pt + black)
    draw.content(P(x, 18), text(size: 8pt)[#d], anchor: "center")
  }
  draw.content(P(325, 14), text(size: 10pt)[剂量（krad）], anchor: "center")
  draw.content(P(32, 270), rotate(-90deg, reflow: true, text(size: 10pt)[存活分数]), anchor: "center")

  // 顶部克隆信息
  draw.content(P(400, 58), text(size: 10pt)[克隆 A（亲本）], anchor: "center")
  draw.content(P(400, 78), text(size: 10pt)[P.E. = 56.3%], anchor: "center")

  // ---------- 单次照射曲线（下轴，0–1.4 krad） ----------
  let single = ((0, 1.0), (0.05, 0.82), (0.1, 0.72), (0.2, 0.55), (0.3, 0.40), (0.4, 0.30),
    (0.5, 0.22), (0.6, 0.16), (0.7, 0.11), (0.8, 0.075), (0.9, 0.052), (1.0, 0.034), (1.1, 0.022),
    (1.2, 0.014), (1.3, 0.008), (1.4, 0.004))
  let sp = ()
  for (d, s) in single { sp.push(P(gx(d), gy(s))) }
  draw.line(..sp, stroke: 2pt + black)
  for (d, s) in ((0.05, 0.82), (0.1, 0.72), (0.2, 0.55), (0.3, 0.40), (0.4, 0.30), (0.6, 0.16),
    (0.8, 0.075), (1.0, 0.034), (1.2, 0.014), (1.4, 0.004)) {
    draw.circle(P(gx(d), gy(s)), radius: 3.2 * u, fill: black, stroke: none)
  }

  // ---------- 分次照射曲线（上轴，0–8 krad，映射到同一绘图区） ----------
  let split = ((0, 1.05), (1, 1.0), (2, 0.98), (2.5, 0.70), (3, 0.48), (3.5, 0.28), (4, 0.16),
    (4.5, 0.07), (5, 0.03), (5.5, 0.012), (6, 0.004), (6.5, 0.0018))
  let pp = ()
  for (d, s) in split { pp.push(P(90 + d / 8 * 470, gy(s))) }
  draw.line(..pp, stroke: 2pt + black)
  for (d, s) in ((1, 1.0), (2, 0.98), (2.5, 0.70), (3, 0.48), (3.5, 0.28), (4, 0.16), (4.5, 0.07),
    (5, 0.03), (5.5, 0.012), (6, 0.004)) {
    draw.circle(P(90 + d / 8 * 470, gy(s)), radius: 3.2 * u, fill: white, stroke: black + 1pt)
  }
  // 虚线参考：505 rad 处与 0.0051 / 0.001
  draw.line(P(90 + 4.04 / 8 * 470, 30), P(90 + 4.04 / 8 * 470, gy(0.0051)), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(90, gy(0.0051)), P(90 + 4.04 / 8 * 470, gy(0.0051)), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(90, gy(0.001)), P(490, gy(0.001)), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(490, gy(0.001)), P(490, 30), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.content(P(440, 130), text(size: 8.5pt)[505 rad，加], anchor: "mid-west")
  draw.content(P(440, 150), text(size: 8.5pt)[37°C 孵育 18.1 h], anchor: "mid-west")
})
