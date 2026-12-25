// =====================================================================
// 图 5.16 —— 彩陶碗器物实测图（上：器形与剖面；下：底部残片）
// 原图：figures/fig_5.16.jpg（356×382）
// 说明：左半为器物外轮廓线图，右半黑色填充为器壁剖面；
//       下方为器底残片图与 0–5 cm 比例尺。坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 356
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#141414")
#let ln = (paint: ink, thickness: 0.7pt)

// 三次贝塞尔采样：返回自 p0 至 p3 的 n+1 个点（用于闭合填充与平滑轮廓）
#let cubic(p0, p1, p2, p3, n: 24) = {
  let pts = ()
  for k in range(0, n + 1) {
    let t = k / n
    let a = (1 - t) * (1 - t) * (1 - t)
    let b = 3 * (1 - t) * (1 - t) * t
    let c = 3 * (1 - t) * t * t
    let d = t * t * t
    let x = a * p0.at(0) + b * p1.at(0) + c * p2.at(0) + d * p3.at(0)
    let y = a * p0.at(1) + b * p1.at(1) + c * p2.at(1) + d * p3.at(1)
    pts.push(P(x, y))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 上部：器物口径线与中线 ----------------
  draw.line(P(17, 4), P(306, 4), stroke: ln)
  draw.line(P(177, 4), P(177, 213), stroke: ln)

  // 器物左侧外轮廓（口沿 → 腹 → 底）
  let left1 = cubic((17, 4), (2, 30), (0, 95), (10, 140))
  let left2 = cubic((10, 140), (20, 175), (50, 198), (70, 213))
  draw.line(..left1, ..left2, stroke: ln)
  // 底部水平线
  draw.line(P(70, 213), P(177, 213), P(224, 213), stroke: ln)

  // ---------------- 器物右侧剖面（黑色填充） ----------------
  // 外壁：口沿 → 最大腹径 → 底部
  let out1 = cubic((306, 4), (338, 22), (355, 75), (350, 130))
  let out2 = cubic((350, 130), (344, 175), (300, 195), (286, 213))
  // 内壁：从底部向上至腹中部
  let in1 = cubic((286, 213), (272, 190), (255, 178), (233, 185))
  let inner = cubic((233, 185), (233, 195), (233, 205), (233, 213))
  // 外壁曲线点 + 内壁点 → 闭合黑色区域
  let outerpts = (out1 + out2).slice(1)
  let innerpts = (in1 + inner).slice(1)
  draw.line(..outerpts, ..innerpts, P(286, 213), close: true, fill: ink, stroke: none)
  // 局部细线（底部剖面左缘）
  draw.line(P(224, 195), P(233, 195), stroke: ln)

  // ---------------- 下部：器底残片 ----------------
  draw.line(P(20, 231), P(320, 231), stroke: ln)
  draw.line(P(177, 231), P(177, 340), stroke: ln)
  let low1 = cubic((20, 231), (6, 255), (5, 300), (37, 340))
  draw.line(..low1, stroke: ln)
  // 右侧残片剖面（窄黑条）
  let lo1 = cubic((322, 231), (332, 255), (342, 285), (338, 318))
  let lo2 = cubic((338, 318), (336, 330), (330, 342), (322, 348))
  let li1 = cubic((322, 348), (330, 330), (330, 310), (329, 290))
  let li2 = cubic((329, 290), (327, 265), (320, 248), (322, 231))
  draw.line(..(lo1 + lo2).slice(1), ..(li1 + li2).slice(1), close: true, fill: ink, stroke: none)

  // ---------------- 比例尺 ----------------
  let sx = 137
  let sy = 360
  let sw = 216 - 137
  for k in range(0, 5) {
    draw.rect(P(sx + k * sw / 5, sy), P(sx + (k + 1) * sw / 5, sy + 14),
      fill: if calc.rem(k, 2) == 0 { ink } else { white },
      stroke: (paint: ink, thickness: 0.5pt))
  }
  // 比例尺刻度与文字
  draw.content(P(sx, sy - 7), text(size: 8.2pt)[0], anchor: "center")
  draw.content(P(sx + sw, sy - 7), text(size: 8.2pt)[5 cm], anchor: "center")
  for k in range(1, 5) {
    draw.line(P(sx + k * sw / 5, sy), P(sx + k * sw / 5, sy + 14), stroke: (paint: ink, thickness: 0.4pt))
  }
})
