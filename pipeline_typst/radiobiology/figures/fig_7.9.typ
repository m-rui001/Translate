// =====================================================================
// 图 7.9 —— 中期染色体铺展（对照/正常参照）
// 原图：fig_7.9.png（615×675 px）
// 注：原图为显微照片，本图用矢量染色体（双染色单体 + 明暗带纹）
// 作示意近似重绘，保留 40+ 条染色体的分散布局。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 615
#let H = 675
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let chrom(cx, cy, ang, len, w: 8) = {
  for sx in (-1, 1) {
    let pts = ()
    for i in range(9) {
      let t = i / 8
      let bend = 5 * calc.sin(t * 3.14) * sx
      let x = sx * w * 0.5 + bend
      let y = (t - 0.5) * len
      let xr = x * calc.cos(ang) - y * calc.sin(ang)
      let yr = x * calc.sin(ang) + y * calc.cos(ang)
      pts.push(P(cx + xr, cy + yr))
    }
    draw.line(..pts, stroke: (paint: rgb("#1a1a1a"), thickness: 3.4pt, cap: "round"))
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
  draw.circle(P(cx, cy), radius: 2.6 * u, fill: rgb("#777777"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let specs = (
    (164, 92, 10deg, 26), (204, 78, 40deg, 16), (240, 82, 35deg, 22),
    (288, 78, 50deg, 44), (360, 52, 70deg, 40), (402, 74, 55deg, 22),
    (462, 98, 40deg, 16), (286, 138, -20deg, 24), (376, 156, 30deg, 12),
    (392, 174, -25deg, 12), (410, 200, 20deg, 18), (428, 184, 60deg, 16),
    (214, 204, 40deg, 44), (350, 194, 5deg, 22), (292, 208, -25deg, 30),
    (442, 170, 55deg, 24), (112, 250, 60deg, 34), (146, 258, 50deg, 36),
    (200, 252, 45deg, 16), (236, 222, 60deg, 34), (270, 286, 80deg, 26),
    (64, 316, 25deg, 16), (150, 314, -25deg, 24), (196, 316, 70deg, 24),
    (354, 284, 10deg, 40), (430, 346, 40deg, 20), (564, 364, -25deg, 28),
    (516, 328, 15deg, 14), (540, 388, -40deg, 36), (408, 394, -40deg, 36),
    (286, 398, 35deg, 16), (236, 410, 30deg, 16), (160, 432, 35deg, 40),
    (66, 456, -50deg, 20), (120, 464, 30deg, 24), (168, 520, -40deg, 32),
    (260, 470, 40deg, 18), (322, 466, 10deg, 26), (420, 486, -10deg, 36),
    (464, 494, 15deg, 34), (510, 492, -20deg, 20), (540, 512, 0deg, 24),
    (366, 538, 40deg, 16), (274, 560, 65deg, 42), (486, 566, 85deg, 40),
    (366, 586, 55deg, 34), (238, 604, 30deg, 30), (310, 616, -10deg, 34),
    (390, 628, 35deg, 38), (404, 610, 40deg, 26),
  )
  for (cx, cy, ang, len) in specs {
    chrom(cx, cy, ang, len, w: if len < 24 { 7 } else { 9 })
  }
})
