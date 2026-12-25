// 图 6.6 —— 二维高斯混合模型：12 组模拟数据的散点、椭圆与团簇（原图 1044×757）
#import "_kit.typ": *
#let W = 1044
#let H = 757
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let cols = (rgb("#2a7ab8"), rgb("#d04a2a"), rgb("#2a9a5a"), rgb("#8a4ab0"))
    // 12 个子图 4 列 × 3 行
    for p in range(12) {
      let c = calc.rem(p, 4); let r = calc.quo(p, 4)
      let x0 = 58 + c * 246; let y0 = 52 + r * 232
      let w = 204; let h = 172
      rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(rgb("#888888"), 0.7pt))
      txt(x0 + w / 2, y0 - 12, "(" + ("一只","b","c","d","e","f","g","h","i","j","k","l").at(p) + ")", size: 9pt)
      // 三个团簇中心
      let centers = ((0.28, 0.35), (0.68, 0.32), (0.48, 0.72))
      for k in range(3) {
        let (fx, fy) = centers.at(k)
        let cx = x0 + fx * w + (calc.rem(p * 7 + k * 3, 13) - 6) * 1.4
        let cy = y0 + fy * h + (calc.rem(p * 5 + k * 9, 11) - 5) * 1.4
        // 散点
        for i in range(22) {
          let u1 = calc.rem(i * 61 + k * 17 + p * 23, 97) / 97.0
          let u2 = calc.rem(i * 43 + k * 29 + p * 13, 89) / 89.0
          let xx = cx + (u1 - 0.5) * 46 * (1 + (calc.rem(k, 2)) * 0.5)
          let yy = cy + (u2 - 0.5) * 40 * (1 + (calc.rem(k, 2)) * 0.3)
          if xx > x0 + 4 and xx < x0 + w - 4 and yy > y0 + 4 and yy < y0 + h - 4 {
            circle(xx, yy, 1.8, fill: cols.at(k), stroke: none)
          }
        }
        // 椭圆（近似圆）
        draw.circle((K.P)(cx, cy), radius: (30 * K.u, 22 * K.u), stroke: st(cols.at(k), 1.0pt))
      }
    }
  })
}
