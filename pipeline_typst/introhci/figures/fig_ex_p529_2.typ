// ============================================================
// 练习题图（p529 第 2 题）—— 手部视觉反馈偏移 Rv 随深度 D 的变化曲线
// 横轴 D（0–76），纵轴 Rv（0–300）；绿色曲线近似线性上升后变陡，
// 橙色竖线标出临界深度 D ≈ 55。顶部残留的上一段正文行与底部横线一并保留。
// 原图：figures/fig_ex_p529_2.png（792×626 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 792
#let H = 626
#let wcm = 14
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#66c2a5")
#let orange = rgb("#fc8d62")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 15pt)

// 从原图逐点量取的绿色曲线采样点（像素坐标）
#let curve = (
  (158, 481.5), (178, 478.5), (198, 474.5), (218, 472.5), (238, 469.5),
  (258, 466.5), (278, 463.0), (298, 460.0), (318, 456.5), (338, 453.5),
  (358, 450.5), (378, 447.5), (398, 444.5), (418, 441.0), (438, 438.0),
  (458, 434.5), (478, 431.5), (498, 428.5), (518, 425.5), (538, 421.5),
  (558, 418.5), (578, 414.5), (598, 411.0), (618, 406.5), (638, 402.5),
  (658, 397.0), (678, 390.5), (698, 378.5), (706, 373.0), (718, 363.0),
  (730, 352.5), (742, 341.5), (754, 329.5), (766, 316.5), (778, 303.5),
  (791, 288.0),
)

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部被裁切的上一行正文（仅露出字母下半截） ----------
  draw.content(P(-2, -25), anchor: "north-west",
    text(size: 15pt, fill: ink)[tion linear to nonlinear.])

  // ---------- 坐标轴 ----------
  let axis-st = (paint: ink, thickness: 1.1pt)
  draw.line(P(144, 481.5), P(792, 481.5), stroke: axis-st)   // 横轴
  draw.line(P(156.5, 43), P(156.5, 538), stroke: axis-st)   // 纵轴

  // 横轴刻度（自原图量取）
  for x in (197, 230, 263, 297, 330, 363, 396, 429, 462, 495, 528,
            561, 594, 627, 660, 693, 727, 760) {
    draw.line(P(x, 481.5), P(x, 476.5), stroke: (paint: ink, thickness: 1.0pt))
  }
  // 纵轴刻度：小刻度每 10 单位（13.44 px），长刻度每 50 单位
  for k in range(0, 30) {
    let y = 81.5 + k * 13.44
    let long = calc.rem(k, 5) == 0
    draw.line(P(156.5, y), P(if long { 166 } else { 159.5 }, y),
      stroke: (paint: ink, thickness: if long { 1.1pt } else { 0.9pt }))
  }

  // ---------- 刻度数值 ----------
  for (y, s) in ((81.5, "300"), (149.5, "250"), (216.5, "200"),
                 (283.5, "150"), (351.5, "100"), (418.5, "50")) {
    draw.content(P(146, y), anchor: "east", text(size: 15pt, fill: ink, s))
  }
  for (x, s) in ((326, "20"), (496, "40"), (663, "60")) {
    draw.content(P(x, 508.5), anchor: "center", text(size: 15pt, fill: ink, s))
  }

  // ---------- 轴标题 ----------
  draw.content(P(540, 556), anchor: "center",
    text(size: 15pt, style: "italic", fill: ink)[D])
  draw.content(P(52, 290), anchor: "center",
    text(size: 15pt, style: "italic", fill: ink, rotate(-90deg, reflow: true)[Rv]))

  // ---------- 绿色曲线 ----------
  draw.line(..curve.map(((x, y)) => P(x, y)), stroke: (paint: green, thickness: 1.7pt))

  // ---------- 橙色临界竖线（D ≈ 55） ----------
  draw.line(P(619.5, 80), P(619.5, 497), stroke: (paint: orange, thickness: 1.4pt))

  // ---------- 底部页面横线（原图残留） ----------
  draw.line(P(140, 604.5), P(792, 604.5), stroke: (paint: rgb("#3a3a3a"), thickness: 0.8pt))
}, length: 1cm)
