// =====================================================================
// 图 9.71 —— 银质（或银铜合金）有盖杯/香炉及展开浮雕带
// 原图：figures/fig_9.71.jpg（1082×381）
// 说明：左：圆柱形器身 + 凸起圆顶盖（带锥形钮与左侧流/嘴），盖面与器身
//   饰浮雕花纹（大玫瑰结、枝叶卷草），盖下为斜置盖缘与柄状凸棱；
//   右上：器身展开浮雕带（浅灰银质，卷草花卉与人/兽纹）；
//   右下：另一展开视图（带竖向红白相间比例尺杆与黑端头，立于纹带前）；
//   左下附 0–10 cm 比例尺（黑白分段条）。无其他文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1082
#let H = 381
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let s0 = rgb("#8e8a80")
#let s1 = rgb("#b8b4aa")
#let s2 = rgb("#5e5a50")
#let s3 = rgb("#dcd8ce")
#let ln = (paint: rgb("#3a3830"), thickness: 0.7pt)

// 银质表面斑驳
#let silverSpots(x0, y0, w, h, n, seed: 0.1) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + seed)
    let fy = calc.fract(i * 0.7548776 + seed * 1.8)
    draw.circle(P(x0 + fx * w, y0 + fy * h), radius: (1 + 2.2 * calc.fract(i * 0.41)) * u,
      fill: if calc.even(i) { s2 } else { s3 }, stroke: none)
  }
}
// 浮雕玫瑰结（圆形花瓣）
#let rosette(cx, cy, r, col: s3, col-edge: s2) = {
  for k in range(8) {
    let a = k * 45deg
    let cx2 = cx + r * 0.55 * calc.cos(a)
    let cy2 = cy + r * 0.55 * calc.sin(a)
    draw.circle(P(cx2, cy2), radius: r * 0.36 * u, fill: col, stroke: (paint: col-edge, thickness: 0.7pt))
  }
  draw.circle(P(cx, cy), radius: r * 0.36 * u, fill: s0, stroke: (paint: col-edge, thickness: 0.9pt))
}
// 浮雕卷草/花枝单元（占位性简化浮雕）
#let scrollMotif(x, y, w, h, kind: 0) = {
  if kind == 0 {
    // S 形卷草 + 叶
    draw.hobby(P(x, y + h * 0.7), P(x + w * 0.3, y + h * 0.2), P(x + w * 0.6, y + h * 0.5),
      P(x + w * 0.85, y + h * 0.25), stroke: (paint: s3, thickness: 2.4pt))
    draw.hobby(P(x + w * 0.1, y + h * 0.5), P(x + w * 0.28, y + h * 0.72), P(x + w * 0.42, y + h * 0.55),
      stroke: (paint: s2, thickness: 1.8pt))
    draw.circle(P(x + w * 0.7, y + h * 0.34), radius: 4.5 * u, fill: s3, stroke: (paint: s2, thickness: 0.6pt))
  } else if kind == 1 {
    // 花纹/叶簇
    for k in range(5) {
      let a = (-60 + k * 30) * 1deg
      draw.line(P(x + w * 0.5, y + h * 0.75), P(x + w * 0.5 + w * 0.36 * calc.sin(a), y + h * 0.75 - h * 0.5 * calc.cos(a)),
        stroke: (paint: s3, thickness: 2pt))
    }
    draw.circle(P(x + w * 0.5, y + h * 0.75), radius: 3.5 * u, fill: s2, stroke: none)
  } else {
    // 禽/兽简化（鸟形）
    draw.hobby(P(x, y + h * 0.55), P(x + w * 0.25, y + h * 0.3), P(x + w * 0.55, y + h * 0.35),
      P(x + w * 0.8, y + h * 0.5), P(x + w * 0.5, y + h * 0.68), P(x + w * 0.2, y + h * 0.66),
      close: true, fill: s1, stroke: (paint: s3, thickness: 0.9pt))
    draw.line(P(x + w * 0.25, y + h * 0.4), P(x + w * 0.1, y + h * 0.3), stroke: (paint: s2, thickness: 1.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：有盖圆杯 =================
  // 杯身（圆柱体，上口椭圆）
  // 杯身侧壁
  draw.line(P(118, 136), P(124, 220), P(132, 286), P(250, 300), P(326, 284), P(334, 218), P(340, 132),
    P(300, 108), P(220, 102), P(150, 112), close: true, fill: s0, stroke: ln)
  // 杯口椭圆暗面
  draw.line(P(126, 132), P(180, 112), P(250, 104), P(320, 112), P(344, 130), P(300, 146), P(230, 152), P(160, 146),
    close: true, fill: rgb("#3a3730"), stroke: ln)
  // 杯身明暗与斑驳
  draw.line(P(150, 140), P(154, 214), P(162, 280), stroke: (paint: s3, thickness: 5pt))
  draw.line(P(302, 130), P(306, 206), P(300, 276), stroke: (paint: s2, thickness: 6pt))
  silverSpots(130, 120, 200, 170, 46, seed: 0.2)
  // 杯身浮雕带（上下两道边 + 玫瑰结/卷草）
  draw.line(P(124, 184), P(210, 198), P(320, 184), stroke: (paint: s2, thickness: 1.8pt))
  draw.line(P(128, 262), P(212, 280), P(324, 262), stroke: (paint: s2, thickness: 1.8pt))
  // 中间大玫瑰结
  rosette(222, 232, 30)
  scrollMotif(140, 196, 72, 62, kind: 0)
  scrollMotif(252, 192, 70, 62, kind: 0)
  // 左侧底部暗影
  draw.line(P(120, 240), P(126, 286), P(160, 296), P(160, 260), close: true, fill: rgb("#4a463e"), stroke: none)

  // 圆顶盖（斜置，右侧高左低）
  draw.line(P(20, 232), P(40, 200), P(76, 160), P(130, 112), P(200, 76), P(280, 56), P(340, 52),
    P(382, 62), P(376, 78), P(340, 82), P(300, 96), P(260, 122), P(220, 146), P(170, 182),
    P(120, 216), P(70, 242), P(34, 250), close: true, fill: s0, stroke: ln)
  // 盖面高光与暗影
  draw.line(P(76, 176), P(150, 128), P(250, 80), P(330, 66), stroke: (paint: s3, thickness: 5pt))
  draw.line(P(40, 232), P(130, 190), P(230, 126), P(340, 78), stroke: (paint: s2, thickness: 4pt))
  silverSpots(30, 66, 330, 170, 50, seed: 0.4)
  // 盖面浮雕纹
  scrollMotif(60, 178, 100, 50, kind: 0)
  scrollMotif(160, 120, 120, 52, kind: 0)
  scrollMotif(262, 70, 90, 36, kind: 1)
  // 盖缘凸棱（斜条）
  draw.line(P(36, 248), P(130, 214), P(240, 150), P(352, 84), stroke: (paint: s2, thickness: 5pt))
  draw.line(P(40, 242), P(132, 208), P(242, 144), P(350, 80), stroke: (paint: s3, thickness: 1.6pt))
  // 盖顶钮（锥形）
  draw.line(P(126, 76), P(144, 48), P(160, 22), P(184, 16), P(204, 26), P(206, 46), P(194, 66),
    P(178, 84), P(154, 90), close: true, fill: rgb("#6a665c"), stroke: ln)
  draw.line(P(148, 54), P(166, 30), P(186, 26), stroke: (paint: s3, thickness: 2.6pt))
  // 流/嘴（左下垂的小管）
  draw.line(P(88, 200), P(76, 232), P(60, 258), P(44, 270), P(32, 262), P(40, 248), P(58, 228),
    P(68, 204), close: true, fill: s0, stroke: ln)
  draw.line(P(42, 246), P(60, 222), P(72, 206), stroke: (paint: s3, thickness: 2.4pt))

  // 0–10 cm 比例尺（左下，黑分度）
  let sx = 164
  let sy = 342
  draw.line(P(sx, sy), P(sx + 318, sy), stroke: (paint: ink, thickness: 2pt))
  for k in range(11) {
    draw.line(P(sx + k * 31, sy - 5), P(sx + k * 31, sy + 4), stroke: (paint: ink, thickness: 1pt))
  }
  draw.content(P(sx, sy - 14), text(size: 10pt)[0], anchor: "center")
  draw.content(P(sx + 318 + 10, sy - 14), text(size: 10pt)[10 cm], anchor: "west")

  // ================= 右上：展开浮雕带（视图 1） =================
  let bx0 = 432
  let bx1 = 1076
  draw.line(P(bx0 + 10, 18), P(bx1 - 30, 14), P(bx1, 28), P(bx1, 104), P(bx1 - 20, 118),
    P(bx0 + 30, 116), P(bx0, 102), P(bx0, 28), close: true, fill: s0, stroke: ln)
  // 上缘厚边与阴影
  draw.line(P(bx0 + 12, 24), P(bx1 - 32, 20), P(bx1 - 2, 34), stroke: (paint: s3, thickness: 4pt))
  draw.line(P(bx0 + 18, 108), P(bx1 - 26, 110), P(bx1 - 2, 98), stroke: (paint: s2, thickness: 5pt))
  silverSpots(bx0 + 6, 20, bx1 - bx0 - 20, 92, 80, seed: 0.3)
  // 中孔（环钮/孔）
  draw.circle(P(590, 56), radius: 22 * u, fill: rgb("#2e2c26"), stroke: (paint: s3, thickness: 2.4pt))
  draw.circle(P(590, 56), radius: 28 * u, fill: none, stroke: (paint: s2, thickness: 2pt))
  // 浮雕人物/花纹（多组）
  for k in range(7) {
    let mx = bx0 + 40 + k * 88
    if calc.rem(k, 3) == 0 { scrollMotif(mx, 30, 64, 60, kind: 2) }
    else if calc.rem(k, 3) == 1 { scrollMotif(mx, 28, 64, 64, kind: 0) }
    else { rosette(mx + 32, 60, 18) }
  }
  // 局部高光
  draw.hobby(P(680, 40), P(790, 34), P(900, 42), stroke: (paint: s3, thickness: 2pt))

  // ================= 右下：展开视图 2（带比例尺杆） =================
  let cx0 = 648
  let cx1 = 1076
  draw.line(P(cx0 + 20, 172), P(cx1 - 24, 166), P(cx1 - 4, 180), P(cx1 - 2, 280), P(cx1 - 22, 296),
    P(cx0 + 26, 298), P(cx0, 282), P(cx0, 190), close: true, fill: s0, stroke: ln)
  draw.line(P(cx0 + 22, 178), P(cx1 - 26, 172), P(cx1 - 8, 186), stroke: (paint: s3, thickness: 4pt))
  draw.line(P(cx0 + 20, 288), P(cx1 - 28, 290), P(cx1 - 4, 276), stroke: (paint: s2, thickness: 5pt))
  silverSpots(cx0 + 6, 176, cx1 - cx0 - 16, 112, 90, seed: 0.6)
  for k in range(5) {
    let mx = cx0 + 30 + k * 80
    if calc.even(k) { scrollMotif(mx, 190, 66, 84, kind: 0) } else { scrollMotif(mx, 186, 66, 88, kind: 2) }
  }
  // 竖向红白比例尺杆（中右）
  let rx = 754
  for k in range(10) {
    draw.rect(P(rx - 7, 146 + k * 19), P(rx + 7, 146 + (k + 1) * 19),
      fill: if calc.even(k) { rgb("#d83a2a") } else { rgb("#f4f4f0") }, stroke: (paint: rgb("#3a3a36"), thickness: 0.4pt))
  }
  // 杆两端黑色端帽/细杆
  draw.rect(P(rx - 4, 128), P(rx + 4, 146), fill: rgb("#1a1a1a"), stroke: none)
  draw.rect(P(rx - 4, 336), P(rx + 4, 356), fill: rgb("#1a1a1a"), stroke: none)
  draw.line(P(rx, 146), P(rx, 336), stroke: (paint: rgb("#1a1a1a"), thickness: 1.2pt))
})
