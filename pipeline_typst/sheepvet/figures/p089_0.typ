// =====================================================================
// p089_0 —— 公羊指数值的正态分布与分位（decile）划分示意
// 原图：p089_0.jpg（979×542）
// 内容：横轴 Index value 60–140，纵轴 Number of animals 0–160；
//       深红正态曲线；若干蓝色竖线标出第 7/6/5/4 分位；
//       右下角蓝色阴影为高于平均值两个标准差的 2% 尾部；
//       两枚绿色向上箭头指向 110 与 124 附近；两处文字注释与引线。
// 说明：曲线与网格位置按原图像素量取（y 轴 0 在 y=471，x 轴 60 在 x=59）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 979
#let H = 542
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

#let curve-col = rgb("#9e1b2c")
#let grid-blue = rgb("#5a9cd0")
#let arrow-green = rgb("#3fd42a")
#let shade-blue = rgb("#b8d6ea")

// 像素换算：index 60 → x=59，每 10 为 111px；animals 0 → y=471，每 40 为 107px
#let X(v) = 59 + (v - 60) * 11.1
#let Y(v) = 471 - v * 107 / 40

// 正态曲线采样（像素坐标，由原图深红像素追踪）
#let pts = (
  (60, 470), (80, 469), (100, 467.5), (120, 465.5), (140, 463), (160, 458),
  (180, 452.5), (200, 444.5), (220, 434), (240, 421), (260, 404), (280, 384),
  (300, 360), (320, 333), (340, 303), (360, 271.5), (380, 239), (400, 208),
  (420, 179), (440, 154), (460, 134.5), (480, 122), (500, 117), (520, 120),
  (540, 130), (560, 148), (580, 171), (600, 199.5), (620, 231), (640, 262.5),
  (660, 295), (680, 325), (700, 353), (720, 377), (740, 399), (760, 416),
  (780, 431), (800, 442), (820, 450), (840, 457), (860, 462), (880, 465),
  (900, 467), (920, 469), (940, 470),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 尾部 2% 阴影（先画，位于曲线下方） ----------------
  // 从 index≈124（x=750）到 x=890 的曲线下方面积
  let tail = pts.filter(p => p.at(0) >= 750)
  draw.line(
    ..tail.map(p => P(p.at(0), p.at(1))),
    P(890, 471), P(750, 471),
    close: true, fill: shade-blue, stroke: none,
  )

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(59, 471), P(945, 471), stroke: st(rgb("#666666"), 0.8pt))
  draw.line(P(44, 471), P(44, 43), stroke: st(rgb("#666666"), 0.8pt))
  // x 刻度：60–140 每 10
  for i in range(0, 9) {
    let v = 60 + i * 10
    let x = X(v)
    draw.line(P(x, 471), P(x, 479), stroke: st(rgb("#666666"), 0.8pt))
    txt(x, 493, str(v), size: 5.8pt)
  }
  // y 刻度：0–160 每 20
  for i in range(0, 9) {
    let v = i * 20
    let y = Y(v)
    draw.line(P(44, y), P(52, y), stroke: st(rgb("#666666"), 0.8pt))
    if v != 0 { txt(40, y, str(v), size: 5.8pt, anchor: "east") }
  }
  txt(40, 471, [0], size: 5.8pt, anchor: "east")
  // 轴标题
  txt(10, 250, [动物数量], size: 6.6pt, angle: -90deg)
  txt(520, 532, [指数值], size: 6.8pt)

  // ---------------- 蓝色分位竖线 ----------------
  let vl = (329, 387, 438, 503, 529, 569, 620, 674)
  for x in vl {
    draw.line(P(x, 471), P(x, 62), stroke: st(rgb("#7aa8cc"), 0.55pt))
  }
  // 分位标签
  txt(452, 393, [7th], size: 7.4pt)
  txt(490, 393, [6th], size: 7.4pt)
  txt(526, 393, [5th], size: 7.4pt)
  txt(560, 393, [4th], size: 7.4pt)

  // ---------------- 正态曲线 ----------------
  pl(pts, stroke: st(curve-col, 2.2pt))

  // ---------------- 绿色向上箭头（x≈637、770） ----------------
  for x in (632, 765) {
    draw.line(
      P(x, 514), P(x, 493), P(x - 11, 493), P(x, 475), P(x + 11, 493), P(x, 493),
      close: true, fill: arrow-green, stroke: st(rgb("#2a9a1a"), 0.9pt),
    )
  }

  // ---------------- 文字注释与引线 ----------------
  // 右上：第 5、6 分位接近平均值
  txt(605, 120, [处于第 5 和第 6 十分位的公羊], size: 6pt, anchor: "west")
  txt(605, 137, [接近平均值], size: 6pt, anchor: "west")
  draw.line(P(780, 142), P(490, 207), stroke: st(grid-blue, 0.8pt))
  draw.line(P(758, 149), P(517, 221), stroke: st(grid-blue, 0.8pt))
  draw.circle(P(490, 207), radius: 2 * u, fill: grid-blue, stroke: none)
  draw.circle(P(517, 221), radius: 2 * u, fill: grid-blue, stroke: none)

  // 右下：仅 2% 公羊高于平均值两个标准差
  txt(850, 390, [仅 2% 的公羊], size: 6pt)
  txt(850, 407, [比平均值高出两个], size: 6pt)
  txt(850, 424, [标准差以上], size: 6pt)
  draw.line(P(795, 430), P(818, 452), stroke: st(grid-blue, 0.8pt))
})
