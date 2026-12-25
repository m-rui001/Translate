// =====================================================================
// 图 12.60  FODO 通道末端 100 个粒子在三动量 250、300、400 MeV/c 下的
//            扭曲不变量分布（zpop 散点）
// 原图：fig_12_59.png（327×106 px，三个并排面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 106, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.8pt, lang: "en")

#context canvas({
  rect(0, 0, 327, 106, fill: white, stroke: none)
  for j in range(0, 3) {
    let x0 = 18 + j * 104
    let x1 = x0 + 92
    let y0 = 12
    let y1 = 92
    let cx = (x0 + x1) / 2
    let cy = (y0 + y1) / 2
    rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
    ln((cx, y0), (cx, y1), stroke: st(ink, 0.3pt, dash: "dashed"))
    ln((x0, cy), (x1, cy), stroke: st(ink, 0.3pt, dash: "dashed"))
    for i in range(0, 100) {
      let a = i * 2.399963
      let r = calc.sqrt((i + 0.5) / 100)
      let px = cx + (36 - j * 4) * r * calc.cos(a)
      let py = cy + (26 - j * 3) * r * calc.sin(a) * 0.8 + 0.25 * r * calc.cos(a) * 6
      circle(px, py, 1.0, fill: rgb("#222222"), stroke: none)
    }
    txt(cx, 6, [250], size: 4.8pt)
    txt(cx, 102, [E], size: 4.6pt)
  }
  txt(10, 50, [Y'], size: 4.8pt, angle: -90deg)
  txt(60, 6, [250 MeV/c], size: 4.4pt)
  txt(164, 6, [300 MeV/c], size: 4.4pt)
  txt(268, 6, [400 MeV/c], size: 4.4pt)
})
