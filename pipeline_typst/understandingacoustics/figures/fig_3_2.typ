// =====================================================================
// 图 3.2 —— 行波脉冲在两个不同时刻的位置（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_2.png（717×596 px）
//
// 上：t1 时刻，脉冲中心位于 x1，箭头表示向右传播；
// 下：t2 时刻，脉冲中心位于 x2，向右传播同样距离。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 596
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 高斯脉冲：中心 cx、基线 ybase、幅值 amp（正值向上）、宽度 sig
#let pulse(cx, ybase, amp, sig) = {
  let pts = ()
  for i in range(0, 281) {
    let x = i * 2.5
    let y = ybase - amp * calc.exp(-calc.pow((x - cx) / sig, 2))
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: st)
}

// 带刻度的基线
#let baseline(y) = {
  draw.line(P(10, y), P(710, y), stroke: st)
  for x in (10, 183, 343, 503, 663) {
    draw.line(P(x, y - 8), P(x, y + 8), stroke: st)
  }
}

// 上方传播方向箭头
#let arrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: st, mark: (end: "stealth", scale: 0.9))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上：t1 ----------
  baseline(235)
  pulse(255, 235, 215, 58)
  arrow(270, 360, 16)
  draw.content(P(270, 265), text(size: 10pt, fill: ink, $x_1$), anchor: "center")

  // ---------- 下：t2 ----------
  baseline(540)
  pulse(440, 540, 215, 58)
  arrow(455, 545, 322)
  draw.content(P(450, 572), text(size: 10pt, fill: ink, $x_2$), anchor: "center")
})
