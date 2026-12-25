// 图 2.23 —— 树拓扑与等位基因计数：分支下方的样本数决定突变频率
// 原图 2634×1037（含正文的页面截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2634
#let H = 1090
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0403a")
  let bl = rgb("#3050d8")
  let o = rgb("#333333")
  let gr = rgb("#2fa548")
  let olive = rgb("#8a8a2a")
  let pur = rgb("#8e44ad")
  txt(10, 60, "A. 带突变的树", size: 13pt, anchor: "west")
  txt(1000, 60, "B. 单倍型", size: 13pt, anchor: "west")
  // 上树（略小）
  let leaf(x, y, lab) = { circle(x, y, 5, stroke: st(rd, 2pt)); txt(x, y + 22, lab, size: 8pt, fill: rd) }
  let lx = (250, 350, 450, 550, 700, 780)
  for (i, x) in lx.enumerate() { leaf(x, 600, ("A", "B", "C", "D", "E", "F").at(i)) }
  ln((250, 592), (250, 450), stroke: st(rd, 2pt)); ln((350, 592), (350, 450), stroke: st(rd, 2pt)); ln((250, 450), (350, 450), stroke: st(rd, 2pt))
  ln((300, 450), (300, 390), stroke: st(rd, 2pt)); ln((300, 390), (510, 390), stroke: st(rd, 2pt))
  ln((450, 592), (450, 540), stroke: st(rd, 2pt)); ln((550, 592), (550, 540), stroke: st(rd, 2pt)); ln((450, 540), (550, 540), stroke: st(rd, 2pt))
  ln((500, 540), (500, 390), stroke: st(rd, 2pt)); ln((500, 390), (500, 290), stroke: st(rd, 2pt)); ln((510, 290), (300, 290), stroke: st(rd, 2pt))
  ln((300, 290), (300, 180), stroke: st(rd, 2pt))
  ln((700, 592), (700, 540), stroke: st(rd, 2pt)); ln((780, 592), (780, 540), stroke: st(rd, 2pt)); ln((700, 540), (780, 540), stroke: st(rd, 2pt))
  ln((740, 540), (740, 180), stroke: st(rd, 2pt)); ln((740, 180), (1020, 180), stroke: st(rd, 2pt)); ln((1020, 180), (1020, 540), stroke: st(rd, 2pt))
  ln((300, 180), (1020, 180), stroke: st(rd, 2pt))
  let mut(x, y, n) = { circle(x, y, 7, fill: bl); txt(x + 20, y, str(n), size: 8pt, fill: bl) }
  mut(300, 340, 1); mut(300, 230, 2); mut(410, 340, 3); mut(570, 470, 4); mut(1020, 320, 5); mut(1020, 490, 6); mut(800, 560, 7)
  arr((1120, 350), (1310, 350), col: o, t: 2pt, scale: 0.7)
  // 单倍型
  for (i, lab) in ("A", "B", "C", "D", "E", "F").enumerate() {
    let y = 150 + i * 70
    txt(1220, y, lab, size: 8pt, fill: rd)
    ln((1280, y), (1660, y), stroke: st(o, 2.4pt))
  }
  let dotm(x, y) = circle(x, y, 6, fill: bl)
  dotm(1340, 150); dotm(1520, 150); dotm(1430, 150)
  dotm(1340, 220); dotm(1520, 220)
  dotm(1340, 290); dotm(1520, 290); dotm(1600, 290)
  dotm(1340, 360); dotm(1520, 360); dotm(1600, 360)
  dotm(1300, 430); dotm(1580, 430)
  dotm(1300, 500); dotm(1510, 500); dotm(1570, 500)
  // 正文
  let body = "树、分支与衍生等位基因频率：若某分支上方有 j 个样本，\n则该分支上的任一突变恰好在样本中出现 j 次。下图给出两个示例："
  txt(8, 590, body, size: 7.4pt, anchor: "north-west")
  // 下方两棵树（彩色分支）
  txt(1260, 755, "各分支下方的", size: 8.5pt)
  txt(1260, 790, "样本数", size: 8.5pt)
  let tree(x0, cols) = {
    // cols: 各分支颜色 (8 条分支)
    let c = cols
    // 叶
    for j in range(7) { circle(x0 + j * 55, 1000, 8, stroke: st(rd, 2.4pt)) }
    // 树结构简化为 4 对标号分支
    ln((x0 + 165, 992), (x0 + 165, 850), stroke: st(c.at(5), 3.4pt))
    ln((x0 + 220, 992), (x0 + 220, 930), stroke: st(c.at(0), 3.4pt)); ln((x0 + 248, 992), (x0 + 248, 930), stroke: st(c.at(0), 3.4pt))
    ln((x0 + 275, 992), (x0 + 275, 820), stroke: st(c.at(2), 3.4pt)); ln((x0 + 330, 992), (x0 + 330, 820), stroke: st(c.at(2), 3.4pt))
    ln((x0 + 55, 992), (x0 + 55, 850), stroke: st(c.at(6), 3.4pt))
  }
  tree(560, (o, o, o, o, o, bl, gr, gr))
  tree(1420, (o, o, o, o, o, bl, gr, gr))
  // 顶部横线
  ln((640, 760), (1010, 760), stroke: st(o, 3pt))
  ln((640, 760), (640, 900), stroke: st(bl, 3pt)); ln((1010, 760), (1010, 900), stroke: st(bl, 3pt))
  ln((1560, 760), (1880, 760), stroke: st(o, 3pt))
  // 分支下方数量圈
  let cnum(x, y, n, col) = { circle(x, y, 26, stroke: st(col, 2.4pt)); txt(x, y, str(n), size: 12pt, fill: col) }
  cnum(1010, 820, 4, olive)
  cnum(1410, 820, 5, olive)
  cnum(1130, 900, 3, pur)
  cnum(1040, 950, 2, bl)
  cnum(940, 1000, 1, gr)
  // 弧线
  curve(((640, 860), (850, 870), (1010, 830)), stroke: st(olive, 2pt))
  curve(((1200, 900), (1350, 880), (1530, 850)), stroke: st(pur, 2pt))
  txt(8, 1048, "上图标为绿色的分支尤其值得关注，因为……", size: 13pt, anchor: "west")
})
