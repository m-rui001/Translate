// =====================================================================
// 图 9.2 —— 四个不同振幅/宽度的脉冲（随传播衰减与展宽）
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_2.png（889×301 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 889
#let Hp = 301
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)
#let base = 276

// 高斯脉冲
#let pulse(cx, amp, w) = {
  let M = 140
  for i in range(0, M) {
    let xa = cx - 3.2 * w + 6.4 * w * i / M
    let xb = cx - 3.2 * w + 6.4 * w * (i + 1) / M
    let ya = amp * calc.exp(-calc.pow((xa - cx) / w, 2))
    let yb = amp * calc.exp(-calc.pow((xb - cx) / w, 2))
    draw.line(P(xa, base - ya), P(xb, base - yb), stroke: 1.6pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)
  // 基线
  draw.line(P(10, base), P(880, base), stroke: 0.8pt + ink)
  // 四个脉冲
  pulse(132, 178, 20)
  pulse(340, 112, 33)
  pulse(555, 74, 52)
  pulse(748, 50, 74)
})
