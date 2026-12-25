// =====================================================================
// 图 2.70 —— (a) 透射电镜下的噬菌体吸附（矢量示意近似）；
//             (b) 噬菌体结构：衣壳、病毒基因组、鞘、尾丝
// 原图：2.70.jpg（852×308）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 852
#let H = 308
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 透射电镜示意（灰度纹理）=================
  // 浅灰背景（细胞质/支持膜）
  draw.rect(P(0, 0), P(506, 290), fill: rgb("#d8d8d8"), stroke: st(rgb("#b0b0b0"), 1pt))
  // 深浅不均的斑驳纹理（点状）
  for i in range(520) {
    let x = calc.rem(i * 97.3, 504)
    let y = calc.rem(i * 61.7, 288)
    let lum = calc.rem(i, 4)
    let gg = 125 + lum * 25
    circle(x, y, 2.2 + 3.2 * calc.rem(i * 0.21, 1.0),
           fill: rgb(gg, gg, gg), stroke: none)
  }
  // 深色细菌边缘（自左下至右上，深灰带）
  let edge = ((0, 288), (60, 250), (130, 236), (200, 210), (256, 176), (300, 142), (346, 130),
              (390, 96), (430, 60), (470, 20), (506, 0), (506, 120), (470, 150), (430, 190),
              (380, 224), (320, 250), (250, 272), (180, 288), (100, 300))
  curve(edge, fill: rgb("#6e6e6e"), stroke: none, close: true)
  // 深色粗糙边缘颗粒
  for i in range(60) {
    let t = i / 59
    let x = 30 + t * 450
    let y = 280 - t * 230 + 20 * calc.sin(t * 9)
    circle(x, y, 5 + 3 * calc.sin(i * 1.7), fill: rgb("#4a4a4a"), stroke: none)
  }
  // 噬菌体颗粒（顶部偏左：二十面体头 + 尾）
  // 头（深灰六边形）
  let head = ((162, 42), (180, 34), (198, 42), (198, 62), (180, 72), (162, 62))
  pl(head, fill: rgb("#8a8a8a"), stroke: st(rgb("#5a5a5a"), 1.4pt), close: true)
  draw.line(P(168, 48), P(190, 48), stroke: st(rgb("#5a5a5a"), 1.2pt))
  draw.line(P(168, 58), P(190, 58), stroke: st(rgb("#5a5a5a"), 1.2pt))
  // 尾（斜向下的细长管）
  draw.line(P(186, 70), P(232, 124), stroke: st(rgb("#6a6a6a"), 7pt))
  draw.line(P(186, 70), P(232, 124), stroke: st(rgb("#9a9a9a"), 4pt))
  // 尾丝
  for (dx, dy) in ((-16, 20), (14, 28), (0, 34), (26, 14)) {
    draw.line(P(228, 120), P(228 + dx, 120 + dy), stroke: st(rgb("#7a7a7a"), 1.6pt))
  }
  // 比例尺 50 nm
  draw.line(P(350, 268), P(430, 268), stroke: st(ink, 2.4pt))
  draw.line(P(350, 262), P(350, 274), stroke: st(ink, 2.4pt))
  draw.line(P(430, 262), P(430, 274), stroke: st(ink, 2.4pt))
  txt(390, 288, [50 nm], size: 8.4pt)
  txt(252, 302, [(a)], size: 8.8pt)

  // ================= (b) 噬菌体结构模式图 =================
  // ---- 衣壳（二十面体，浅蓝紫，切面）----
  let cx = 620
  let cy = 88
  let cap = ((cx - 54, cy - 38), (cx - 16, cy - 66), (cx + 34, cy - 64), (cx + 60, cy - 34),
             (cx + 52, cy + 28), (cx + 10, cy + 56), (cx - 38, cy + 46), (cx - 58, cy + 6))
  curve(cap, fill: rgb("#e4e0f2"), stroke: st(rgb("#8a82b0"), 1.8pt), close: true)
  // 内部切面（稍深）
  let inner = ((cx - 30, cy - 30), (cx - 8, cy - 46), (cx + 22, cy - 42), (cx + 36, cy - 20),
               (cx + 28, cy + 18), (cx + 4, cy + 34), (cx - 24, cy + 26), (cx - 34, cy + 2))
  curve(inner, fill: rgb("#d2cce8"), stroke: st(rgb("#8a82b0"), 1.1pt), close: true)
  // 病毒基因组（蓝色/青色卷曲链）
  let g1 = ((cx - 16, cy - 24), (cx - 4, cy - 6), (cx - 20, cy + 8), (cx - 2, cy + 20), (cx + 12, cy + 4))
  curve(g1, stroke: st(rgb("#3a7ab8"), 3.4pt))
  let g2 = ((cx + 6, cy - 28), (cx + 16, cy - 12), (cx + 2, cy - 2), (cx + 20, cy + 14))
  curve(g2, stroke: st(rgb("#5ab0c8"), 3pt))
  let g3 = ((cx + 22, cy - 30), (cx + 28, cy - 10), (cx + 18, cy + 2), (cx + 30, cy + 18))
  curve(g3, stroke: st(rgb("#3a98b0"), 2.8pt))

  // ---- 领环（cap 下方的小环）----
  draw.line(P(cx - 16, cy + 60), P(cx + 16, cy + 60), stroke: st(rgb("#a88a9a"), 5pt))
  // 领环下的短刺
  for i in range(7) {
    let x = cx - 22 + i * 7.4
    draw.line(P(x, cy + 64), P(x - 4 + i * 1.4, cy + 78), stroke: st(rgb("#7a4a5a"), 1.8pt))
  }

  // ---- 尾鞘（螺旋纹圆柱，粉红/红色）----
  draw.rect(P(cx - 14, cy + 82), P(cx + 14, cy + 196), fill: rgb("#f4c8c0"), stroke: st(rgb("#b85a5a"), 1.8pt), radius: 2pt)
  // 交叉螺旋纹（两条斜线族）
  for i in range(13) {
    let y = cy + 86 + i * 8.4
    draw.line(P(cx - 13, y), P(cx + 13, y + 8), stroke: st(rgb("#c86a60"), 1.8pt))
    draw.line(P(cx - 13, y + 8), P(cx + 13, y), stroke: st(rgb("#c86a60"), 1.8pt))
  }

  // ---- 基板（底部紫色小平台）----
  draw.rect(P(cx - 26, cy + 196), P(cx + 26, cy + 208), fill: rgb("#b89ab8"), stroke: st(rgb("#7a5a7a"), 1.8pt), radius: 2pt)
  // 基板下方短刺
  for i in range(5) {
    let x = cx - 18 + i * 9
    draw.line(P(x, cy + 208), P(x, cy + 220), stroke: st(rgb("#7a5a7a"), 2.4pt))
  }
  // ---- 尾丝（6 条折线状长腿）----
  for (x1, x2, y2) in ((-26, -98, 292), (-16, -60, 288), (-8, -24, 284), (26, 96, 292), (16, 58, 288), (8, 22, 284)) {
    let a = (cx + x1, cy + 204)
    let m = (cx + x1 + (x2 - x1) * 0.45, cy + 222)
    let b = (cx + x2, y2 - 14)
    let c = (cx + x2 * 0.9, y2)
    draw.line(P(a.at(0), a.at(1)), P(m.at(0), m.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)),
              stroke: st(rgb("#5a7ab0"), 3pt))
    draw.line(P(a.at(0), a.at(1)), P(m.at(0), m.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)),
              stroke: st(rgb("#9ab8e0"), 1.4pt))
  }

  // ---- 标注（引线）----
  txt(690, 22, [衣壳], size: 8.6pt, anchor: "west")
  draw.line(P(686, 26), P(cx + 52, cy - 34), stroke: st(ink, 1.2pt))
  txt(690, 76, [病毒基因组], size: 8.6pt, anchor: "west")
  draw.line(P(686, 80), P(cx + 34, cy + 2), stroke: st(ink, 1.2pt))
  txt(686, 142, [鞘], size: 8.6pt, anchor: "west")
  draw.line(P(682, 146), P(cx + 15, cy + 140), stroke: st(ink, 1.2pt))
  txt(690, 206, [尾丝], size: 8.6pt, anchor: "west")
  draw.line(P(686, 210), P(cx + 62, cy + 235), stroke: st(ink, 1.2pt))
  draw.line(P(686, 214), P(cx + 44, cy + 254), stroke: st(ink, 1.2pt))
  txt(620, 300, [(b)], size: 8.8pt)
})
