// =====================================================================
// 图 funnels —— 收敛漏斗（不变集/吸引域）层叠示意
// 原图：figures/funnels.png（679×1134）
// 三层漏斗由宽到窄嵌套，标注初始误差/终端不变集。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 679
#let H = 1134
#let k = kit(W, H, wcm: 8.0)
#let (P, circle, ln, arr, pl, curve, txt) = (k.P, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 8.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三层嵌套漏斗（由外到内）
  let colors = (rgb("#d6e4f0"), rgb("#a9c8e4"), rgb("#6fa3d1"))
  for (i, c) in colors.enumerate() {
    let top = 40 + i * 70
    let bot = 620 + i * 100
    let wtop = 290 - i * 55
    let wbot = 75 - i * 16
    pl(((340 - wtop, top), (340 + wtop, top), (340 + wbot, bot), (340 - wbot, bot)),
      fill: c, stroke: st(rgb("#2c5f8a"), 2pt), close: true)
  }
  // 轨迹曲线
  curve(((120, 100), (250, 300), (320, 520), (335, 800), (340, 900)), stroke: st(rgb("#d62728"), 3pt))
  curve(((560, 160), (470, 360), (370, 580), (345, 820), (340, 900)), stroke: st(rgb("#2ca02c"), 3pt))
  txt(340, 1000, [漏斗 / 不变集], size: 10pt)
})
