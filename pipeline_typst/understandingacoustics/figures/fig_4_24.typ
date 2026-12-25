// =====================================================================
// 图 4.24 —— 弹簧与弹簧-阻尼器并联的集总参数模型（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_24.png（717×427 px）
//
// 左端质点分叉为上下两条支路：上支路为弹簧 K0，下支路为弹簧 K1 与
// 粘性阻尼器 Rm 串联，两支路右端汇合固定于刚性墙；虚线为系统边界。
// 标出位移变量 X1、X2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 427
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.8pt)
#let thin = stroke(paint: ink, thickness: 1.2pt)
#let dash = (paint: ink, thickness: 1.6pt, dash: (8pt, 7pt))

// 画一组竖直椭圆线圈（螺旋弹簧）
#let spring-h(x0, x1, cy, amp, n) = {
  let seg = (x1 - x0) / n
  draw.line(P(x0 - 24, cy), P(x0, cy), stroke: st)
  for i in range(0, n) {
    let xc = x0 + (i + 0.5) * seg
    let arc = ()
    for k in range(0, 25) {
      let a = (calc.pi - 2 * calc.pi * k / 24) * 1deg
      arc.push(P(xc + (seg * 0.5 - 2) * calc.cos(a), cy + amp * calc.sin(a)))
    }
    draw.line(..arc, stroke: st)
    if i < n - 1 {
      draw.line(P(xc + seg * 0.25, cy + amp - 2), P(xc + seg * 0.75, cy + amp - 2), stroke: st)
    }
  }
  draw.line(P(x1, cy), P(x1 + 24, cy), stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 虚线系统边界 ----------
  draw.line(P(120, 6), P(645, 6), stroke: dash)
  draw.line(P(120, 6), P(120, 412), stroke: dash)
  draw.line(P(120, 412), P(645, 412), stroke: dash)

  // ---------- 左侧质点与分叉竖杆 ----------
  draw.circle(P(18, 190), radius: 6 * u, fill: ink, stroke: none)
  draw.line(P(18, 190), P(165, 190), stroke: st)
  draw.line(P(165, 75), P(165, 272), stroke: st)
  // 上支路引出线
  draw.line(P(165, 75), P(272, 75), stroke: st)
  // 下支路引出线
  draw.line(P(165, 272), P(232, 300), stroke: st)
  draw.line(P(165, 272), P(165, 272), stroke: st)

  // ---------- 上支路：弹簧 K0 ----------
  spring-h(275, 520, 75, 35, 5)
  draw.line(P(544, 75), P(672, 75), stroke: st)
  draw.content(P(415, 138), text(size: 13pt, fill: ink, $K_0$), anchor: "center")

  // ---------- 下支路：弹簧 K1 + 阻尼器 Rm ----------
  spring-h(236, 438, 300, 31, 5)
  draw.line(P(462, 300), P(505, 300), stroke: st)
  // 阻尼器
  draw.line(P(505, 300), P(558, 300), stroke: st)
  draw.line(P(558, 262), P(558, 338), stroke: st)
  draw.line(P(530, 250), P(620, 250), stroke: st)
  draw.line(P(620, 250), P(620, 340), stroke: st)
  draw.line(P(530, 340), P(620, 340), stroke: st)
  draw.line(P(530, 250), P(530, 278), stroke: st)
  draw.line(P(530, 322), P(530, 340), stroke: st)
  draw.line(P(620, 300), P(672, 300), stroke: st)
  draw.content(P(348, 200), text(size: 13pt, fill: ink, $K_1$), anchor: "center")
  draw.content(P(528, 212), text(size: 13pt, fill: ink, $R_m$), anchor: "center")

  // ---------- 固定墙 ----------
  draw.line(P(672, 14), P(672, 398), stroke: st)
  for i in range(0, 12) {
    let y = 28 + i * 32
    draw.line(P(672, y), P(710, y - 20), stroke: st)
  }

  // ---------- 位移 X1 ----------
  draw.line(P(18, 225), P(18, 310), stroke: thin)
  draw.line(P(18, 310), P(70, 310), stroke: thin, mark: (end: "stealth", scale: 0.85))
  draw.content(P(92, 316), text(size: 14pt, fill: ink, $X_1$), anchor: "center")

  // ---------- 位移 X2 ----------
  draw.line(P(475, 300), P(475, 360), stroke: thin)
  draw.line(P(475, 360), P(540, 360), stroke: thin, mark: (end: "stealth", scale: 0.85))
  draw.content(P(565, 366), text(size: 14pt, fill: ink, $X_2$), anchor: "center")
})
