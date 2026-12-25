// =====================================================================
// 图 13.25 —— 六组分幅的小提琴图：时间（秒）vs 编译器与链接顺序
// 原图：figures/13.25.png（758×925）
// 3 行 × 2 列，行标题分别为 6、4、2，列标题为 gcc、icc。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 800
#let H = 1020
#let wcm = 13.7
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let yel = rgb("#f4e020")
  let top = rgb("#b8e8b0")
  let ages = ("6", "4", "2")
  let comps = ("gcc", "icc")
  let cats = ("紧", "无关联散点")
  for r in range(3) {
    let yt = 70 + r * 300
    let yb = yt + 200
    // gcc/icc 表头
    for c in range(2) {
      let lx = 240 + c * 260
      rect(lx, yt - 34, lx + 220, yt - 8, fill: top, c: ink, w: 2.0)
      txt(lx + 110, yt - 21, ages.at(r), px: 25)
      rect(lx, yt - 4, lx + 220, yt + 22, fill: top, c: ink, w: 2.0)
      txt(lx + 110, yt + 9, comps.at(c), px: 25)
      // 两个小提琴（黄色菱形）
      for k in range(2) {
        let cx = lx + 60 + k * 105
        let cy = yt + 105 + (k - 0.5) * 18
        // 用上下对称多边形近似小提琴
        let pts = ((cx, cy - 44), (cx - 20, cy - 22), (cx - 12, cy - 8), (cx - 28, cy + 4), (cx - 8, cy + 18), (cx - 16, cy + 32), (cx, cy + 44), (cx + 16, cy + 32), (cx + 8, cy + 18), (cx + 28, cy + 4), (cx + 12, cy - 8), (cx + 20, cy - 22))
        line(pts, close: true, fill: yel, c: ink, w: 2.4)
        // 内部黑线（中位数/须）
        draw.line(P(cx, cy - 40), P(cx, cy - 14), stroke: st(c: ink, w: 2.4))
        draw.line(P(cx, cy + 14), P(cx, cy + 40), stroke: st(c: ink, w: 2.4))
        draw.line(P(cx - 8, cy), P(cx + 8, cy), stroke: st(c: ink, w: 2.4))
        txt(cx, yb + 34, cats.at(k), px: 24)
      }
      // 两侧 y 轴标签
      if c == 0 {
        for (v, sy) in ((5.5, "5.5"), (5.0, "5.0"), (4.5, "4.5")) { txt(lx - 28, yb - (v - 4.3) / 1.4 * (yb - yt), sy, px: 23) }
      } else {
        for (v, sy) in ((5.5, "5.5"), (5.0, "5.0"), (4.5, "4.5")) { txt(lx + 250, yb - (v - 4.3) / 1.4 * (yb - yt), sy, px: 23) }
      }
    }
  }
  draw.line(P(50, 460), P(50, 80), stroke: st(c: ink, w: 3.0))
  draw.content(P(22, 300), rotate(-90deg, text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), [秒])))
})
