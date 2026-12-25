// ============================================================
// 图 8.17：含大量小体的原虫包囊涂片显微照片示意
// 原图 8.17.jpg（504×338）：淡蓝紫背景，中央一圆形包囊（直径约
// 175 px），囊壁浅染，内部充满洋红/紫色颗粒；周围散在宿主细胞核；
// 右下角比例尺 10 µm。
// 照片类图像，以矢量形状作示意近似。
// ============================================================
#set page(width: 504pt, height: 338pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt, rot: 0deg) = {
  let a = rot.rad()
  let pts = ()
  for i in range(26) {
    let t = i / 26 * 2 * calc.pi
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts += (P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas(length: 1pt, {
  // 淡蓝紫背景
  draw.rect(P(0, 0), P(504, 338), fill: rgb(214, 218, 242), stroke: none)
  // 背景中淡色的组织/黏液条带与亮斑
  let patches = (
    (60, 40, 70, 30, rgb(228, 232, 246)), (160, 100, 60, 40, rgb(224, 222, 244)),
    (80, 160, 70, 45, rgb(226, 226, 244)), (200, 280, 80, 40, rgb(222, 224, 242)),
    (400, 200, 80, 60, rgb(226, 226, 246)), (450, 300, 55, 30, rgb(220, 224, 244)),
    (40, 300, 60, 30, rgb(224, 226, 246)), (350, 60, 70, 40, rgb(228, 226, 244)),
    (270, 40, 60, 30, rgb(222, 224, 244)),
  )
  for b in patches {
    oval(b.at(0), b.at(1), b.at(2), b.at(3), color.mix((b.at(4), 55%), (rgb(214, 218, 242), 45%)))
  }
  // 淡紫红色黏液细丝（背景纹理）
  let wisps = (
    ((20, 130), (50, 120), (84, 124), (120, 140)),
    ((30, 220), (70, 214), (110, 226), (150, 240)),
    ((360, 10), (400, 20), (440, 40), (480, 60)),
    ((380, 300), (420, 290), (460, 296), (496, 310)),
    ((150, 8), (190, 18), (230, 16), (270, 24)),
  )
  for w in wisps {
    let q = ()
    for p in w { q += (P(p.at(0), p.at(1)),) }
    draw.catmull(..q, stroke: (paint: rgb(206, 196, 228), thickness: 2.4pt, cap: "round"))
  }

  // ===== 周围宿主细胞核（紫蓝色） =====
  for c in ((368, 32, 16, 13), (392, 26, 13, 11), (412, 22, 11, 10), (486, 22, 14, 12),
    (498, 52, 10, 12), (10, 90, 16, 20), (10, 150, 9, 12), (78, 294, 15, 18),
    (500, 152, 12, 14), (462, 118, 9, 9), (356, 52, 8, 8)) {
    oval(c.at(0), c.at(1), c.at(2), c.at(3), rgb(118, 120, 170),
      stroke: 1.4pt + rgb(158, 160, 198), rot: 20deg)
    oval(c.at(0) - 3, c.at(1) - 3, c.at(2) * 0.45, c.at(3) * 0.45, rgb(84, 84, 136), rot: 20deg)
  }
  // 周围淡粉细胞质
  oval(380, 36, 34, 22, rgb(228, 206, 222))
  oval(488, 34, 22, 24, rgb(228, 206, 222))
  oval(80, 296, 26, 26, rgb(232, 212, 226))
  oval(152, 302, 13, 10, rgb(228, 228, 244), stroke: 1.2pt + rgb(206, 200, 228))
  oval(468, 126, 14, 10, rgb(226, 214, 234))

  // ===== 中央包囊 =====
  let cx = 258
  let cy = 168
  // 囊壁外周淡晕
  oval(cx, cy, 92, 90, rgb(232, 222, 242))
  // 囊壁（较厚、淡紫）与囊内
  oval(cx, cy, 86, 84, rgb(236, 214, 232), stroke: 3.2pt + rgb(206, 184, 220))
  oval(cx, cy, 78, 76, rgb(224, 196, 224))
  // 囊内较亮区域（中央偏右的淡染区）
  oval(cx + 18, cy - 6, 34, 28, rgb(232, 208, 230))
  // 内部大量洋红/紫色颗粒（按确定性圆周/伪随机分布）
  for i in range(110) {
    let fx = calc.rem(i * 0.6180339887 + 0.13, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.31, 1)
    let rr = 73 * calc.sqrt(calc.rem(i * 0.37 + 0.05, 1))
    let th = i * 2.399963
    let x = cx + rr * calc.cos(th) * 0.93
    let y = cy + rr * calc.sin(th) * 0.91
    let r = 2.0 + 3.4 * (0.5 + 0.5 * calc.sin(i * 1.9 + 0.7))
    let col = if calc.rem(i, 4) == 0 { rgb(122, 38, 126) } else if calc.rem(i, 4) == 1 { rgb(158, 56, 142) } else if calc.rem(i, 4) == 2 { rgb(184, 84, 160) } else { rgb(142, 48, 132) }
    draw.circle(P(x, y), radius: r, fill: col, stroke: none)
    if r > 3.2 {
      draw.circle(P(x - r * 0.3, y - r * 0.3), radius: r * 0.36, fill: color.lighten(col, 28%), stroke: none)
    }
  }
  // 囊内偏大的几个小体（带亮核）
  for d in ((228, 130, 6.5), (286, 150, 6.8), (248, 196, 7.0), (300, 196, 6.2),
    (212, 176, 6.4), (272, 112, 6.0), (236, 222, 6.0), (316, 144, 5.8),
    (194, 148, 6.2), (264, 236, 5.8), (330, 180, 5.6)) {
    draw.circle(P(d.at(0), d.at(1)), radius: d.at(2), fill: rgb(116, 34, 122), stroke: none)
    draw.circle(P(d.at(0) - 2, d.at(1) - 2), radius: d.at(2) * 0.34, fill: rgb(182, 104, 168), stroke: none)
  }

  // ===== 右下角比例尺：10 µm =====
  draw.line(P(430, 290), P(486, 290), stroke: 1.4pt + rgb(30, 30, 30))
  draw.line(P(430, 285), P(430, 295), stroke: 1.4pt + rgb(30, 30, 30))
  draw.line(P(486, 285), P(486, 295), stroke: 1.4pt + rgb(30, 30, 30))
  draw.content(P(458, 311), anchor: "center", text(size: 11.5pt, fill: rgb(30, 30, 30))[10 µm])
})
