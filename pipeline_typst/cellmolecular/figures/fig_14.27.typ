// =====================================================================
// 图 14.27 —— 反转录酶（RT）基因家族的有根系统发育树（CeTZ 手工重绘）
// 原图：fig_14.27.jpeg（1199×1890 px）
// 左侧：有根树与各基因/病毒名称；右侧：分类括号；底部：结论文字
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1199
#let H = 1890
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01A1A")
// 叶节点：名称、y、颜色（红=病毒）、连接到的节点 x
#let leaf-y(i) = 205 + i * 30.5
#let names = (
  ("RNA定向RNA聚合酶", 0, 330),
  ("酵母", 0, 280),
  ("人类", 0, 280),
  ("CRE1", 0, 280),
  ("SLAC", 0, 280),
  ("L1", 1, 390),
  ("R2", 0, 400),
  ("DRE", 0, 400),
  ("Tad", 0, 350),
  ("Jockey", 0, 350),
  ("R1", 0, 320),
  ("al1", 0, 320),
  ("al2", 0, 320),
  ("Mdo", 0, 340),
  ("Ec672", 0, 370),
  ("Mx65", 0, 370),
  ("Teq", 1, 390),
  ("17.6", 1, 390),
  ("吉普赛", 1, 390),
  ("Ty3", 0, 360),
  ("412", 0, 320),
  ("CaMV", 1, 400),
  ("CoYMV", 1, 400),
  ("Mag", 0, 240),
  ("DiRS", 0, 250),
  ("MMTV", 1, 390),
  ("IAP", 1, 390),
  ("RSV", 1, 390),
  ("HTLV", 1, 360),
  ("HIV", 1, 360),
  ("MLV", 1, 390),
  ("HFV", 1, 380),
  ("VHBV", 1, 380),
  ("HBV", 1, 300),
  ("HFV", 1, 320),
  ("Copia", 0, 390),
  ("173", 0, 390),
  ("Tnt1", 0, 360),
  ("Ty1", 0, 300),
)
// 右侧分类括号：(起始叶序号, 结束叶序号, 括号x, 标签, 标签x)
#let brackets = (
  (1, 2, 705, "端粒酶", 740),
  (3, 10, 690, "多聚腺苷酸\n逆转座子", 740),
  (11, 12, 715, "逆转座内含子", 760),
  (13, 13, 715, "逆转质粒", 760),
  (14, 15, 715, "反向转录序列", 760),
  (16, 20, 690, "吉普赛-Ty3\n亚组", 740),
  (21, 22, 690, "茎杆病毒属", 740),
  (25, 32, 690, "逆转录病毒", 740),
  (33, 34, 700, "肝DNA病毒", 750),
  (35, 38, 690, "Copia-Ty1亚群", 740),
)
#let draw-bracket(i0, i1, bx, label, lx) = {
  let y0 = leaf-y(i0)
  let y1 = leaf-y(i1)
  draw.line(P(640, y0), P(bx, y0), P(bx, y1), P(640, y1), stroke: 1.4pt)
  draw.line(P(bx, (y0 + y1) / 2), P(bx + 14, (y0 + y1) / 2), stroke: 1.4pt)
  let ls = label.split("\n")
  for (k, s) in ls.enumerate() {
    let yy = (y0 + y1) / 2 + (k - (ls.len() - 1) / 2) * 26
    draw.content(P(lx, yy), text(size: 9.5pt, weight: "bold", fill: ink, s), anchor: "west")
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(600, 45), text(size: 18pt, weight: "bold", style: "italic", fill: ink)[反向有根系统发育树], anchor: "center")
  draw.content(P(600, 110), text(size: 18pt, weight: "bold", style: "italic", fill: ink)[转录酶（RT）基因家族], anchor: "center")
  // 根与主干
  draw.line(P(130, 200), P(130, 1385), stroke: 1.6pt)
  draw.line(P(160, 205), P(130, 205), stroke: 1.6pt)
  draw.line(P(160, 1330), P(130, 1330), stroke: 1.6pt)
  draw.content(P(130, 1390), text(size: 11pt, weight: "bold", fill: ink)[根], anchor: "center")
  // 主干到各组的水平连接 + 叶连接
  for (i, rec) in names.enumerate() {
    let (name, isred, nx) = rec
    let y = leaf-y(i)
    let col = if isred == 1 { red } else { ink }
    // 叶名称
    draw.content(P(nx + 8, y), text(size: 10.5pt, weight: "bold", fill: col, name), anchor: "west")
  }
  // 各组内部分支：用竖线把 y 区间连到 nx
  // 第一组：telomerases
  draw.line(P(280, leaf-y(1)), P(280, leaf-y(2)), stroke: 1.6pt)
  draw.line(P(205, (leaf-y(1) + leaf-y(2)) / 2), P(280, (leaf-y(1) + leaf-y(2)) / 2), stroke: 1.6pt)
  draw.line(P(280, leaf-y(1)), P(300, leaf-y(1)), stroke: 1.6pt)
  draw.line(P(280, leaf-y(2)), P(300, leaf-y(2)), stroke: 1.6pt)
  // 其余叶从节点 x 画水平线到名称
  for (i, rec) in names.enumerate() {
    let (name, isred, nx) = rec
    let y = leaf-y(i)
    draw.line(P(nx, y), P(nx + 5, y), stroke: 1.6pt)
  }
  // 分组主节点（近似原图的分层连接）
  let group-spine(x, y0i, y1i, attachx: 130) = {
    let ya = leaf-y(y0i)
    let yb = leaf-y(y1i)
    draw.line(P(x, ya), P(x, yb), stroke: 1.6pt)
    draw.line(P(attachx, (ya + yb) / 2), P(x, (ya + yb) / 2), stroke: 1.6pt)
  }
  // poly(A) 组
  group-spine(280, 3, 10, attachx: 130)
  // 内部移位嵌套
  draw.line(P(330, leaf-y(4)), P(330, leaf-y(10)), stroke: 1.6pt)
  draw.line(P(280, leaf-y(4)), P(330, leaf-y(4)), stroke: 1.6pt)
  draw.line(P(360, leaf-y(5)), P(360, leaf-y(10)), stroke: 1.6pt)
  draw.line(P(330, leaf-y(5)), P(360, leaf-y(5)), stroke: 1.6pt)
  draw.line(P(400, leaf-y(6)), P(400, leaf-y(8)), stroke: 1.6pt)
  draw.line(P(360, leaf-y(7)), P(400, leaf-y(7)), stroke: 1.6pt)
  draw.line(P(350, leaf-y(8)), P(360, leaf-y(8)), stroke: 1.6pt)
  draw.line(P(350, leaf-y(9)), P(360, leaf-y(9)), stroke: 1.6pt)
  draw.line(P(320, leaf-y(10)), P(360, leaf-y(10)), stroke: 1.6pt)
  // retro-introns / plasmid / retrons
  group-spine(320, 11, 12, attachx: 130)
  draw.line(P(340, leaf-y(13)), P(130, leaf-y(13)), stroke: 1.6pt)
  group-spine(370, 14, 15, attachx: 130)
  // Gypsy-Ty3
  group-spine(240, 16, 20, attachx: 130)
  group-spine(320, 16, 20, attachx: 240)
  draw.line(P(390, leaf-y(16)), P(390, leaf-y(18)), stroke: 1.6pt)
  draw.line(P(360, leaf-y(19)), P(360, leaf-y(20)), stroke: 1.6pt)
  draw.line(P(320, leaf-y(19)), P(360, leaf-y(19)), stroke: 1.6pt)
  // Caulimoviruses
  group-spine(400, 21, 22, attachx: 130)
  // Mag / DiRS
  draw.line(P(240, leaf-y(23)), P(130, leaf-y(23)), stroke: 1.6pt)
  draw.line(P(250, leaf-y(24)), P(130, leaf-y(24)), stroke: 1.6pt)
  // Retroviruses
  group-spine(230, 25, 32, attachx: 130)
  draw.line(P(300, leaf-y(25)), P(300, leaf-y(32)), stroke: 1.6pt)
  draw.line(P(230, leaf-y(29)), P(300, leaf-y(29)), stroke: 1.6pt)
  draw.line(P(390, leaf-y(25)), P(390, leaf-y(27)), stroke: 1.6pt)
  draw.line(P(360, leaf-y(28)), P(360, leaf-y(29)), stroke: 1.6pt)
  draw.line(P(380, leaf-y(31)), P(380, leaf-y(32)), stroke: 1.6pt)
  // hepa-DNA viruses
  draw.line(P(300, leaf-y(33)), P(130, leaf-y(33)), stroke: 1.6pt)
  draw.line(P(320, leaf-y(34)), P(130, leaf-y(34)), stroke: 1.6pt)
  // Copia-Ty1
  group-spine(260, 35, 38, attachx: 130)
  group-spine(390, 35, 37, attachx: 260)
  draw.line(P(360, leaf-y(37)), P(360, leaf-y(38)), stroke: 1.6pt)
  // 红框（内源性逆转录病毒/逆转录转座子）
  for (i0, i1) in ((16, 18), (25, 27), (30, 30)) {
    let y0 = leaf-y(i0) - 12
    let y1 = leaf-y(i1) + 12
    draw.rect(P(548, y0), P(688, y1), stroke: stroke(paint: red, thickness: 1.8pt))
  }
  // 右侧分类括号
  for b in brackets {
    draw-bracket(b.at(0), b.at(1), b.at(2), b.at(3), b.at(4))
  }
  // 底部说明与结论
  draw.content(P(20, 1385), text(size: 11pt, weight: "bold", fill: ink)[病毒以红色显示。框选序列包括内源性], anchor: "west")
  draw.content(P(20, 1428), text(size: 11pt, weight: "bold", fill: ink)[逆转录病毒（ERV）。], anchor: "west")
  draw.content(P(20, 1475), text(size: 13pt, weight: "bold", fill: ink)[结论：], anchor: "west")
  draw.content(P(30, 1518), text(size: 11pt, weight: "bold", fill: ink)[•  逆转录酶和端粒酶序列具有共同的], anchor: "west")
  draw.content(P(55, 1561), text(size: 11pt, weight: "bold", fill: ink)[早在RNA出现之前就存在的共同祖先], anchor: "west")
  draw.content(P(55, 1604), text(size: 11pt, weight: "bold", fill: ink)[病毒。], anchor: "west")
  draw.content(P(30, 1647), text(size: 11pt, weight: "bold", fill: ink)[•  逆转录酶序列具有共同的祖先], anchor: "west")
  draw.content(P(55, 1690), text(size: 11pt, weight: "bold", fill: ink)[具有RNA转座子序列。], anchor: "west")
  draw.content(P(20, 1733), text(size: 11pt, weight: "bold", fill: ink)[因此……，], anchor: "west")
  draw.content(P(30, 1776), text(size: 11pt, weight: "bold", fill: ink)[•  RNA病毒（特别是L1和其他RNA逆转录病毒）必须], anchor: "west")
  draw.content(P(55, 1819), text(size: 11pt, weight: "bold", fill: ink)[在RNA指导的RNA进化后出现], anchor: "west")
  draw.content(P(55, 1862), text(size: 11pt, weight: "bold", fill: ink)[聚合酶。], anchor: "west")
})
