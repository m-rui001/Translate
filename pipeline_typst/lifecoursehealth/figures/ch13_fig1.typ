// ============================================================
//  图 13.1（原 ch13_fig1.png） 美国有龋经历人口比例（%），按年龄分组
//  （数据来源：2011–2012 年全国健康与营养检查调查；CDC/NCHS）。
//  原图 1221×586；10 根竖条带百分比标注。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1221
#let H = 586
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let labels = ("2–5", "6–8", "9–11", "12–15", "16–19", "20–34", "34–49", "50–64", "65–74", "75+")
  let vals = (23, 56, 29, 50, 67, 82, 94, 97, 96, 97)
  let col = rgb("#5b9bd5")
  let base = 548
  let ymax = 8        // 100% 对应 y=8（与原图柱高比例一致）
  let y(v) = base - v * (base - ymax) / 100
  let bw = 38

  for (i, v) in vals.enumerate() {
    let cx = 33 + i * 128.5
    rect(cx - bw / 2, y(v), cx + bw / 2, base, fill: col, stroke: none)
    txt(cx, y(v) - 22, str(v) + "%", size: 11.0pt)
    txt(cx, 566, labels.at(i), size: 11.0pt)
  }
}, length: 1cm))
