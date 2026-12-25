// 图 6.4 —— 粒子滤波在状态序列上的分布演化（原图 1044×757）
#import "_kit.typ": *
#let W = 1044
#let H = 757
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, arr) = (K.rect, K.txt, K.ln, K.circle, K.arr)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 六个状态时间点
    for t in range(6) {
      let x = 120 + t * 155
      txt(x, 50, str(t + 1), size: 10pt)
      // 竖直轴
      ln((x, 88), (x, 640), stroke: st(rgb("#cfcfcf"), 0.7pt))
    }
    // 状态轨迹（三条候选曲线）
    let c1 = ((120, 520), (275, 480), (430, 410), (585, 330), (740, 350), (895, 270))
    let c2 = ((120, 560), (275, 500), (430, 460), (585, 430), (740, 390), (895, 330))
    draw.line(..c1.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
    draw.line(..c2.map(p => (K.P)(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.0pt, dash: (4pt, 3pt)))
    for c in (c1, c2) { for p in c { circle(p.at(0), p.at(1), 5, fill: white, stroke: st(ink, 1.0pt)) } }
    // 粒子（灰色小点群）
    for t in range(6) {
      let x = 120 + t * 155
      let yc = if t < 3 { 520 - t * 35 } else { 410 - (t - 3) * 30 }
      for i in range(28) {
        let dx = calc.rem(i * 37 + t * 11, 41) - 20
        let dy = calc.rem(i * 53 + t * 7, 61) - 30
        circle(x + dx, yc + dy, 2.4, fill: rgb("#7a7a7a"), stroke: none)
      }
    }
    // 观测与似然柱
    txt(80, 700, [状态], size: 9pt)
    txt(80, 718, [分布], size: 9pt)
  })
}
