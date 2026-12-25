// 图 2.16 —— 靶向放射性核素治疗常用 β⁻、α 和俄歇电子发射体的能量沉积与组织射程
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1100
#let H = 330
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", weight: "regular", fill: rgb("#1d1d1d")) = draw.content(P(x, y), anchor: anchor, text(size: size, weight: weight, fill: fill, s))
#let red = rgb("#c0392b")
#let blue = rgb("#2b4c8c")

// 双螺旋 DNA 简化图标
#let dna(cx, cy, w: 120, h: 92) = {
  for strand in (0, 1) {
    let pts = ()
    for i in range(41) {
      let t = i / 40
      let x = cx - w / 2 + w * t
      let ph = t * 4 * calc.pi
      let y = cy + (if strand == 0 { 1 } else { -1 }) * h / 2 * calc.sin(ph)
      pts.push(P(x, y))
    }
    draw.catmull(..pts, stroke: (paint: blue, thickness: 1.8pt))
  }
  // 碱基对横档
  for k in range(1, 20) {
    let t = k / 20
    let x = cx - w / 2 + w * t
    let ph = t * 4 * calc.pi
    let dy = h / 2 * calc.sin(ph)
    draw.line(P(x, cy - dy), P(x, cy + dy), stroke: (paint: rgb("#8fa6c8"), thickness: 0.8pt))
  }
}
// 细胞群图标
#let cells(cx, cy, col: rgb("#f5d6d6"), n: 6, r: 26) = {
  let pos = ((0, 0), (-1, 0.25), (1, 0.2), (-0.55, -0.75), (0.65, -0.72), (0.05, 0.95))
  for k in range(n) {
    let p = pos.at(k)
    draw.circle(P(cx + p.at(0) * r, cy + p.at(1) * r), radius: r * u * 1.05, fill: col.transparentize(35%), stroke: (paint: rgb("#b58a8a"), thickness: 0.9pt))
    draw.circle(P(cx + p.at(0) * r + 3, cy + p.at(1) * r), radius: r * u * 0.32, fill: rgb("#e8b4b4").transparentize(10%), stroke: none)
  }
}
// 外框与标题
#let frame(x, title) = {
  draw.rect(P(x + 12, 14), P(x + 348, 316), fill: rgb("#f8fafc"), stroke: (paint: rgb("#9fb4cc"), thickness: 1.1pt), radius: 0.08)
  T(x + 180, 38, title, size: 10.5pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (1) β⁻ 发射体 =================
  frame(20, [β⁻ 发射体])
  cells(92, 156, col: rgb("#f5d6d6"), n: 6, r: 27)
  // 衰变核素
  draw.circle(P(92, 156), radius: 6 * u, fill: rgb("#f5d33f"), stroke: 1pt + rgb("#222222"))
  dna(248, 156, w: 128, h: 88)
  // 长程、稀疏的电子径迹
  for k in range(9) {
    let x = 198 + k * 13
    let y = 112 + 26 * calc.sin(k * 1.1)
    draw.circle(P(x, y), radius: 2.1 * u, fill: red, stroke: none)
  }
  T(180, 262, [射程：1.8–10 mm], size: 9pt)
  T(180, 288, [LET：0.2 keV/µm], size: 9pt)

  // ================= (2) α 发射体 =================
  frame(378, [α 发射体])
  cells(448, 156, col: rgb("#f0e3f5"), n: 6, r: 27)
  draw.circle(P(448, 156), radius: 10 * u, fill: rgb("#c27a3a"), stroke: 1pt + rgb("#6b3d16"))
  dna(602, 156, w: 128, h: 88)
  // 短程、密集的 α 径迹
  draw.line(P(548, 190), P(626, 128), stroke: (paint: red, thickness: 2.4pt))
  for k in range(16) {
    let t = k / 15
    let x = 548 + t * 78
    let y = 190 - t * 62
    draw.circle(P(x + 6 * calc.sin(k * 2.1), y + 5 * calc.cos(k * 1.7)), radius: 2.0 * u, fill: red, stroke: none)
  }
  T(540, 262, [射程：40–100 µm], size: 9pt)
  T(540, 288, [LET：50–230 keV/µm], size: 9pt)

  // ================= (3) 俄歇电子发射体 =================
  frame(736, [俄歇电子发射体])
  draw.circle(P(806, 156), radius: 52 * u, fill: rgb("#eaf2fa").transparentize(20%), stroke: (paint: rgb("#8aa4c2"), thickness: 1.1pt))
  draw.circle(P(806, 156), radius: 20 * u, fill: rgb("#d6e4f2"), stroke: (paint: rgb("#8aa4c2"), thickness: 0.8pt))
  draw.circle(P(806, 156), radius: 5 * u, fill: red, stroke: none)
  dna(958, 156, w: 128, h: 88)
  // 极短程、局部密集的电离簇
  for k in range(15) {
    let a = k * 2 * calc.pi / 15
    let rr = 4 + calc.rem(k, 3) * 5
    draw.circle(P(930 + rr * calc.cos(a), 150 + rr * calc.sin(a)), radius: 1.8 * u, fill: red, stroke: none)
  }
  T(898, 262, "射程：<100 nm", size: 9pt)
  T(898, 288, [LET：4–26 keV/µm], size: 9pt)
})
