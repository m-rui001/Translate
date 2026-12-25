// =====================================================================
// 图 7.14 —— 例题：水平与竖直压强分布图（Example / 闸门与水位）
// 原图：figures/fig7.14.png（934×810），右侧文字在原图中被裁切。
// 上下游水位差 6.0 m，闸墩高 1.0 m + 2.0 m，闸门顶宽 3.0 m，底宽 2.0 m。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 934
#let H = 810
#let k = kit(W, H, wcm: 13.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let olive = rgb("#a4ac8e")

#let wtri(x, y) = {
  draw.line(P(x - 12, y - 10), P(x + 12, y - 10), P(x, y + 4), close: true,
    fill: blue, stroke: st(blue, 1.0pt))
  draw.line(P(x - 9, y + 7), P(x + 9, y + 7), stroke: st(blue, 1.4pt))
  draw.line(P(x - 6, y + 12), P(x + 6, y + 12), stroke: st(blue, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上部文字（右侧被原图裁切） ============
  draw.rect(P(28, 25), P(155, 68), fill: olive, stroke: none)
  txt(40, 52, [示例], size: 16pt, anchor: "west")
  txt(20, 152, [水平和垂直压力图], size: 21pt, anchor: "west")
  txt(20, 230, [我们将通过一个示例完整演示整个过程。], size: 15pt, anchor: "west")
  txt(20, 274, [下面的图 7.14 从两侧填充。], size: 15pt, anchor: "west")

  // ============ 结构轮廓 ============
  // 地面（斜线剖面）
  draw.line(P(430, 655), P(895, 655), stroke: st(ink, 2.4pt))
  let x = 438
  while x < 880 {
    draw.line(P(x, 657), P(x + 24, 690), stroke: st(ink, 2.0pt))
    draw.line(P(x + 24, 657), P(x, 690), stroke: st(ink, 2.0pt))
    x += 30
  }
  // 上游闸墩（左侧竖壁）
  draw.line(P(455, 405), P(455, 655), stroke: st(ink, 2.4pt))
  // 闸门曲面：斜线 + 水平段 + 曲线
  draw.line(P(600, 405), P(760, 530), stroke: st(ink, 2.4pt))
  draw.line(P(760, 530), P(760, 560), stroke: st(ink, 2.4pt))
  draw.line(..range(21).map(i => {
    let t = i / 20
    let a = t * 90deg
    P(760 - 100 * (1 - calc.cos(a)), 560 + 95 * calc.sin(a))
  }), stroke: st(ink, 2.4pt))

  // 上游（左）水面 1.0 m
  draw.line(P(430, 525), P(760, 525), stroke: st(blue, 2.4pt))
  wtri(520, 525)
  // 下游（右）水面 3.0 m
  draw.line(P(615, 405), P(900, 405), stroke: st(blue, 2.4pt))
  wtri(850, 405)
  // 右侧竖壁
  draw.line(P(895, 395), P(895, 655), stroke: st(ink, 2.4pt))

  // ============ 尺寸标注 ============
  // 3.0m
  draw.line(P(628, 375), P(765, 375), stroke: st(ink, 2.2pt))
  draw.line(P(620, 383), P(636, 367), stroke: st(ink, 2.4pt))
  draw.line(P(757, 383), P(773, 367), stroke: st(ink, 2.4pt))
  txt(700, 352, [3.0m], size: 19pt)
  // 1.0m
  draw.line(P(452, 405), P(452, 525), stroke: st(ink, 2.2pt))
  draw.line(P(444, 411), P(460, 397), stroke: st(ink, 2.4pt))
  draw.line(P(444, 533), P(460, 517), stroke: st(ink, 2.4pt))
  txt(420, 470, [1.0m], size: 19pt)
  // 2.0m（左）
  draw.line(P(452, 525), P(452, 655), stroke: st(ink, 2.2pt))
  draw.line(P(444, 663), P(460, 647), stroke: st(ink, 2.4pt))
  txt(420, 595, [2.0m], size: 19pt)
  // 2.0m（底）
  draw.line(P(665, 705), P(770, 705), stroke: st(ink, 2.2pt))
  draw.line(P(657, 713), P(673, 697), stroke: st(ink, 2.4pt))
  draw.line(P(762, 713), P(778, 697), stroke: st(ink, 2.4pt))
  txt(716, 728, [2.0m], size: 19pt)
  // 6.0m（右）
  draw.line(P(912, 405), P(912, 655), stroke: st(ink, 2.2pt))
  draw.line(P(904, 411), P(920, 397), stroke: st(ink, 2.4pt))
  draw.line(P(904, 663), P(920, 647), stroke: st(ink, 2.4pt))
  txt(862, 535, [6.0m], size: 19pt)
})
