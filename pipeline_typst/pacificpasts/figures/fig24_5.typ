// 图 24.5　“图 5 古代刺绣织物，秘鲁纳斯卡（大英博物馆）”（原图 948×705 px）
// 语义：连续菱形/回钩几何纹样（图版误标为“刺绣织物”，实为树皮布纹样）；
// 墨色以黑、斜线、竖线三种线型表示原图例中的 Red / Yellow / Blue 三色。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9.48cm, height: 7.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let W = 948
#let H = 705
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let ink = rgb(24, 24, 24)
#let paper = rgb(250, 250, 248)
#let st = (paint: ink, thickness: 0.7pt)

// 单个纹样单元：方形回钩黑带 + 斜向/竖向排线带
#let motif(cx, cy, flip: 1) = {
  // 主回钩（粗黑带，近似方螺旋）
  let k = flip
  draw.line(
    P(cx - 50 * k, cy - 38), P(cx + 36 * k, cy - 38), P(cx + 36 * k, cy + 28),
    P(cx - 20 * k, cy + 28), P(cx - 20 * k, cy - 8), P(cx + 8 * k, cy - 8),
    stroke: (paint: ink, thickness: 3.1pt),
  )
  // 反向外钩
  draw.line(
    P(cx + 46 * k, cy + 44), P(cx - 44 * k, cy + 44), P(cx - 44 * k, cy - 12),
    P(cx - 22 * k, cy - 12),
    stroke: (paint: ink, thickness: 2.5pt),
  )
  // 斜向排线带（Yellow）
  for j in range(0, 6) {
    let off = j * 6.5
    draw.line(
      P(cx - 74 * k + off, cy + 54), P(cx - 18 * k + off, cy - 2),
      stroke: (paint: ink, thickness: 1.1pt),
    )
  }
  // 竖向短排线带（Blue），位于单元左上角
  for j in range(0, 8) {
    let xx = cx - 78 * k + j * 6.5
    draw.line(P(xx, cy - 18), P(xx + 4, cy - 46), stroke: (paint: ink, thickness: 1.3pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: paper, stroke: none)

  // 五排交错纹样带（裁剪到图案区 y=0..620）
  for r in range(0, 5) {
    let cy = 62 + r * 118
    let start = if calc.rem(r, 2) == 0 { 105 } else { 12 }
    let flip = if calc.rem(r, 2) == 0 { 1 } else { -1 }
    for c in range(0, 6) {
      let cx = start + c * 165
      motif(cx, cy, flip: flip)
    }
  }

  // 顶/底部遮边（形成图案被裁切的边缘）
  draw.rect(P(0, 0), P(W, 4), fill: paper, stroke: none)
  for i in range(0, 57) {
    let x = 8 + i * 16.8
    let h = 14 + (if calc.rem(i, 2) == 0 { 18 } else { 0 })
    draw.line(P(x, 0), P(x, h), P(x + 9, h), stroke: (paint: ink, thickness: 1.6pt))
  }
  for i in range(0, 57) {
    let x = i * 16.8
    let h = 606 + (if calc.rem(i, 2) == 0 { 0 } else { 14 })
    draw.line(P(x, 620), P(x, h), P(x + 9, h), stroke: (paint: ink, thickness: 1.6pt))
  }
  draw.rect(P(0, 618), P(W, 628), fill: paper, stroke: none)
  // 底部粗横线
  draw.line(P(10, 635), P(970, 635), stroke: (paint: ink, thickness: 2.4pt))

  // 图例：三条色块与英文名称
  draw.rect(P(96, 662), P(158, 678), fill: ink, stroke: none)
  draw.content(P(178, 672), text(size: 7.2pt, fill: ink)[红], anchor: "west")
  draw.rect(P(382, 662), P(448, 678), fill: paper, stroke: st)
  for j in range(0, 9) {
    draw.line(P(384 + j * 8, 678), P(394 + j * 8, 662), stroke: (paint: ink, thickness: 1.4pt))
  }
  draw.content(P(470, 672), text(size: 7.2pt, fill: ink)[黄], anchor: "west")
  draw.rect(P(702, 662), P(762, 678), fill: paper, stroke: st)
  for j in range(0, 17) {
    draw.line(P(706 + j * 3.4, 678), P(710 + j * 3.4, 662), stroke: (paint: ink, thickness: 1.2pt))
  }
  draw.content(P(778, 672), text(size: 7.2pt, fill: ink)[蓝], anchor: "west")
})
