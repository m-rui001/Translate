// =====================================================================
// 图 13.22  HRS-DESIR 终聚焦处三种动量 p = 121.46962 ± 5×10⁻⁴ MeV/c 的
//            水平相空间 (Y',Y)、垂直相空间 (Z',Z) 与 (Y,Z) 横截面
// 原图：fig_13_43.png（326×70 px，三个并排面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 70, wcm: 12)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 70, fill: white, stroke: none)
  // 三个面板框
  for (x0, x1) in ((14, 112), (122, 220), (230, 326)) {
    rect(x0, 6, x1, 58, fill: white, stroke: st(ink, 0.5pt))
  }
  // 面板 1：水平相空间 (Y',Y)：三条 S 形细带
  for band in (-1, 0, 1) {
    let pts = ()
    for i in range(0, 24) {
      let t = i / 23
      let px = 18 + t * 90
      let py = 32 + band * 12 + 7 * calc.sin((t - 0.5) * 5 + band)
      pts.push((px, py))
    }
    curve(pts, stroke: st(if band == 0 { rgb("#c02020") } else { rgb("#1f3a8a") }, 0.55pt))
  }
  // 面板 2：(Y,Z) 对角椭圆散射
  for i in range(0, 60) {
    let a = i * 2.399963
    let r = calc.sqrt((i + 0.5) / 60)
    let px = 171 + 40 * r * calc.cos(a)
    let py = 32 + 8 * r * calc.sin(a) - 0.18 * 40 * r * calc.cos(a)
    circle(px, py, 0.5, fill: rgb("#1f3a8a"), stroke: none)
  }
  // 面板 3：垂直相空间 (Z',Z)：竖直细带
  for band in (-1, 0, 1) {
    for i in range(0, 14) {
      let t = i / 13
      let px = 278 + band * 14 + 3 * calc.sin(t * 12)
      let py = 10 + t * 44
      circle(px, py, 0.5, fill: rgb("#c02020"), stroke: none)
    }
  }
  txt(63, 68, [(Y',Y)], size: 4.5pt)
  txt(171, 68, [(Y,Z)], size: 4.5pt)
  txt(278, 68, [(Z',Z)], size: 4.5pt)
})
