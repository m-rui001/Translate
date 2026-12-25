// =====================================================================
// 图 5.31 —— Gav Koshi 遗址的彩陶
// 原图：figures/fig_5.31.jpg（555×382）
// 说明：左列 3 组、右列 5 组陶片：每组左侧为彩陶残片照片（简化矢量色块），
//       右侧为器物剖面线图（口沿横线、中心线、粗黑器壁、以及交叉斜线 /
//       锯齿 / 菱形纹样带）。保留左下角 0–2 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 555
#let H = 382
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let tan1 = rgb("#d9a05e")
#let tan2 = rgb("#c98c4e")
#let tan3 = rgb("#e3b57a")

// 残片照片：不规则多边形，暖黄陶色，可带简单暗纹
#let photo-shard(pts, fill: tan1, pattern: "none") = {
  let pp = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp, close: true, fill: fill, stroke: (paint: rgb("#b07840"), thickness: 0.4pt))
  // 简单暗纹
  if pattern == "菱形" {
    let (x0, y0, x1, y1) = (pts.at(0), pts.at(1), pts.at(2), pts.at(3))
    let cx = (x0.at(0) + x1.at(0)) / 2
    let cy = (y0.at(1) + x1.at(1)) / 2
    for k in range(-2, 3) {
      draw.line(P(cx - 26 + k * 8, cy - 12), P(cx - 14 + k * 8, cy + 12), stroke: (paint: rgb("#a86a34"), thickness: 0.5pt))
      draw.line(P(cx - 26 + k * 8, cy + 12), P(cx - 14 + k * 8, cy - 12), stroke: (paint: rgb("#a86a34"), thickness: 0.5pt))
    }
  }
  // 高光
  draw.circle(P((pts.at(0).at(0) + pts.at(2).at(0)) / 2 - 8, (pts.at(0).at(1) + pts.at(2).at(1)) / 2 - 6), radius: 3.5 * u, fill: rgb("#f0c58e"), stroke: none)
}

// 交叉斜线纹样带：在矩形 [x0,x1]×[y0,y1] 内画菱形网格
#let crosshatch(x0, x1, y0, y1, step: 7) = {
  let n = int((x1 - x0 + (y1 - y0)) / step) + 1
  for k in range(-n, n + 1) {
    // 斜线 /
    let xa = x0 + k * step
    let p1 = (calc.max(x0, xa), y1)
    let p2 = (calc.min(x1, xa + (y1 - y0)), y0)
    if p2.at(0) > p1.at(0) {
      draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: ink, thickness: 0.55pt))
    }
    // 斜线 \
    let xb = x0 + k * step
    let q1 = (calc.max(x0, xb), y0)
    let q2 = (calc.min(x1, xb + (y1 - y0)), y1)
    if q2.at(0) > q1.at(0) {
      draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: (paint: ink, thickness: 0.55pt))
    }
  }
}

// 锯齿（Z 字）纹样带
#let zigzag(x0, x1, y0, y1, step: 8) = {
  let ymid = (y0 + y1) / 2
  let n = int((x1 - x0) / step)
  for k in range(2) {
    let yy = if k == 0 { y0 + (y1 - y0) * 0.25 } else { y0 + (y1 - y0) * 0.75 }
    let pts = ()
    for i in range(n * 2 + 1) {
      let xx = x0 + i * step / 2
      if xx > x1 { break }
      let yv = yy + (if calc.rem(i, 2) == 0 { -1 } else { 1 }) * (y1 - y0) * 0.25
      pts.push(P(xx, yv))
    }
    draw.line(..pts, stroke: (paint: ink, thickness: 0.6pt))
  }
}

// 菱形纹样带（连续小菱形）
#let diamond-band(x0, x1, y0, y1, step: 12) = {
  let ymid = (y0 + y1) / 2
  let n = int((x1 - x0) / step)
  for i in range(n) {
    let cx = x0 + (i + 0.5) * step
    let hw = step * 0.46
    let hh = (y1 - y0) * 0.44
    draw.line(P(cx - hw, ymid), P(cx, ymid - hh), P(cx + hw, ymid), P(cx, ymid + hh), close: true, stroke: (paint: ink, thickness: 0.55pt))
    draw.line(P(cx - hw * 0.5, ymid), P(cx, ymid - hh * 0.5), P(cx + hw * 0.5, ymid), P(cx, ymid + hh * 0.5), close: true, stroke: (paint: ink, thickness: 0.45pt))
  }
}

// 粗黑器壁弧条（剖面壁厚）
#let wallbar(x, y0, y1, bend: 8) = {
  draw.line(P(x, y0), P(x + bend * 0.6, (y0 + y1) / 2), P(x + bend * 0.9, y1), stroke: (paint: ink, thickness: 3.4pt, cap: "round", join: "round"))
}

// 口沿横线 + 中心竖线
#let guide(x0, x1, y, cx, ybot) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 0.45pt))
  draw.line(P(cx, y), P(cx, ybot), stroke: (paint: ink, thickness: 0.45pt))
}

// 一组右侧陶器剖面：口沿线、浅腹弧、纹样带、器壁、中心线
#let vessel-right(y, xl, xr, ybot, band-kind: "十字", band-h: 16, bowl: true) = {
  guide(xl, xr, y, xl + 78, y + 52)
  // 器腹弧线（左侧）
  if bowl {
    draw.line(P(xl, y), P(xl + 3, y + 20), P(xl + 12, y + 38), P(xl + 26, y + 48), stroke: (paint: ink, thickness: 0.55pt))
  }
  // 纹样带（紧贴口沿）
  if band-kind == "十字" {
    draw.rect(P(xl + 6, y + 2), P(xl + 44, y + 2 + band-h), fill: white, stroke: none)
    crosshatch(xl + 6, xl + 44, y + 2, y + 2 + band-h)
  } else if band-kind == "锯齿" {
    draw.rect(P(xl + 6, y + 2), P(xl + 40, y + 2 + band-h), fill: white, stroke: none)
    zigzag(xl + 6, xl + 40, y + 2, y + 2 + band-h)
  } else if band-kind == "菱形" {
    draw.rect(P(xl + 6, y + 2), P(xl + 70, y + 2 + band-h), fill: white, stroke: none)
    diamond-band(xl + 6, xl + 70, y + 2, y + 2 + band-h)
  } else if band-kind == "双" {
    draw.rect(P(xl + 6, y + 2), P(xl + 80, y + 2 + 12), fill: white, stroke: none)
    zigzag(xl + 6, xl + 80, y + 2, y + 14, step: 9)
    draw.rect(P(xl + 6, y + 20), P(xl + 80, y + 32), fill: white, stroke: none)
    zigzag(xl + 6, xl + 80, y + 20, y + 32, step: 9)
  }
  // 器壁粗条
  wallbar(xr - 8, y + 2, y + 48, bend: 8)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =============== 左列 ===============
  // 左上：残片照片 + 三角形交叉纹剖面
  photo-shard(((12, 12), (72, 10), (76, 70), (60, 122), (18, 118), (10, 60)), fill: tan1)
  guide(96, 268, 12, 160, 132)
  // 器腹轮廓
  draw.line(P(96, 12), P(98, 45), P(106, 78), P(120, 100), P(134, 112), stroke: (paint: ink, thickness: 0.55pt))
  // 右上三角形交叉纹
  draw.line(P(108, 12), P(108, 54), P(150, 12), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  crosshatch(108, 140, 12, 48, step: 6)
  wallbar(254, 14, 132, bend: 8)

  // 左中：小残片 + 锯齿纹剖面
  photo-shard(((4, 152), (30, 148), (32, 190), (10, 194), (2, 174)), fill: tan2)
  guide(48, 245, 150, 160, 200)
  draw.line(P(138, 150), P(146, 170), P(156, 180), P(166, 186), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(100, 150), P(104, 172), P(118, 190), P(134, 194), stroke: (paint: ink, thickness: 0.5pt))
  // 交叉/锯齿纹带
  zigzag(100, 138, 152, 176, step: 7)
  wallbar(252, 152, 204, bend: 6)

  // 左下：菱形纹样带（展开图）+ 带纹残片照片
  let bx0 = 66
  let bx1 = 148
  let by0 = 242
  let by1 = 288
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: (paint: ink, thickness: 0.5pt))
  diamond-band(bx0 + 2, bx1 - 2, by0 + 2, by1 - 2, step: 14)
  wallbar(158, 240, 288, bend: 6)
  photo-shard(((172, 252), (220, 242), (232, 280), (210, 296), (176, 292)), fill: tan2, pattern: "菱形")

  // 比例尺（左下）
  let sx = 108
  let sy = 330
  draw.line(P(sx, sy), P(sx + 48, sy), stroke: (paint: ink, thickness: 1.1pt))
  for i in range(5) {
    draw.line(P(sx + i * 12, sy - 3), P(sx + i * 12, sy + 3), stroke: (paint: ink, thickness: 0.7pt))
  }
  draw.content(P(sx - 4, sy - 9), text(size: 5.2pt)[0], anchor: "center")
  draw.content(P(sx + 24, sy - 9), text(size: 5.2pt)[1], anchor: "center")
  draw.content(P(sx + 50, sy - 9), text(size: 5.2pt)[2cm], anchor: "center")

  // =============== 右列 ===============
  // 1) 顶部：交叉纹带 + 弧腹
  photo-shard(((312, 14), (360, 8), (368, 30), (352, 52), (318, 50), (304, 30)), fill: tan3)
  guide(380, 540, 12, 466, 70)
  draw.line(P(380, 12), P(382, 34), P(394, 52), P(414, 62), stroke: (paint: ink, thickness: 0.55pt))
  draw.rect(P(384, 14), P(432, 32), fill: white, stroke: none)
  crosshatch(384, 432, 14, 32, step: 6)
  wallbar(530, 14, 66, bend: 10)

  // 2) 梯形残片 + 锯齿带
  photo-shard(((322, 108), (358, 96), (374, 126), (370, 152), (334, 158), (316, 136)), fill: tan2)
  guide(384, 538, 104, 470, 162)
  draw.line(P(384, 104), P(388, 130), P(404, 150), P(430, 160), stroke: (paint: ink, thickness: 0.55pt))
  draw.rect(P(388, 106), P(432, 124), fill: white, stroke: none)
  zigzag(388, 432, 106, 124, step: 7)
  wallbar(532, 106, 160, bend: 8)

  // 3) 大残片 + 菱形纹
  photo-shard(((306, 200), (352, 186), (388, 204), (392, 234), (364, 256), (320, 250), (302, 226)), fill: tan1)
  guide(390, 536, 190, 468, 246)
  draw.line(P(390, 190), P(392, 214), P(402, 232), P(418, 244), stroke: (paint: ink, thickness: 0.55pt))
  draw.rect(P(394, 192), P(470, 222), fill: white, stroke: none)
  crosshatch(394, 470, 192, 222, step: 9)
  wallbar(530, 192, 250, bend: 8)

  // 4) 小残片 + 交叉带
  photo-shard(((336, 292), (366, 288), (372, 322), (352, 336), (332, 322)), fill: tan2)
  guide(390, 536, 284, 468, 338)
  draw.line(P(390, 284), P(392, 306), P(402, 322), P(416, 332), stroke: (paint: ink, thickness: 0.55pt))
  draw.rect(P(392, 286), P(428, 304), fill: white, stroke: none)
  crosshatch(392, 428, 286, 304, step: 6)
  wallbar(530, 286, 334, bend: 8)

  // 5) 底部大残片 + 两排锯齿纹带
  photo-shard(((300, 366), (342, 352), (388, 360), (400, 392), (378, 414), (330, 410), (298, 392)), fill: tan3)
  guide(392, 540, 348, 470, 420)
  draw.line(P(392, 348), P(394, 376), P(404, 398), P(422, 414), stroke: (paint: ink, thickness: 0.55pt))
  draw.rect(P(396, 350), P(470, 366), fill: white, stroke: none)
  zigzag(396, 470, 350, 366, step: 8)
  draw.rect(P(396, 374), P(470, 390), fill: white, stroke: none)
  zigzag(396, 470, 374, 390, step: 8)
  wallbar(532, 350, 416, bend: 10)
})
