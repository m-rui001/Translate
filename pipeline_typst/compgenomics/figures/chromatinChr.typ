// 染色质包装层次示意：DNA 双螺旋 → 核小体 → 染色质纤维 → 延伸染色体环 → 紧凑染色体。原图 720×498。
#set page(width: 13cm, height: 8.992cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 13.0 / 720
#let rnd(i, k) = calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let P(x, y) = (x * u, -y * u)

// 核小体：橙色圆 + 缠绕的黑色 DNA 线
#let nucleosome(cx, cy, r: 23) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f0a060"), stroke: 1.0pt + rgb("#c07030"))
  draw.line(P(cx - r, cy - 6), P(cx - r * 0.4, cy - 12), P(cx + r * 0.4, cy - 4), P(cx + r, cy - 8), stroke: 2.2pt + black)
  draw.line(P(cx - r, cy + 8), P(cx - r * 0.3, cy + 2), P(cx + r * 0.4, cy + 10), P(cx + r, cy + 5), stroke: 2.2pt + black)
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(720, 498), fill: white, stroke: none)
  // 左侧五段说明文字
  let labels = (
    (20, "双螺旋形式的", "DNA"),
    (128, "DNA 缠绕", "组蛋白形成核小体"),
    (238, "染色质纤维由", "紧密堆积的核小体组成"),
    (322, "伸展状态的染色体，", "带有染色质环"),
    (430, "紧凑状态的染色体", "（细胞分裂前），由紧密", "堆积的染色质环组成。"),
  )
  for item in labels {
    draw.content(P(10, item.at(0)), text(size: 7.4pt)[#item.at(1)], anchor: "west")
    draw.content(P(10, item.at(0) + 20), text(size: 7.4pt)[#item.at(2)], anchor: "west")
    if item.len() == 4 {
      draw.content(P(10, item.at(0) + 40), text(size: 7.4pt)[#item.at(3)], anchor: "west")
    }
  }
  // 1. DNA 双螺旋（蓝/青）
  let x0 = 230
  let x1 = 500
  let yc = 72
  let n = 90
  // 两条螺旋线
  for k in range(2) {
    let pts = range(n + 1).map(i => {
      let x = x0 + (x1 - x0) * i / n
      let amp = 9
      P(x, yc + (if k == 0 { 1 } else { -1 }) * amp * calc.sin(i / n * 10 * 2 * calc.pi))
    })
    draw.line(..pts, stroke: 3.2pt + (if k == 0 { rgb("#20a0d8") } else { rgb("#1a3fa0") }))
  }
  // 碱基对短横线
  for k in range(20) {
    let x = x0 + (x1 - x0) * (k + 0.5) / 20
    let s = calc.sin((k + 0.5) / 20 * 10 * 2 * calc.pi)
    draw.line(P(x, yc - 9 * s), P(x, yc + 9 * s), stroke: 2.6pt + (if calc.rem(k, 2) == 0 { rgb("#20a0d8") } else { rgb("#1a3fa0") }))
  }
  // 顶部碱基序列标签
  draw.line(P(372, 46), P(360, 58), P(460, 58), P(448, 46), stroke: 0.8pt + rgb("#555555"))
  draw.content(P(410, 36), text(size: 9pt, fill: rgb("#1a3fa0"))[AGTCCT], anchor: "center")
  draw.content(P(410, 82), text(size: 9pt, fill: rgb("#1a3fa0"))[TCAGGA], anchor: "center")
  // 2. 核小体串（3 个）
  draw.line(P(220, 150), P(540, 150), stroke: 3.0pt + black)
  nucleosome(310, 150)
  nucleosome(390, 150)
  nucleosome(470, 150)
  // 括号连接线
  draw.line(P(330, 190), P(360, 202), P(440, 202), P(470, 190), stroke: 0.9pt + rgb("#666666"))
  // 3. 染色质纤维（两排紧密核小体）
  draw.line(P(260, 262), P(520, 262), stroke: 3.0pt + black)
  // 第一排
  for (x, y) in ((290, 248), (330, 248), (370, 248), (410, 248), (450, 248), (490, 248)) {
    nucleosome(x, y, r: 20)
  }
  // 第二排（交错）
  for (x, y) in ((310, 284), (350, 284), (390, 284), (430, 284), (470, 284)) {
    nucleosome(x, y, r: 20)
  }
  // 4. 延伸染色质环（橙色虚线螺旋）
  let loop = range(140).map(i => {
    let x = 270 + i * 1.55
    let y = 378 + 20 * calc.sin(i / 140 * 14 * 2 * calc.pi)
    P(x, y)
  })
  draw.line(..loop, stroke: (paint: rgb("#e88840"), thickness: 3.0pt, dash: "dotted"))
  // 5. 紧凑染色体（X 形褐色涂抹）
  for k in range(2) {
    let sgn = if k == 0 { 1 } else { -1 }
    let pts = range(60).map(i => {
      let t = i / 59
      let x = 300 + t * 170 + (rnd(i + k * 50, 1) - 0.5) * 16
      let y = 462 + sgn * (t - 0.5) * 52 + (rnd(i + k * 50, 2) - 0.5) * 16
      P(x, y)
    })
    draw.line(..pts, stroke: 2.6pt + rgb("#a86a30"))
  }
})
