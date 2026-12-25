// =====================================================================
// 图 5.x —— 可用表达式分析的状态格（按 ⊇ 排序）（原图 ch5_lattice_avail.png，1005×564 px）
// 四个表达式 E = {a+b, a*b, y>a+b, a+1} 的幂集按 ⊇ 排序：
//   顶层 ∅，第二层 4 个单元素集合，第三层 6 个二元素集合，
//   第四层 4 个三元素集合，底层为全集。
// 边为覆盖关系（Hasse 图）；先画连线，再用白色底块盖住连线穿过的文字区域。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17.0
#let PW = 1005
#let PH = 564
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 节点：x 中心、y 中心、半宽、标签。先画白底再写标签，使连线自动止于文字边缘。
#let node(x, y, hw, body, sz: 8.5pt) = {
  draw.rect(P(x - hw - 4, y - 15), P(x + hw + 4, y + 15), fill: white, stroke: none)
  draw.content(P(x, y), text(size: sz, body), anchor: "center")
}

// 覆盖关系连线（Hasse 图边，无箭头）
#let edge(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1pt)

// 四个基本表达式（用于拼接集合记号）
#let e1 = $a+b$
#let e2 = $a ast b$
#let e3 = $y>a+b$
#let e4 = $a+1$

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 各层节点的中心坐标
  let top = (500, 15)
  let l1 = ((245, 153), (410, 153), (590, 153), (755, 153))
  let l2 = ((82, 278), (247, 278), (422, 278), (585, 278), (748, 278), (923, 278))
  let l3 = ((245, 405), (415, 405), (585, 405), (755, 405))
  let bot = (500, 530)

  // ---- 先画所有覆盖关系边 ----
  // 顶层 ∅ → 第二层（单元素集合）
  for n in l1 { edge(top, n) }
  // 第二层 → 第三层（二元素集合）
  for p in ((0, 0), (0, 1), (0, 2), (1, 0), (1, 3), (1, 4), (2, 1), (2, 3), (2, 5), (3, 2), (3, 4), (3, 5)) {
    edge(l1.at(p.at(0)), l2.at(p.at(1)))
  }
  // 第三层 → 第四层（三元素集合）
  for p in ((0, 0), (0, 1), (1, 0), (1, 2), (2, 1), (2, 2), (3, 0), (3, 3), (4, 1), (4, 3), (5, 2), (5, 3)) {
    edge(l2.at(p.at(0)), l3.at(p.at(1)))
  }
  // 第四层 → 底层（全集）
  for n in l3 { edge(n, bot) }

  // ---- 再写节点标签（白底盖住穿过文字的边）----
  node(500, 15, 8, $emptyset$)

  node(245, 153, 34, $ \{a+b\} $)
  node(410, 153, 40, $ \{a ast b\} $)
  node(590, 153, 66, $ \{y>a+b\} $)
  node(755, 153, 48, $ \{a+1\} $)

  node(82, 278, 58, $ \{a+b, a ast b\} $)
  node(247, 278, 62, $ \{a+b, y>a+b\} $)
  node(422, 278, 58, $ \{a+b, a+1\} $)
  node(585, 278, 62, $ \{a ast b, y>a+b\} $)
  node(748, 278, 58, $ \{a ast b, a+1\} $)
  node(923, 278, 62, $ \{y>a+b, a+1\} $)

  node(245, 405, 82, $ \{a+b, a ast b, y>a+b\} $, sz: 7.2pt)
  node(415, 405, 72, $ \{a+b, a ast b, a+1\} $, sz: 7.2pt)
  node(585, 405, 82, $ \{a+b, y>a+b, a+1\} $, sz: 7.2pt)
  node(755, 405, 82, $ \{a ast b, y>a+b, a+1\} $, sz: 7.2pt)

  node(500, 530, 106, $ \{a+b, a ast b, y>a+b, a+1\} $)
})
