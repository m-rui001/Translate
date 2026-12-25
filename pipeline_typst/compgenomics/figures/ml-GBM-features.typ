// 梯度提升模型（GBM）特征筛选示意：决策树与变量重要性表（原图标题为 ml-GBM-features）。原图 800×631。
#set page(width: 13cm, height: 10.254cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 13.0 / 800
#let P(x, y) = (x * u, -y * u)

// 画一棵小型决策树（根节点、左右子节点、叶标签）
#let tree(cx, top, title) = {
  draw.content(P(cx, top - 20), text(size: 9.2pt, weight: "bold")[#title], anchor: "center")
  let root = (cx, top + 10)
  let l = (cx - 80, top + 90)
  let r = (cx + 80, top + 90)
  let l1 = (cx - 120, top + 170)
  let l2 = (cx - 40, top + 170)
  let r1 = (cx + 40, top + 170)
  let r2 = (cx + 120, top + 170)
  for (a, b) in ((root, l), (root, r), (l, l1), (l, l2), (r, r1), (r, r2)) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 2pt + rgb("#333333"))
  }
  for (p, s, col) in ((root, "根", rgb("#b8d8f0")), (l, "节点", rgb("#c8e8c8")), (r, "节点", rgb("#f0e0b0")), (l1, "叶", rgb("#f0c8c8")), (l2, "叶", rgb("#d0d0f0")), (r1, "叶", rgb("#d0f0e0")), (r2, "叶", rgb("#f0e8c8"))) {
    draw.rect(P(p.at(0) - 36, p.at(1) - 16), P(p.at(0) + 36, p.at(1) + 16), fill: col, stroke: 1.8pt + rgb("#444444"), radius: 3pt)
    draw.content(P(p.at(0), p.at(1)), text(size: 6.0pt)[#s], anchor: "center")
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(800, 631), fill: white, stroke: none)
  // 左侧：两棵决策树
  tree(190, 60, "树 1")
  tree(190, 330, "树 2")
  // 右侧：变量重要性表
  draw.rect(P(400, 56), P(770, 520), fill: white, stroke: 2pt + black)
  draw.rect(P(400, 56), P(770, 96), fill: rgb("#d8e8f4"), stroke: 2pt + black)
  draw.content(P(420, 68), text(size: 8.3pt, weight: "bold")[Variable], anchor: "west")
  draw.content(P(660, 68), text(size: 8.3pt, weight: "bold")[Importance], anchor: "west")
  let rows = (
    ("APC", "100.0"), ("KRAS", "62.0"), ("TP53", "61.0"), ("PIK3CA", "60.0"),
    ("SMAD4", "57.0"), ("FBXW7", "48.0"), ("BRAF", "46.0"), ("NRAS", "45.0"),
    ("EGFR", "42.0"), ("PTEN", "34.0"),
  )
  for (i, (gene, imp)) in rows.enumerate() {
    let yy = 96 + i * 42
    draw.line(P(400, yy), P(770, yy), stroke: 1.2pt + rgb("#bbbbbb"))
    draw.content(P(420, yy + 10), text(size: 7.4pt)[#gene], anchor: "west")
    draw.content(P(660, yy + 10), text(size: 7.4pt)[#imp], anchor: "west")
  }
  draw.line(P(640, 56), P(640, 520), stroke: 1.4pt + rgb("#999999"))
})
