// 图 2.4：染色质重塑复合物的作用方式（滑动、重新定位、驱逐、解绕、二聚体弹出/交换）
#set page(width: 13cm, height: (13 * 988 / 1504) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1504
#let H = 988
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let grey = rgb("#8a8a8a")
#let blue = rgb("#2a9fd4")
#let blue-t = rgb("#1a6fa8")
#let red = rgb("#c44a4a")
#let drkred = rgb("#8f1d1d")
#let nuc-col = rgb("#cfcfcf")
#let nuc-dark = rgb("#909090")

// 核小体（倾斜圆柱示意）
#let nuc(x, y, fill-col: nuc-col, dark: nuc-dark) = {
  draw.circle(P(x, y), radius: (20 * u, 34 * u), fill: dark, stroke: 1.2pt + ink)
  draw.circle(P(x - 6, y), radius: (16 * u, 31 * u), fill: fill-col, stroke: 0.9pt + ink)
  draw.circle(P(x - 11, y), radius: (10 * u, 27 * u), fill: fill-col.lighten(35%), stroke: 0.7pt + rgb("#555555"))
}

// 波浪 DNA 线（穿过一排核小体）
#let dna-line(x1, x2, y) = {
  let pts = ()
  let n = 40
  for i in range(n + 1) {
    let x = x1 + (x2 - x1) * i / n
    pts.push(P(x, y + 8 * calc.sin(x / 28)))
  }
  draw.line(..pts, stroke: 2.2pt + ink)
}

// 一排核小体 + DNA
#let row(y, xs, variants: ()) = {
  dna-line(xs.first() - 45, xs.last() + 55, y)
  for x in xs {
    if x in variants {
      nuc(x, y, fill-col: rgb("#3fa535"), dark: rgb("#1e6f1a"))
    } else {
      nuc(x, y)
    }
  }
}

// 蓝色重塑复合物椭圆 + ATP/ADP 标注
#let remodeler(cx, cy) = {
  draw.circle(P(cx, cy), radius: (120 * u, 42 * u), fill: blue, stroke: 1.2pt + rgb("#16658e"))
  draw.content(P(cx, cy), text(size: 6.8pt, fill: white, weight: "bold", "重塑因子"), anchor: "center")
  draw.content(P(cx - 82, cy - 82), text(size: 6.8pt, fill: blue-t, weight: "bold", "ATP"), anchor: "center")
  draw.content(P(cx + 48, cy - 86), text(size: 6.8pt, fill: blue-t, weight: "bold", "ADP"), anchor: "center")
  // ATP → ADP 弧形箭头
  draw.bezier(P(cx - 78, cy - 62), P(cx + 28, cy - 62), P(cx - 45, cy - 12), P(cx + 5, cy - 18),
    stroke: (paint: blue-t, thickness: 1.8pt), mark: (end: "stealth", scale: 0.7, fill: blue-t))
}

// 灰色分支箭头
#let garrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: grey, thickness: 2pt), mark: (end: "stealth", scale: 0.9, fill: grey))
}

// 红色 TF（竖椭圆）
#let tf(x, y) = {
  draw.circle(P(x, y), radius: (21 * u, 42 * u), fill: rgb("#e8a4a4"), stroke: 1.2pt + drkred)
  draw.content(P(x, y), text(size: 6.8pt, fill: drkred, "TF"), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左侧：滑动（sliding） =====
  remodeler(385, 235)
  row(315, (170, 280, 390, 500, 610))
  draw.content(P(335, 415), text(size: 7.2pt, "滑动"), anchor: "center")
  draw.line(P(385, 470), P(385, 378), stroke: (paint: grey, thickness: 2pt), mark: (end: "stealth", scale: 0.9, fill: grey))

  // ===== 左下：核小体沉积（nucleosome deposition） =====
  remodeler(385, 590)
  row(690, (170, 280, 400, 520, 635))
  draw.content(P(345, 765), text(size: 7.2pt, "核小体沉积"), anchor: "center")

  // ===== 分支箭头（从左侧染色质指向五种命运） =====
  garrow(700, 315, 780, 150)
  garrow(700, 315, 780, 315)
  garrow(690, 330, 780, 510)
  garrow(685, 338, 780, 695)
  garrow(680, 348, 780, 890)

  // ===== 右侧五条通路 =====
  // 1. 重新定位（repositioning）
  row(132, (830, 895, 960, 1025), )
  draw.line(P(1045, 128), P(1130, 148), stroke: 4pt + drkred)
  tf(1070, 95)
  row(132, (1120, 1190))
  draw.content(P(1310, 115), text(size: 7.2pt, "重新定位"), anchor: "west")
  // TF 结合位点标注
  draw.line(P(1118, 168), P(1140, 155), stroke: (paint: drkred, thickness: 1.2pt), mark: (end: "stealth", scale: 0.5, fill: drkred))
  draw.content(P(1110, 198), text(size: 6.4pt, fill: drkred, "转录因子结合位点"), anchor: "center")

  // 2. 驱逐（eviction）
  row(315, (830, 895, 960))
  draw.line(P(980, 312), P(1060, 328), stroke: 4pt + drkred)
  tf(1008, 280)
  row(315, (1070, 1135, 1200))
  draw.content(P(1310, 315), text(size: 7.2pt, "驱逐"), anchor: "west")

  // 3. 解绕（unwrapping）
  row(520, (820, 885, 950, 1015, 1085, 1155))
  tf(1078, 468)
  draw.bezier(P(1030, 490), P(1075, 500), P(1035, 445), P(1065, 445), stroke: 3pt + ink)
  draw.bezier(P(1075, 500), P(1112, 495), P(1090, 470), P(1108, 442), stroke: 3pt + ink)
  draw.content(P(1310, 535), text(size: 7.2pt, "解卷"), anchor: "west")

  // 4. 二聚体弹出（dimer ejection）
  row(710, (820, 885, 950, 1015, 1085, 1155))
  nuc(942, 638)
  nuc(992, 638)
  draw.content(P(1310, 725), text(size: 7.2pt, "二聚体弹出"), anchor: "west")

  // 5. 二聚体交换（dimer exchange）：一个绿色变体核小体
  row(905, (820, 885, 945, 1010, 1085, 1155), variants: (945,))
  draw.content(P(945, 855), text(size: 6.4pt, fill: rgb("#2e8b28"), weight: "bold", "组蛋白变体"), anchor: "center")
  draw.content(P(1310, 920), text(size: 7.2pt, "二聚体交换"), anchor: "west")
})
