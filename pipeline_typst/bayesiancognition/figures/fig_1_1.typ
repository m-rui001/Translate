// 图 1.1 —— 形态空间中的对象及其层级聚类（原图 940×376）
// (a) 7 行 × 7 列古代生物/器物形态缩略图，红框标出三个样例；
// (b) 层次聚类树，红虚线圆与三个红框对应 (a) 中的样例。
#import "_kit.typ": *
#let W = 940
#let H = 376
#let K = kit(W, H, wcm: 14.0)
#let (P, rect, txt, circle, ln, curve) = (K.P, K.rect, K.txt, K.circle, K.ln, K.curve)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 用不同简单轮廓示意 7×7 形态缩略图
    let cols = (rgb("#8f7a5a"), rgb("#a08a66"), rgb("#6f6250"))
    for r in range(7) {
      for c in range(7) {
        let cx = 63 + c * 24.5
        let cy = 57 + r * 34.0
        let col = cols.at(calc.rem(r + c, 3))
        if calc.rem(r + c, 4) == 0 {
          circle(cx, cy, 5.5, fill: col.lighten(35%), stroke: st(col, 0.6pt))
          circle(cx + 2, cy - 2, 3.0, fill: col, stroke: none)
        } else if calc.rem(r + c, 4) == 1 {
          (K.pl)(((cx - 6, cy + 4), (cx - 2, cy - 5), (cx + 1, cy + 1), (cx + 5, cy - 4), (cx + 6, cy + 4)), stroke: st(col, 1.0pt), close: true, fill: col.lighten(40%))
        } else if calc.rem(r + c, 4) == 2 {
          (K.pl)(((cx - 3, cy - 5), (cx + 4, cy - 4), (cx + 5, cy + 4), (cx - 4, cy + 5)), stroke: st(col, 0.8pt), close: true, fill: col.lighten(50%))
          ln((cx - 2, cy - 2), (cx + 2, cy + 2), stroke: st(col, 0.6pt))
        } else {
          (K.pl)(((cx - 6, cy), (cx - 2, cy - 3), (cx + 2, cy + 2), (cx + 6, cy - 1)), stroke: st(col, 1.0pt))
          (K.pl)(((cx - 5, cy + 3), (cx, cy + 1), (cx + 5, cy + 3)), stroke: st(col, 0.8pt))
        }
      }
    }
    // 红框三个样例
    let red = rgb("#e02020")
    rect(124, 103, 152, 137, stroke: st(red, 1.6pt))
    rect(146, 165, 176, 198, stroke: st(red, 1.6pt))
    rect(124, 238, 152, 270, stroke: st(red, 1.6pt))
    txt(28, 45, [(一只)], size: 11pt); txt(487, 45, [(b)], size: 11pt)
    // (b) 层次聚类树（8 个叶簇，蓝灰连线）
    let tc = rgb("#95a5d6")
    let cl(x, y, w, h) = { (K.pl)(((x, y), (x + w, y), (x + w, y + h), (x, y + h)), stroke: st(tc, 1.0pt), close: true) }
    // 左侧小簇
    cl(530, 263, 34, 30); cl(566, 232, 30, 34); cl(564, 198, 28, 30)
    cl(594, 182, 30, 22); cl(594, 206, 28, 28)
    // 中部簇
    cl(661, 285, 30, 24); cl(694, 250, 33, 38); cl(696, 208, 28, 36); cl(724, 231, 24, 26)
    cl(752, 184, 30, 48); cl(782, 155, 30, 58); cl(760, 222, 26, 30)
    // 右侧簇
    cl(832, 302, 34, 28); cl(858, 250, 28, 40); cl(888, 213, 28, 42); cl(860, 190, 24, 26)
    // 树状连接主干
    ln((530, 263), (530, 230), stroke: st(tc, 1.0pt)); ln((530, 230), (566, 230), stroke: st(tc, 1.0pt))
    ln((580, 232), (580, 215), stroke: st(tc, 1.0pt)); ln((580, 215), (594, 215), stroke: st(tc, 1.0pt))
    ln((530, 230), (530, 190), stroke: st(tc, 1.0pt)); ln((530, 190), (564, 190), stroke: st(tc, 1.0pt))
    ln((594, 182), (594, 170), stroke: st(tc, 1.0pt)); ln((594, 170), (620, 170), stroke: st(tc, 1.0pt))
    ln((620, 170), (620, 150), stroke: st(tc, 1.0pt)); ln((620, 150), (650, 150), stroke: st(tc, 1.0pt))
    ln((650, 150), (650, 96), stroke: st(tc, 1.0pt)); ln((650, 96), (800, 96), stroke: st(tc, 1.0pt))
    ln((800, 96), (800, 80), stroke: st(tc, 1.0pt)); ln((680, 80), (900, 80), stroke: st(tc, 1.0pt))
    ln((900, 80), (900, 190), stroke: st(tc, 1.0pt))
    ln((661, 285), (661, 260), stroke: st(tc, 1.0pt)); ln((661, 260), (694, 260), stroke: st(tc, 1.0pt))
    ln((694, 250), (694, 230), stroke: st(tc, 1.0pt)); ln((694, 230), (724, 230), stroke: st(tc, 1.0pt))
    ln((752, 184), (752, 160), stroke: st(tc, 1.0pt)); ln((752, 160), (782, 160), stroke: st(tc, 1.0pt))
    ln((700, 160), (700, 120), stroke: st(tc, 1.0pt)); ln((700, 120), (820, 120), stroke: st(tc, 1.0pt))
    ln((820, 120), (820, 190), stroke: st(tc, 1.0pt))
    ln((832, 302), (832, 270), stroke: st(tc, 1.0pt)); ln((832, 270), (858, 270), stroke: st(tc, 1.0pt))
    ln((868, 250), (868, 220), stroke: st(tc, 1.0pt)); ln((868, 220), (888, 220), stroke: st(tc, 1.0pt))
    ln((870, 200), (870, 176), stroke: st(tc, 1.0pt)); ln((870, 176), (900, 176), stroke: st(tc, 1.0pt))
    // 红虚线圆与三个红框
    let dc = rgb("#e02020")
    // 用若干短弧模拟红色粗虚线
    for a in range(0, 360, step: 18) {
      let a0 = a * 1deg; let a1 = (a + 10) * 1deg
      let x0 = 600 + 70 * calc.cos(a0); let y0 = 250 + 70 * calc.sin(a0)
      let x1 = 600 + 70 * calc.cos(a1); let y1 = 250 + 70 * calc.sin(a1)
      (K.ln)((x0, y0), (x1, y1), stroke: st(dc, 2.4pt))
    }
    rect(568, 257, 606, 292, stroke: st(dc, 1.5pt))
    rect(535, 303, 558, 330, stroke: st(dc, 1.5pt))
    rect(566, 300, 590, 330, stroke: st(dc, 1.5pt))
    // 叶子处的简笔形态（小簇附近散布）
    for (x, y) in ((600, 270), (612, 244), (582, 300), (630, 300), (680, 278), (745, 245), (760, 300), (840, 300), (890, 260), (900, 300)) {
      circle(x, y, 7, fill: rgb("#7a6a50").lighten(30%), stroke: st(rgb("#5a4c38"), 0.6pt))
    }
  })
}
