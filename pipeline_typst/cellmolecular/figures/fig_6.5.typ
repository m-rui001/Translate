// =====================================================================
// 图 6.5 —— 丙酮酸的另两条去路（Alternate Fates of Pyruvate）
// 原图：figures/fig_6.5.jpeg（623×432）
// 左侧无氧代谢：发酵生成乳酸、乙醇、琥珀酸等（细胞质）；
// 右侧有氧代谢：呼吸作用生成 CO2、H2O（线粒体）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 623
#let H = 432
#let k = kit(W, H, wcm: 11.0)
#let (P, rect, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.34pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let green = rgb("#1a8a1a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(311, 25, [丙酮酸的其他去路], size: 5.85pt, weight: "bold")

  // 两侧代谢类型标题
  txt(150, 108, [厌氧\代谢], size: 6.43pt, weight: "bold", style: "italic")
  txt(455, 108, [有氧\代谢], size: 6.43pt, weight: "bold", style: "italic")

  // 分叉虚线箭头（倒 V）
  poly(((232, 385), (310, 100)), stroke: st(ink, 2pt, dash: (7pt, 5pt)),
       mark: (end: "stealth", scale: 0.7, fill: ink))
  poly(((310, 100), (432, 300)), stroke: st(ink, 2pt, dash: (7pt, 5pt)),
       mark: (end: "stealth", scale: 0.7, fill: ink))

  // 沿虚线旋转的途径标签
  txt(248, 280, [发酵], size: 6.14pt, weight: "bold", fill: purple, angle: -62deg)
  txt(368, 225, [呼吸], size: 6.14pt, weight: "bold", fill: purple, angle: 55deg)

  // NADH → NAD+ 循环
  txt(85, 190, [NADH], size: 6.14pt, weight: "bold", fill: green)
  txt(85, 240, [NAD#super[+]], size: 6.14pt, weight: "bold", fill: green)
  poly(((150, 185), (185, 205), (178, 228), (120, 240)), stroke: st(ink, 1.6pt),
       mark: (end: "stealth", scale: 0.55, fill: ink))

  // 左下去路
  txt(160, 330, [乳酸、乙醇、], size: 6.14pt, weight: "bold")
  txt(160, 372, [琥珀酸等进入], size: 6.14pt, weight: "bold")
  txt(155, 412, [胞质], size: 6.14pt, weight: "bold", style: "italic")

  // 右下去路
  txt(455, 305, [CO#sub[2], H#sub[2]O... in:], size: 6.14pt, weight: "bold")
  rect(345, 322, 612, 424, fill: white, stroke: st(ink, 1.4pt), radius: 4pt)
  // 线粒体嵴（上下两条波浪折线）
  let crest(y0) = {
    let pts = ()
    for i in range(13) {
      pts.push((352 + i * 20, y0 + (if calc.odd(i) { -10 } else { 10 })))
    }
    poly(pts, stroke: st(ink, 1.2pt))
  }
  crest(346)
  crest(398)
  txt(478, 375, [线粒体], size: 6.43pt, weight: "bold", style: "italic")
})
