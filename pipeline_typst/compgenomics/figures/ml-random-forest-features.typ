// 随机森林特征筛选示意：3 棵决策树投票/汇总得到特征重要性。原图 869×529。
#set page(width: 13.5cm, height: 8.219cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 13.5 / 869
#let P(x, y) = (x * u, -y * u)

// 一棵简化树：圆节点 + 分支
#let small-tree(cx, top, label) = {
  draw.content(P(cx, top - 14), text(size: 7.0pt)[#label], anchor: "center")
  let root = (cx, top + 16)
  let a = (cx - 46, top + 78)
  let b = (cx + 46, top + 78)
  let a1 = (cx - 74, top + 136)
  let a2 = (cx - 18, top + 136)
  let b1 = (cx + 18, top + 136)
  let b2 = (cx + 74, top + 136)
  for (p, q) in ((root, a), (root, b), (a, a1), (a, a2), (b, b1), (b, b2)) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: 2pt + rgb("#333333"))
  }
  for p in (root, a, b, a1, a2, b1, b2) {
    draw.circle(P(p.at(0), p.at(1)), radius: 10 * u, fill: rgb("#a8d0f0"), stroke: 1.6pt + rgb("#336699"))
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(869, 529), fill: white, stroke: none)
  // 三棵树放在三个圆角框内
  for (i, cx) in (150, 434, 718).enumerate() {
    draw.rect(P(cx - 110, 40), P(cx + 110, 330), fill: rgb("#f7f7ff"), stroke: 2pt + rgb("#555555"), radius: 8pt)
    small-tree(cx, 80, "Tree " + str(i + 1))
  }
  // 汇总箭头指向下方结果框
  for cx in (150, 434, 718) {
    draw.line(P(cx, 330), P(434, 390), stroke: 2pt + rgb("#555555"), mark: (end: "stealth", size: 3.5pt))
  }
  draw.rect(P(250, 390), P(620, 500), fill: rgb("#e8f4e8"), stroke: 2pt + rgb("#3a7a3a"), radius: 6pt)
  draw.content(P(435, 426), text(size: 7.9pt, weight: "bold")[特征重要性], anchor: "center")
  draw.content(P(435, 464), text(size: 6.6pt)[OOB 置换 / 基尼], anchor: "center")
})
