// 图 11-3　乐句的形式文法分析树与乐谱（CeTZ 重绘）
// 上方为层级分析树（TR/DR/SR 规则、t/tp/tcp/s/d 终端与和声罗马数字、调性根音），
// 下方为 G 大调（一个升号）四小节双谱表乐谱。乐谱按原图音符位置与节奏示意重排。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 14cm, height: 504 / 535 * 14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 535
#let H = 504
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═════════════ 顶部标题：pièceKey=Gmaj ═════════════
  content(P(297, 7), anchor: "center", text(size: 8.4pt)[#text(style: "italic")[曲目]#text(size: 6pt)[调=Gmaj]])

  // ═════════════ 分析树：节点坐标与标签 ═════════════
  // 说明：坐标为原图像素中心；每项 (x, y, 文本, 字号)
  let labs = (
    // 第 1 层
    (298, 36, [TR], 7.2pt),
    // 第 2 层
    (202, 67, [TR], 7.2pt), (417, 67, [TR], 7.2pt),
    // 第 3 层（左枝）
    (130, 98, [TR], 7.2pt), (275, 98, [DR], 7.2pt),
    // 第 3 层（右枝）
    (369, 130, [TR], 7.2pt), (489, 130, [TR], 7.2pt),
    // 第 4 层（左）
    (82, 130, [TR], 7.2pt), (178, 130, [TR], 7.2pt), (274, 130, [d], 7.2pt),
    // 第 4b 层
    (58, 160, [TR], 7.2pt), (106, 160, [TR], 7.2pt), (154, 160, [DR], 7.2pt), (178, 160, [t], 7.2pt),
    (273, 160, [$"TR"_("key"=ψ(d,"Gmaj"))$], 6.6pt),
    (346, 160, [TR], 7.2pt), (393, 160, [TR], 7.2pt), (465, 160, [TR], 7.2pt), (513, 160, [TR], 7.2pt),
    // 第 5 层
    (59, 191, [t], 7.2pt), (106, 191, [t], 7.2pt), (131, 191, [SR], 6.6pt), (154, 191, [d], 7.2pt),
    (274, 191, [TR], 7.2pt),
    (346, 191, [t], 7.2pt), (394, 191, [t], 7.2pt),
    (442, 191, [DR], 7.2pt), (465, 191, [t], 7.2pt), (489, 191, [DR], 7.2pt), (513, 191, [t], 7.2pt),
    // 第 6 层
    (107, 223, [tp], 7.2pt), (131, 223, [s], 7.2pt),
    (250, 223, [TR], 7.2pt), (298, 223, [TR], 7.2pt), (346, 223, [tp], 7.2pt),
    (418, 223, [SR], 6.6pt), (441, 223, [d], 7.2pt),
    // 第 7 层
    (59, 253, [$I$], 7pt), (106, 253, [$V I$], 7pt), (130, 253, [$I V$], 7pt), (154, 253, [$V$], 7pt), (178, 253, [$I$], 7pt),
    (226, 253, [DR], 7.2pt), (250, 253, [t], 7.2pt), (274, 253, [DR], 7.2pt),
    (345, 253, [$"TR"_("key"=ψ("tp","Gmaj"))$], 6.6pt),
    (418, 253, [s], 7.2pt), (489, 253, [d], 7.2pt),
    // 第 8 层
    (203, 284, [SR], 6.6pt), (226, 284, [d], 7.2pt), (298, 284, [t], 7.2pt),
    (322, 284, [DR], 7.2pt), (346, 284, [t], 7.2pt),
    (394, 284, [$I$], 7pt), (417, 284, [$I V$], 7pt), (441, 284, [$V^7$], 7pt),
    (465, 284, [$I$], 7pt), (489, 284, [$V^(4-3)$], 7pt), (513, 284, [$I$], 7pt),
    // 第 9 层
    (202, 314, [s], 7.2pt), (274, 314, [d], 7.2pt), (322, 314, [d], 7.2pt), (346, 314, [tcp], 7.2pt),
    // 第 10 层（和声）
    (202, 345, [$I V$], 7pt), (226, 345, [$V$], 7pt), (250, 345, [$I$], 7pt),
    (274, 345, [$V^(6-5)_(4-3)$], 6.8pt), (298, 345, [$I$], 7pt), (322, 345, [$V^7$], 7pt), (346, 345, [$V I$], 7pt),
    // 根音行
    (59, 376, [$G$], 7pt), (107, 376, [$E m$], 7pt), (131, 376, [$C$], 7pt), (155, 376, [$D$], 7pt),
    (178, 376, [$G$], 7pt), (190, 376, [$=$], 7pt), (198, 376, [$=$], 7pt), (210, 376, [$G$], 7pt),
    (226, 376, [$A$], 7pt), (250, 376, [$D$], 7pt), (274, 376, [$A^(6-5)_(4-3)$], 6.8pt),
    (298, 376, [$D$], 7pt), (322, 376, [$B^7$], 7pt), (346, 376, [$C$], 7pt),
    (394, 376, [$G$], 7pt), (418, 376, [$C$], 7pt), (441, 376, [$D^7$], 7pt),
    (465, 376, [$G$], 7pt), (489, 376, [$D^(4-3)$], 6.8pt), (513, 376, [$G$], 7pt),
  )
  for (x, y, lab, fs) in labs {
    content(P(x, y), anchor: "center", text(size: fs, style: "italic", fill: black, lab))
  }

  // 节点中心表，便于画连线（x, y 像素）
  let N = (
    tr0: (298, 36), a: (202, 67), b: (417, 67),
    c: (130, 98), dr1: (275, 98),
    d1: (82, 130), d2: (178, 130), dd1: (274, 130),
    e1: (58, 160), e2: (106, 160), dr2: (154, 160), t1: (178, 160),
    k1: (273, 160),
    r1: (346, 160), r2: (393, 160), r3: (465, 160), r4: (513, 160),
    f1: (59, 191), f2: (106, 191), sr1: (131, 191), df1: (154, 191),
    trk1: (274, 191),
    rt1: (346, 191), rt2: (394, 191), dr3: (442, 191), rt3: (465, 191), dr4: (489, 191), rt4: (513, 191),
    tp1: (107, 223), s1: (131, 223), tr2: (250, 223), tr3: (298, 223), tp2: (346, 223),
    sr2: (418, 223), d3: (441, 223),
    ch1: (59, 253), ch2: (106, 253), ch3: (130, 253), ch4: (154, 253), ch5: (178, 253),
    dr5: (226, 253), t2: (250, 253), dr6: (274, 253), k2: (345, 253),
    s2: (418, 253), d4: (489, 253),
    sr3: (203, 284), d5: (226, 284), t3: (298, 284), dr7: (322, 284), t4: (346, 284),
    c6: (394, 284), c7: (417, 284), c8: (441, 284), c9: (465, 284), c10: (489, 284), c11: (513, 284),
    s3: (202, 314), d6: (274, 314), d7: (322, 314), tcp: (346, 314),
    c12: (202, 345), c13: (226, 345), c14: (250, 345), c15: (274, 345), c16: (298, 345), c17: (322, 345), c18: (346, 345),
    g1: (59, 376), g2: (107, 376), g3: (131, 376), g4: (155, 376), g5: (178, 376), g6: (210, 376),
    g7: (226, 376), g8: (250, 376), g9: (274, 376), g10: (298, 376), g11: (322, 376), g12: (346, 376),
    g13: (394, 376), g14: (418, 376), g15: (441, 376), g16: (465, 376), g17: (489, 376), g18: (513, 376),
  )
  // 树边：父 → 子
  let edges = (
    ("tr0", "a"), ("tr0", "b"),
    ("a", "c"), ("a", "dr1"),
    ("b", "d1"), ("b", "b"),
    ("c", "d1"), ("c", "d2"),
    ("dr1", "dd1"),
    ("d1", "e1"), ("d1", "e2"),
    ("d2", "dr2"), ("d2", "t1"),
    ("e1", "f1"), ("e2", "f2"),
    ("dr2", "sr1"), ("dr2", "df1"),
    ("k1", "trk1"),
    ("trk1", "tr2"), ("trk1", "tr3"),
    ("tr2", "dr5"), ("tr2", "t2"),
    ("tr3", "dr6"), ("tr3", "t3"),
    ("dr5", "sr3"), ("dr5", "d5"),
    ("dr6", "d6"),
    // 右侧
    ("b", "r1"), ("b", "r4"),
    ("r1", "rt1"), ("r2", "rt2"),
  )
  // 上面是为了保持可读性的主边；这里手工绘制完整连线（更贴近原图的竖直/斜线）
  let link(a, b, drop: 9) = {
    let (ax, ay) = N.at(a)
    let (bx, by) = N.at(b)
    line(P(ax, ay + drop), P(bx, by - drop), stroke: 0.55pt + luma(45))
  }

  // 根与左右主枝
  link("tr0", "a"); link("tr0", "b")
  link("a", "c"); link("a", "dr1")
  link("c", "d1"); link("c", "d2")
  link("dr1", "dd1")
  link("d1", "e1"); link("d1", "e2")
  link("d2", "dr2"); link("d2", "t1")
  link("e1", "f1"); link("e2", "f2")
  link("dr2", "sr1"); link("dr2", "df1")
  link("k1", "trk1")
  link("trk1", "tr2"); link("trk1", "tr3")
  link("tr2", "dr5"); link("tr2", "t2")
  link("tr3", "dr6"); link("tr3", "t3")
  link("dr5", "sr3"); link("dr5", "d5")
  link("dr6", "d6")
  // 右侧大枝
  // 占位：直接用坐标画 b→(369,130)/(489,130)
  line(P(417, 76), P(369, 121), stroke: 0.55pt + luma(45))
  line(P(417, 76), P(489, 121), stroke: 0.55pt + luma(45))
  line(P(369, 139), P(346, 151), stroke: 0.55pt + luma(45))
  line(P(369, 139), P(393, 151), stroke: 0.55pt + luma(45))
  line(P(489, 139), P(465, 151), stroke: 0.55pt + luma(45))
  line(P(489, 139), P(513, 151), stroke: 0.55pt + luma(45))
  line(P(346, 169), P(346, 182), stroke: 0.55pt + luma(45))
  line(P(393, 169), P(394, 182), stroke: 0.55pt + luma(45))
  line(P(346, 200), P(346, 214), stroke: 0.55pt + luma(45))
  line(P(346, 232), P(345, 244), stroke: 0.55pt + luma(45))
  line(P(345, 262), P(322, 275), stroke: 0.55pt + luma(45))
  line(P(345, 262), P(346, 275), stroke: 0.55pt + luma(45))
  line(P(465, 169), P(442, 182), stroke: 0.55pt + luma(45))
  line(P(465, 169), P(465, 182), stroke: 0.55pt + luma(45))
  line(P(513, 169), P(489, 182), stroke: 0.55pt + luma(45))
  line(P(513, 169), P(513, 182), stroke: 0.55pt + luma(45))
  line(P(442, 200), P(418, 214), stroke: 0.55pt + luma(45))
  line(P(442, 200), P(441, 214), stroke: 0.55pt + luma(45))
  line(P(489, 200), P(489, 244), stroke: 0.55pt + luma(45))
  // 竖直终端连接
  let vline(x, y0, y1) = line(P(x, y0), P(x, y1), stroke: 0.55pt + luma(45))
  vline(59, 200, 244); vline(107, 200, 214); vline(131, 200, 214); vline(154, 200, 244)
  vline(107, 232, 244); vline(131, 232, 244)
  vline(178, 169, 244)
  vline(418, 232, 244); vline(418, 262, 275)
  vline(441, 232, 275); vline(442, 262, 275) // 左侧 d→V7 的竖线略去（V7 在 441 位）
  vline(394, 200, 275)
  vline(465, 200, 275)
  vline(489, 262, 275)
  vline(513, 200, 275)
  // 左侧的竖直终端／和声连接
  vline(250, 232, 336)
  vline(298, 232, 336)
  vline(322, 293, 336); vline(346, 293, 336)
  vline(203, 293, 305); vline(202, 323, 336)
  vline(226, 293, 336)
  vline(274, 262, 305)
  vline(274, 323, 336)
  // 带和弦音级标记的三角形（减和弦标记）
  for (tx, ty) in ((274, 322), (489, 266)) {
    line(P(tx - 6, ty - 5), P(tx + 6, ty - 5), P(tx, ty + 5), close: true, fill: white, stroke: 0.6pt + black)
  }
  // 和声/根音对齐短竖线
  for (xx, y0, y1) in ((226, 352, 362), (250, 352, 362), (274, 352, 362), (298, 352, 362), (322, 352, 362), (346, 352, 362),
                       (394, 292, 362), (418, 292, 362), (441, 292, 362), (465, 292, 362), (489, 292, 362), (513, 292, 362),
                       (59, 262, 362), (107, 262, 362), (131, 262, 362), (155, 262, 362), (178, 262, 362), (210, 330, 362)) {
    line(P(xx, y0), P(xx, y1), stroke: 0.5pt + luma(60))
  }

  // ═════════════ 下方乐谱 ═════════════
  // 谱线：高音谱表 y=397..418，低音谱表 y=469..490（间距 5.25 px）
  let st = 5.25
  for i in range(5) {
    line(P(12, 397 + i * st), P(533, 397 + i * st), stroke: 0.5pt + black)
    line(P(12, 469 + i * st), P(533, 469 + i * st), stroke: 0.5pt + black)
  }
  // 左端花括线与小节线
  line(P(12, 394), P(12, 493), stroke: 1.1pt + black)
  line(P(14, 394), P(10, 418), P(14, 442), P(8, 466), P(14, 490), stroke: 0.9pt + black)
  for xx in (86, 210, 318, 447) {
    line(P(xx, 397), P(xx, 418), stroke: 0.7pt + black)
    line(P(xx, 469), P(xx, 490), stroke: 0.7pt + black)
  }
  // 终止双小节线
  line(P(529, 397), P(529, 418), stroke: 0.7pt + black)
  line(P(533, 397), P(533, 418), stroke: 1.6pt + black)
  line(P(529, 469), P(529, 490), stroke: 0.7pt + black)
  line(P(533, 469), P(533, 490), stroke: 1.6pt + black)

  // 谱号（简化手绘）
  // 高音 G 谱号
  line(P(29, 394), P(29, 424), stroke: 0.9pt + black, line-cap: "round")
  line(P(29, 394), P(24, 399), P(24, 405), P(29, 408), P(34, 404), P(34, 397),
    P(29, 393), P(22, 396), P(19, 404), P(20, 412), P(26, 416), P(33, 415),
    P(36, 409), P(34, 401), P(28, 398), stroke: 0.9pt + black, line-cap: "round", line-join: "round")
  circle(P(21, 418), radius: 1.8 * u, fill: black, stroke: none)
  // 低音 F 谱号
  circle(P(24, 466), radius: 2.2 * u, fill: white, stroke: 0.8pt + black)
  line(P(24, 466), P(24, 490), stroke: 0.9pt + black)
  line(P(24, 470), P(31, 472), P(33, 478), P(30, 484), P(24, 485), stroke: 1.0pt + black, line-cap: "round")
  circle(P(38, 476), radius: 1.3 * u, fill: black, stroke: none)
  circle(P(38, 483), radius: 1.3 * u, fill: black, stroke: none)

  // 调号：一个升号（F）
  content(P(43, 404), anchor: "center", text(size: 9pt)[♯])
  content(P(43, 474), anchor: "center", text(size: 9pt)[♯])
  // 拍号 4/4
  content(P(55, 405), anchor: "center", text(size: 9pt)[4])
  content(P(55, 415), anchor: "center", text(size: 9pt)[4])
  content(P(55, 476), anchor: "center", text(size: 9pt)[4])
  content(P(55, 486), anchor: "center", text(size: 9pt)[4])

  // 音符绘制辅助
  let yT(step) = 418 - step * 2.65
  let yB(step) = 490 - step * 2.65
  let head(x, y, open: false) = circle(P(x, y), radius: (3.1 * u, 2.35 * u),
    fill: if open { white } else { black }, stroke: 0.6pt + black)
  let stem(x, y, dir: 1, len: 21) = {
    let sx = x + (if dir > 0 { 2.8 } else { -2.8 })
    line(P(sx, y), P(sx, y - dir * len), stroke: 0.65pt + black)
  }
  // 画一个和弦：steps 为音级数组；kind: "q" 四分 / "e" 八分 / "h" 二分
  let chord(x, steps, kind: "q", dir: 1, open: false, dot: false) = {
    for s in steps {
      head(x, if dir == 1 { yT(s) } else { yT(s) }, open: open)
    }
    stem(x, yT(steps.at(0)), dir: dir)
    if dot { circle(P(x + 5, yT(steps.at(0))), radius: 0.9 * u, fill: black, stroke: none) }
  }
  let bchord(x, steps, kind: "q", dir: 1, open: false, dot: false) = {
    for s in steps { head(x, yB(s), open: open) }
    stem(x, yB(steps.at(0)), dir: dir)
    if dot { circle(P(x + 5, yB(steps.at(0))), radius: 0.9 * u, fill: black, stroke: none) }
  }
  // 成组八分音符的符杠（横/斜粗线）
  let beam(p1, p2, dir: 1) = {
    // 计算两端符干顶端
    let sx1 = p1.at(0) + (if dir > 0 { 2.8 } else { -2.8 })
    let sx2 = p2.at(0) + (if dir > 0 { 2.8 } else { -2.8 })
    let ey1 = p1.at(1) - dir * 21
    let ey2 = p2.at(1) - dir * 21
    line(P(sx1, ey1), P(sx2, ey2), stroke: 2.6pt + black)
  }

  // ── 弱起（x<86）──
  chord(62, (2, -1), dir: 1)
  bchord(62, (4, 2), dir: 1)
  head(76, yB(0)); stem(76, yB(0), dir: -1)
  head(84, yB(2)); stem(84, yB(2), dir: -1)
  beam((76, yB(0)), (84, yB(2)), dir: -1)

  // ── 第 1 小节（86–210）──
  chord(98, (0, -2), dir: 1)
  chord(129, (2, 0), dir: -1)
  head(153, yT(4)); stem(153, yT(4), dir: 1)
  head(164, yT(5)); stem(164, yT(5), dir: 1)
  content(P(158, yT(6) - 1), anchor: "center", text(size: 7.5pt)[♯])
  beam((153, yT(4)), (164, yT(5)), dir: 1)
  chord(181, (2, -1), dir: -1)

  bchord(98, (0,), dir: 1)
  bchord(129, (2,), dir: -1)
  bchord(150, (2,), dir: -1)
  bchord(161, (4,), dir: -1)
  beam((150, yB(2)), (161, yB(4)), dir: -1)
  bchord(181, (2, 0), dir: -1)

  // ── 第 2 小节（210–318）──
  chord(222, (4,), dir: 1)
  head(250, yT(3)); stem(250, yT(3), dir: -1)
  head(261, yT(4)); stem(261, yT(4), dir: -1)
  beam((250, yT(3)), (261, yT(4)), dir: -1)
  chord(283, (2, 0), dir: -1)
  chord(305, (2, 0), dir: -1)

  bchord(222, (2, 0), dir: 1)
  bchord(234, (4, 2), dir: 1)
  bchord(246, (4,), dir: 1)
  bchord(258, (2, 0), dir: 1)
  beam((222, yB(2)), (234, yB(4)), dir: 1)
  beam((234, yB(4)), (246, yB(4)), dir: 1)
  beam((246, yB(4)), (258, yB(2)), dir: 1)
  bchord(283, (4, 2), dir: 1)
  bchord(305, (4, 2), dir: -1)
  bchord(315, (6,), dir: -1)
  beam((305, yB(4)), (315, yB(6)), dir: -1)

  // ── 第 3 小节（318–447）──
  chord(332, (4,), dir: 1)
  head(358, yT(3)); stem(358, yT(3), dir: 1)
  head(369, yT(4)); stem(369, yT(4), dir: 1)
  beam((358, yT(3)), (369, yT(4)), dir: 1)
  chord(395, (2, 0), dir: -1)
  chord(427, (2, 0), dir: -1)

  bchord(330, (2, 0), dir: 1)
  bchord(342, (4, 2), dir: 1)
  bchord(354, (4,), dir: 1)
  bchord(366, (2, 0), dir: 1)
  beam((330, yB(2)), (342, yB(4)), dir: 1)
  beam((342, yB(4)), (354, yB(4)), dir: 1)
  beam((354, yB(4)), (366, yB(2)), dir: 1)
  bchord(390, (4,), dir: -1)
  bchord(402, (6,), dir: -1)
  bchord(414, (4,), dir: -1)
  bchord(426, (2,), dir: -1)
  beam((390, yB(4)), (402, yB(6)), dir: -1)
  beam((402, yB(6)), (414, yB(4)), dir: -1)
  beam((414, yB(4)), (426, yB(2)), dir: -1)

  // ── 第 4 小节（447–529）──
  content(P(457, yT(4)), anchor: "center", text(size: 7.5pt)[♭])
  chord(470, (3,), kind: "h", dir: 1, open: true)
  head(492, yT(2)); stem(492, yT(2), dir: -1)
  head(503, yT(2)); stem(503, yT(2), dir: -1)
  beam((492, yT(2)), (503, yT(2)), dir: -1)
  chord(515, (2, 0), dir: 1)

  bchord(470, (4, 2), kind: "h", dir: 1, open: false, dot: true)
  head(492, yB(4)); stem(492, yB(4), dir: 1)
  head(503, yB(4)); stem(503, yB(4), dir: 1)
  bchord(515, (2,), dir: -1)
})
