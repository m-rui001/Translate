// =====================================================================
// 图 12.2 —— 决策树分类器（根节点与各叶节点百分比）
// 原图：figures/12.2.png（1433×983）
// 绿色节点表示多数类，红色节点表示少数类；叶节点给出各分支占比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 1433
#let H = 983
#let wcm = 16.6
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(28), lang: "zh", region: "cn")

#context canvas({
  bg()
  let dg = rgb("#2e8b2e")
  let rd = rgb("#c82020")
  let grn = rgb("#28c828")
  // 节点矩形 + 文字
  let node(x, y, w, h, label, fillc) = {
    rect(x - w / 2, y - h / 2, x + w / 2, y + h / 2, fill: fillc, c: rgb("#404040"), w: 2.4)
    txt(x, y, label, px: 28, c: white)
  }
  // 根节点
  node(716, 60, 190, 62, [100%], dg)
  // 第一层
  node(430, 250, 170, 56, [75%], rd)
  node(1010, 250, 170, 56, [25%], dg)
  line(((700, 90), (450, 222)), c: ink, w: 2.4)
  line(((730, 90), (995, 222)), c: ink, w: 2.4)
  txt(520, 150, [SubContractor.Count >= 14], px: 25)
  txt(930, 150, [SubContractor.Count < 14], px: 25)
  // 第二层内部节点
  node(250, 450, 150, 50, [50%], dg)
  node(610, 450, 150, 50, [25%], dg)
  node(860, 450, 150, 50, [18%], dg)
  node(1180, 450, 150, 50, [8%], dg)
  for (a, b) in (((430, 278), (270, 425)), ((430, 278), (595, 425)), ((1010, 278), (870, 425)), ((1010, 278), (1170, 425))) {
    line((a, b), c: ink, w: 2.2)
  }
  txt(330, 350, [BusinessUnit = ...], px: 23)
  txt(520, 350, [Route = ...], px: 23)
  txt(900, 350, [State = ...], px: 23)
  txt(1120, 350, [Region = ...], px: 23)
  // 叶节点（底部一行 15 个百分比框）
  let leaves = (13, 3, 3, 1, 8, 6, 4, 1, 2, 5, 1, 35, 1, 16)
  let palette = (dg, grn, grn, grn, grn, grn, dg, grn, dg, dg, dg, dg, grn, dg)
  let n = leaves.len()
  for i in range(n) {
    let lx = 70 + i * 95
    let ly = 750
    let col = if i == 11 { rgb("#56c556") } else if i == 0 { rgb("#2e8b2e") } else { rgb("#3fbf3f") }
    rect(lx - 34, ly - 46, lx + 34, ly + 46, fill: col, c: rgb("#404040"), w: 2.6)
    txt(lx, ly, str(leaves.at(i)) + "%", px: 26, c: white)
    // 自上层节点向下连线（从最近的内部节点）
    let parent = if i < 4 { 250 } else if i < 7 { 610 } else if i < 10 { 860 } else { 1180 }
    let py = if i < 4 { 475 } else if i < 7 { 475 } else if i < 10 { 475 } else { 475 }
    line(((parent, py), (lx, 704)), c: rgb("#606060"), w: 1.8)
  }
  // 分隔横线与叶节点条件小字
  line(((40, 640), (1390, 640)), c: rgb("#808080"), w: 1.6, dash: (2pt, 4pt))
  txt(716, 610, [叶节点：多数类为绿色，少数类为红色；数字为该叶节点样本占比（%）], px: 24)
})
