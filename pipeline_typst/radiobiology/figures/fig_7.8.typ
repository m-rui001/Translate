// =====================================================================
// 图 7.8 —— 中期染色体铺展（metaphase spread）与染色体畸变（黑色箭头）
// 原图：fig_7.8.png（615×724 px）
// 注：原图为显微照片，本图用矢量染色体（双染色单体 + 明暗带纹）
// 作示意近似重绘，保留 40+ 条染色体的分散布局与 5 个箭头位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 615
#let H = 724
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 一条染色体：两条染色单体（带明暗带纹）与着丝粒
#let chrom(cx, cy, ang, len, w: 8) = {
  for sx in (-1, 1) {
    let pts = ()
    for i in range(9) {
      let t = i / 8
      // 轻微弯曲的染色单体
      let bend = 5 * calc.sin(t * 3.14) * sx
      let x = sx * w * 0.5 + bend
      let y = (t - 0.5) * len
      let xr = x * calc.cos(ang) - y * calc.sin(ang)
      let yr = x * calc.sin(ang) + y * calc.cos(ang)
      pts.push(P(cx + xr, cy + yr))
    }
    draw.line(..pts, stroke: (paint: rgb("#1a1a1a"), thickness: 3.4pt, cap: "round"))
    // 明暗带纹（白色短横线）
    for k in range(1, 8, step: 2) {
      let t = k / 8
      let y = (t - 0.5) * len
      let x = sx * w * 0.5 + 5 * calc.sin(t * 3.14) * sx
      let xr = x * calc.cos(ang) - y * calc.sin(ang)
      let yr = x * calc.sin(ang) + y * calc.cos(ang)
      let dx = 2.6 * calc.cos(ang + 90deg)
      let dy = 2.6 * calc.sin(ang + 90deg)
      draw.line(P(cx + xr - dx, cy + yr - dy), P(cx + xr + dx, cy + yr + dy), stroke: (paint: rgb("#9a9a9a"), thickness: 1pt))
    }
  }
  // 着丝粒（浅灰椭圆）
  draw.circle(P(cx, cy), radius: 2.6 * u, fill: rgb("#777777"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 染色体位置（手动对照原图分布：40+ 条）
  let specs = (
    (300, 48, 50deg, 66), (300, 96, -10deg, 40), (340, 148, 42deg, 34),
    (182, 212, 85deg, 52), (210, 214, -35deg, 34), (236, 248, 0deg, 20),
    (268, 250, 10deg, 18), (252, 278, -10deg, 18), (282, 278, 20deg, 18),
    (70, 262, 55deg, 40), (528, 276, -40deg, 40), (410, 244, 20deg, 14),
    (182, 330, 80deg, 44), (222, 338, 55deg, 30), (246, 354, 35deg, 30),
    (126, 330, 30deg, 26), (140, 356, -20deg, 20), (80, 360, 25deg, 30),
    (360, 332, 50deg, 18), (430, 334, -30deg, 20), (504, 382, 80deg, 46),
    (540, 360, 75deg, 40), (64, 436, -30deg, 30), (116, 424, -25deg, 24),
    (186, 390, -40deg, 26), (306, 418, -20deg, 24), (356, 404, 25deg, 26),
    (128, 466, -25deg, 26), (292, 470, 40deg, 18), (322, 466, 30deg, 28),
    (468, 452, -35deg, 44), (454, 492, -10deg, 32), (108, 540, 45deg, 46), (156, 548, 25deg, 26),
    (212, 514, -55deg, 24), (254, 512, 35deg, 26), (382, 520, 42deg, 34),
    (430, 544, -25deg, 28), (470, 578, -35deg, 34), (270, 574, 35deg, 18),
    (236, 566, 40deg, 24), (350, 610, 45deg, 30), (300, 640, 25deg, 28),
    (220, 688, -30deg, 44), (320, 692, -15deg, 44), (350, 620, 30deg, 26),
    (388, 672, 40deg, 30), (120, 600, 45deg, 34),
  )
  for (i, (cx, cy, ang, len)) in specs.enumerate() {
    chrom(cx, cy, ang, len, w: if len < 24 { 7 } else { 9 })
  }

  // 5 个黑色箭头（指示染色体畸变/断裂）
  let arrow(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 2.4pt))
    draw.line(P(x2, y2), P(x2 - 4, y2 + 10), stroke: 2.4pt)
    draw.line(P(x2, y2), P(x2 + 6, y2 + 9), stroke: 2.4pt)
  }
  arrow(470, 500, 470, 452)
  arrow(392, 626, 392, 578)
  arrow(118, 574, 152, 574)
  arrow(180, 628, 214, 628)
  arrow(140, 642, 170, 636)
})
