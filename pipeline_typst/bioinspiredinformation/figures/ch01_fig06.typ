// =====================================================================
//  图 ch01_fig06 —— (a) 网络类型的异质性-随机性-模块性三维空间
//  (b) 复杂度随空间/时间秩序变化的涌现自组织临界性示意
//  原图：figures/ch01_fig06.png（685×929），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 929, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 929 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cube-fill = rgb("#cfe8e8")
#let cube-edge = rgb("#8fb8b8")
#let nodec = rgb("#1f6f78")
#let gold = rgb("#c98a2e")
#let gray-node = rgb("#7a7a7a")
#let aura = rgb("#cfeeee")

// 随机小网络绘制：在给定包络内放置节点并按距离连边
#let net(nodes, edges, r: 2.2, col: nodec) = {
  for (i, j) in edges { ln(nodes.at(i), nodes.at(j), stroke: st(rgb("#3f6060"), 0.45pt)) }
  for p in nodes { circle(p.at(0), p.at(1), r, fill: col, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 929), fill: white, stroke: none)

  // ================= (a) 三维立方体空间 =================
  txt(22, 22, [(a)], size: 11pt)
  // 立方体三个可见面
  pl(((190, 132), (290, 196), (290, 386), (190, 310)), stroke: st(cube-edge, 0.8pt), fill: rgb("#dceeee"), close: true)
  pl(((290, 196), (468, 116), (468, 300), (290, 386)), stroke: st(cube-edge, 0.8pt), fill: cube-fill, close: true)
  pl(((190, 132), (378, 70), (468, 116), (290, 196)), stroke: st(cube-edge, 0.8pt), fill: rgb("#e6f4f4"), close: true)
  // 坐标轴
  arr((190, 310), (190, 130), col: rgb("#555555"), t: 0.9pt, scale: 0.45)
  arr((190, 310), (300, 400), col: rgb("#555555"), t: 0.9pt, scale: 0.45)
  arr((290, 386), (478, 306), col: rgb("#555555"), t: 0.9pt, scale: 0.45)
  txt(158, 210, [异质性], size: 9pt, angle: 90deg)
  txt(248, 362, [随机性], size: 9pt, angle: -32deg)
  txt(388, 372, [模块性], size: 9pt, angle: 20deg)

  // 立方体内部点（系统举例）
  let pts = (
    (222, 152, "语义网", (244, 128), "east"),
    (236, 172, "互联网", (250, 170), "west"),
    (226, 222, "软件图", (252, 206), "west"),
    (262, 224, "蛋白质组", (246, 232), "east"),
    (286, 190, "代谢图", (300, 180), "west"),
    (300, 208, "电子电路", (320, 212), "west"),
    (298, 250, "互利网", (320, 250), "west"),
    (304, 294, "食物网", (320, 290), "west"),
  )
  for (x, y, name, lp, side) in pts {
    circle(x, y, 5, fill: rgb("#8b8b8b"))
  }
  txt(244, 132, [语义网], size: 8pt)
  txt(292, 160, [互联网], size: 8pt)
  txt(242, 214, [软件], size: 8pt)
  txt(242, 226, [图], size: 8pt)
  txt(244, 236, [蛋白质组], size: 8pt)
  txt(320, 182, [代谢图], size: 8pt)
  txt(322, 206, [电子电路], size: 8pt)
  txt(318, 246, [互利], size: 8pt)
  txt(318, 258, [网], size: 8pt)
  txt(322, 286, [食物], size: 8pt)
  txt(322, 298, [网], size: 8pt)
  txt(392, 252, [皮层], size: 8pt)
  txt(392, 264, [映射], size: 8pt)
  txt(392, 276, [区域], size: 8pt)
  // 青色轨迹
  draw.catmull(
    P(210, 274), P(228, 280), P(260, 272), P(290, 256), P(330, 262), P(366, 242), P(396, 224), P(424, 210),
    stroke: st(rgb("#2a9da8"), 1.6pt, dash: "dashed"),
  )
  // "S" 与 "G" 端点
  circle(210, 274, 6, fill: rgb("#1f6f78"))
  txt(196, 250, ["S"], size: 11pt, weight: "bold")
  circle(430, 216, 8, fill: rgb("#c9a0b8"))
  txt(440, 246, ["G"], size: 11pt, weight: "bold")
  // 从 S 和 G 引出的黑色细实线（指向立方体外网络）——下方另行绘制
  ln((210, 280), (212, 312), stroke: st(ink, 0.5pt))
  ln((430, 220), (452, 234), stroke: st(ink, 0.5pt))

  // ---- 立方体周围各种网络形态 ----
  let nodes1 = ((92, 16), (116, 10), (138, 22), (150, 42), (132, 58), (108, 52), (88, 44), (120, 32),
    (102, 30), (144, 66), (118, 70), (160, 30), (72, 30), (80, 60))
  let e1 = ((0, 7), (1, 7), (2, 3), (2, 4), (3, 11), (4, 5), (5, 8), (6, 7), (0, 8), (1, 8), (2, 8), (4, 8), (5, 10),
    (7, 8), (3, 7), (6, 12), (9, 10), (12, 6), (13, 5), (11, 3))
  net(nodes1, e1, r: 2.8)
  txt(176, 24, [SF-like], size: 8pt)
  txt(176, 36, [网络], size: 8pt)
  // hierarchical modular（右上）
  let nodes2 = ((390, 16), (410, 24), (426, 22), (434, 40), (416, 46), (400, 44), (446, 50), (452, 64),
    (432, 66), (416, 62), (404, 60), (384, 34))
  let e2 = ((0, 1), (1, 2), (2, 3), (3, 4), (4, 0), (0, 2), (1, 4), (3, 5), (2, 5), (5, 6), (6, 7), (7, 8), (8, 9), (9, 10),
    (10, 5), (6, 8), (5, 9), (11, 0), (11, 1))
  net(nodes2, e2, r: 2.6)
  txt(482, 28, [层级], size: 8pt)
  txt(482, 40, [模块化], size: 8pt)
  // 左下：mesh 与 regular trees
  let mesh = ((58, 336), (74, 336), (90, 336), (106, 336), (58, 352), (74, 352), (90, 352), (106, 352),
    (58, 368), (74, 368), (90, 368), (106, 368), (58, 384), (74, 384), (90, 384), (106, 384))
  for p in mesh { circle(p.at(0), p.at(1), 2, fill: nodec) }
  for r in range(4) { for c in range(3) { ln(mesh.at(r * 4 + c), mesh.at(r * 4 + c + 1), stroke: st(rgb("#3f6060"), 0.5pt)) } }
  for r in range(3) { for c in range(4) { ln(mesh.at(r * 4 + c), mesh.at((r + 1) * 4 + c), stroke: st(rgb("#3f6060"), 0.5pt)) } }
  txt(82, 400, [网格], size: 8pt)
  // 规则树
  let tree = ((152, 340), (152, 356), (152, 370), (142, 350), (162, 350), (142, 364), (162, 364), (152, 384), (140, 380), (164, 380))
  for (i, j) in ((0, 1), (1, 2), (1, 3), (1, 4), (2, 5), (2, 6), (2, 7), (7, 8), (7, 9)) {
    ln(tree.at(i), tree.at(j), stroke: st(rgb("#3f6060"), 0.5pt))
  }
  for p in tree { circle(p.at(0), p.at(1), 2.2, fill: nodec) }
  txt(152, 372, [规则], size: 8pt)
  txt(152, 384, [树], size: 8pt)
  ln((140, 358), (98, 320), stroke: st(ink, 0.4pt, dash: "dotted"))
  // 右下：modular ER graph
  let nodes4 = ((552, 216), (576, 206), (600, 214), (624, 208), (646, 224), (566, 234), (590, 240),
    (614, 238), (638, 250), (656, 244), (584, 220), (620, 226), (604, 252), (560, 250))
  let e4 = ((0, 1), (1, 2), (2, 3), (3, 4), (0, 5), (5, 6), (6, 7), (7, 8), (8, 9), (1, 10), (10, 2), (2, 11), (11, 7),
    (6, 12), (12, 7), (5, 13), (13, 0), (10, 5), (3, 11), (8, 4), (9, 4), (12, 13), (0, 2), (1, 11))
  net(nodes4, e4, r: 2.6)
  txt(556, 278, [模块化 ER 图], size: 8pt)
  // 下方：Erdős–Rényi 图
  let nodes3 = ((330, 344), (348, 334), (366, 340), (380, 356), (368, 374), (346, 378), (332, 364), (354, 354), (378, 384), (338, 388))
  let e3 = ((0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 0), (1, 7), (7, 4), (7, 3), (5, 8), (8, 4), (6, 9), (9, 0), (2, 7))
  net(nodes3, e3, r: 2.4)
  txt(390, 366, [Erdős–Rényi], size: 8pt)
  txt(390, 380, [（ER）图], size: 8pt)

  // ================= (b) 复杂度曲线 =================
  txt(20, 470, [(b)], size: 11pt)
  // 坐标轴
  arr((144, 738), (144, 520), col: rgb("#555555"), t: 1.0pt, scale: 0.45)
  arr((144, 738), (470, 738), col: rgb("#555555"), t: 1.0pt, scale: 0.45)
  txt(112, 520, [复杂度], size: 10pt)
  // 钟形曲线
  let bell = ((196, 738), (224, 702), (248, 660), (272, 622), (296, 598), (322, 588), (342, 598), (366, 622),
    (388, 660), (410, 702), (436, 738))
  draw.catmull(..bell.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#2a7f8a"), 1.8pt))
  // 中央上下箭头
  arr((326, 680), (326, 634), col: rgb("#b0b0b0"), t: 5pt, scale: 0.5)
  arr((326, 700), (326, 760), col: rgb("#b0b0b0"), t: 5pt, scale: 0.5)
  txt(326, 644, [涌现], size: 9.5pt)
  txt(326, 658, [自组织], size: 9.5pt)
  txt(326, 672, [临界性], size: 9.5pt)

  // 三个网络簇（青色光晕 + 节点）
  // 左下：无序/随机
  ellipse(122, 680, 52, 48, fill: aura, stroke: none)
  let c1 = ((96, 662), (118, 654), (136, 668), (142, 690), (126, 706), (104, 704), (90, 686), (114, 678), (130, 684), (122, 696))
  for (i, j) in ((0, 7), (7, 2), (2, 4), (4, 8), (8, 5), (5, 1), (3, 6)) {
    arr(c1.at(i), c1.at(j), col: rgb("#333333"), t: 0.6pt, scale: 0.25)
  }
  for (i, p) in c1.enumerate() {
    let c = if i == 6 { gold } else { rgb("#c8c8c8") }
    circle(p.at(0), p.at(1), 4.5, fill: c, stroke: none)
  }
  // 右下：有序/规则
  ellipse(548, 678, 52, 48, fill: aura, stroke: none)
  let gx = (518, 548, 578)
  let gy = (650, 678, 706)
  for r in range(3) { for c in range(2) { ln((gx.at(c), gy.at(r)), (gx.at(c + 1), gy.at(r)), stroke: st(rgb("#333333"), 0.8pt)) } }
  for r in range(2) { for c in range(3) { ln((gx.at(c), gy.at(r)), (gx.at(c), gy.at(r + 1)), stroke: st(rgb("#333333"), 0.8pt)) } }
  for r in range(3) { for c in range(3) { circle(gx.at(c), gy.at(r), 4.5, fill: gold, stroke: none) } }

  // 顶部：中间态（有向网络 + 青色轮廓）
  ellipse(326, 566, 80, 46, fill: rgb("#eef8f8"), stroke: none)
  let c3 = ((266, 560), (300, 546), (330, 540), (360, 548), (388, 562), (372, 580), (338, 588),
    (304, 586), (276, 576), (320, 566), (350, 570))
  // 不规则闭合轮廓
  draw.catmull(
    P(262, 556), P(288, 538), P(322, 548), P(344, 534), P(382, 546), P(398, 562), P(380, 578),
    P(384, 590), P(352, 592), P(332, 582), P(300, 594), P(276, 580), P(262, 556),
    stroke: st(rgb("#2a7f8a"), 1.2pt), close: true,
  )
  for (i, j) in ((0, 9), (9, 2), (2, 10), (10, 4), (4, 5), (5, 6), (6, 7), (7, 1), (1, 0), (2, 6), (9, 5), (3, 10), (8, 7)) {
    arr(c3.at(i), c3.at(j), col: rgb("#333333"), t: 0.7pt, scale: 0.28)
  }
  for (i, p) in c3.enumerate() {
    let c = if i in (2, 4, 7, 9) { gold } else { gray-node }
    circle(p.at(0), p.at(1), 4.5, fill: c, stroke: none)
  }

  // 底部说明文字（空间/时间两行）
  txt(24, 780, [空间：], size: 10pt, weight: "bold", anchor: "west")
  txt(24, 802, [时间：], size: 10pt, weight: "bold", anchor: "west")
  txt(96, 780, [无序/随机性], size: 10pt, anchor: "west")
  txt(96, 802, [异步发放], size: 10pt, anchor: "west")
  txt(250, 780, [复杂拓扑], size: 10pt, anchor: "west")
  txt(250, 802, [因果发放], size: 10pt, anchor: "west")
  txt(466, 780, [序列规律性], size: 10pt, anchor: "west")
  txt(466, 802, [同步], size: 10pt, anchor: "west")
})
