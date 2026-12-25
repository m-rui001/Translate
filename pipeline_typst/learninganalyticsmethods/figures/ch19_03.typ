// 图 19.3：节点中以饼图显示可预测性的网络（pie = predictAll$errors$R2）
// 原图 736×487 px；节点外圈灰色扇形表示未被解释的方差，内圈白底黑边放置节点标签。
#import "/figures/ch1922_util.typ": *
#let W = 736
#let H = 487
#let u = 12.6cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 8.5pt, fill: INK)
#let GRAY = rgb("#d9d9d9")

// 带预测性饼图的节点：扇形从正上方顺时针扫过 frac（0–1）
#let PIENODE(P, u, x, y, r, frac, label, fs: 8.5pt) = {
  // 外圈灰色扇形（按小步长折线近似圆弧）
  let pts = ((x, y),)
  let n = 48
  for i in range(n + 1) {
    let ang = -90deg + frac * 360deg * (i / n)
    pts.push((x + r * calc.cos(ang), y + r * calc.sin(ang)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: GRAY, stroke: none, close: true)
  // 内圈白底黑边
  draw.circle(P(x, y), radius: 24 * u, fill: white, stroke: 1.1pt + INK)
  draw.circle(P(x, y), radius: r * u, fill: none, stroke: 1.1pt + INK)
  // 扇形两侧半径线
  for ang in (-90deg, -90deg + frac * 360deg) {
    draw.line(P(x + 24 * calc.cos(ang), y + 24 * calc.sin(ang)), P(x + r * calc.cos(ang), y + r * calc.sin(ang)), stroke: 1.1pt + INK)
  }
  draw.content(P(x, y), text(font: "Arial", size: fs, fill: INK, label), padding: 0pt)
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  let nodes = (
    "Relatedness": (368, 73),
    "Emotion": (83, 271),
    "Competence": (255, 307),
    "Autonomy": (466, 278),
    "SRL": (695, 378),
    "Motivation": (369, 433),
  )
  let edges = (
    ("Emotion", "Relatedness", 0.11),
    ("Relatedness", "Competence", 0.08),
    ("Relatedness", "Autonomy", 0.13),
    ("Emotion", "Competence", 0.32),
    ("Competence", "Autonomy", 0.31),
    ("Emotion", "Motivation", 0.15),
    ("Competence", "Motivation", 0.30),
    ("Autonomy", "Motivation", 0.29),
    ("Autonomy", "SRL", 0.14),
    ("Motivation", "SRL", 0.13),
  )
  // 先画边（节点半径 31）
  for e in edges {
    QEDGE(P, u, nodes.at(e.at(0)), nodes.at(e.at(1)), 31, e.at(2))
  }
  // 再画带饼图的节点；可预测性 R² 约为 0.35–0.55，此处按原图扇形比例 0.45–0.55 绘制
  let fracs = (0.50, 0.55, 0.45, 0.48, 0.42, 0.52)
  let i = 0
  for (name, xy) in nodes {
    PIENODE(P, u, xy.at(0), xy.at(1), 31, fracs.at(i), name, fs: 5.0pt)
    i += 1
  }
  T(P, 368, 22, "两国合并", size: 8.8pt)
})
