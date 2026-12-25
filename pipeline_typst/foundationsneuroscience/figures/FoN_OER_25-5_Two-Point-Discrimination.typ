// ============================================================
//  图：两点辨别（FoN_OER_25-5_Two-Point-Discrimination，1281x~600）
//  左：双脚规两点落在同一感受野内 → 只感知一个刺激；
//  右：两点落在不同感受野 → 感知两个刺激。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 皮肤块（带一个/两个黄色感受野，以及下方乳头中的受体簇）
#let skin-block(x0, y0, fields: 1) = {
  // 正面
  draw.rect(P(x0, y0 + 110), P(x0 + 300, y0 + 480), fill: rgb("#e8e8e8"), stroke: 2pt + black)
  // 顶面
  draw.line(..(P(x0, y0 + 110), P(x0 + 50, y0 + 50), P(x0 + 330, y0 + 50), P(x0 + 300, y0 + 110)), close: true, fill: rgb("#f4f4f4"), stroke: 2pt + black)
  // 右侧面
  draw.line(..(P(x0 + 300, y0 + 110), P(x0 + 330, y0 + 50), P(x0 + 330, y0 + 420), P(x0 + 300, y0 + 480)), close: true, fill: rgb("#d8d8d8"), stroke: 2pt + black)
  // 感受野
  if fields == 2 {
    draw.circle(P(x0 + 85, y0 + 90), radius: (32 * u, 20 * u), fill: rgb("#f2e060"), stroke: 1.6pt + black)
    draw.circle(P(x0 + 215, y0 + 90), radius: (32 * u, 20 * u), fill: rgb("#f2e060"), stroke: 1.6pt + black)
  } else {
    draw.circle(P(x0 + 150, y0 + 90), radius: (46 * u, 26 * u), fill: rgb("#f2e060"), stroke: 1.6pt + black)
  }
  // 表皮紫色波浪
  let pts = (P(x0, y0 + 110), P(x0 + 30, y0 + 110))
  let n = if fields == 2 { 2 } else { 1 }
  for i in range(n) {
    let seg = 240 / n
    let x = x0 + 30 + i * seg
    pts.push(P(x + seg * 0.3, y0 + 110))
    pts.push(P(x + seg * 0.5, y0 + 170))
    pts.push(P(x + seg * 0.7, y0 + 110))
    pts.push(P(x + seg, y0 + 110))
  }
  pts.push(P(x0 + 300, y0 + 110))
  pts.push(P(x0 + 300, y0 + 160))
  pts.push(P(x0, y0 + 160))
  draw.line(..pts, close: true, fill: rgb("#d8a0d0"), stroke: 1.6pt + black)
  // 乳头下的 Merkel 细胞簇（蓝色小点）
  for i in range(n) {
    let seg = 240 / n
    let x = x0 + 30 + i * seg + seg * 0.5
    for j in range(6) {
      draw.circle(P(x + (calc.rem(j, 2) * 10 - 5), y0 + 180 + calc.quo(j, 2) * 11), radius: 0.065, fill: rgb("#3f8fd0"), stroke: 0.7pt + DBLUE)
    }
  }
  // 皮下层
  for i in range(7) {
    draw.circle(P(x0 + 25 + i * 42, y0 + 460), radius: (22 * u, 13 * u), fill: rgb("#9a9a9a"), stroke: 1pt + black)
  }
}
// 双脚规（棕色横杆 + 两个竖脚）
#let caliper(x1, x2, ytop, ytip) = {
  draw.line(P(x1 - 14, ytop), P(x2 + 14, ytop), stroke: 8pt + rgb("#8a5a2a"))
  draw.line(P(x1, ytop), P(x1, ytip), stroke: 6pt + rgb("#8a5a2a"))
  draw.line(P(x2, ytop), P(x2, ytip), stroke: 6pt + rgb("#8a5a2a"))
  draw.circle(P(x1, ytip), radius: 0.07, fill: rgb("#8a5a2a"), stroke: none)
  draw.circle(P(x2, ytip), radius: 0.07, fill: rgb("#8a5a2a"), stroke: none)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // ---------- 左：同一感受野 ----------
  T(P(150, 85), [卡尺两点内], size: 8pt)
  T(P(150, 120), [相同感受野], size: 8pt)
  skin-block(300, 80, fields: 1)
  caliper(415, 470, 115, 175)
  T(P(150, 190), [感知为一个刺激], size: 8pt)

  // ---------- 右：不同感受野 ----------
  T(P(1140, 85), [卡尺点内], size: 8pt,)
  T(P(1140, 120), [不同感受野], size: 7.5pt)
  skin-block(650, 80, fields: 2)
  caliper(730, 850, 115, 175)
  T(P(1140, 190), [感知为两个刺激], size: 8pt)
})
