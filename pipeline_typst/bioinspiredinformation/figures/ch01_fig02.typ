// =====================================================================
//  图 ch01_fig02 —— 九种计算范式示意图：(a) 数字计算 (b) 存内计算 (c) 向量矩阵乘法
//  (d) 储备池计算 (e) 振荡器计算 (f) 类脑计算 (g) 概率计算 (h) 元胞自动机 (j) 量子计算
//  原图：figures/ch01_fig02.png（685×442），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, mblue, green, teal

#let W = 685
#let kit = kit(685, 442, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)
#set page(width: 14.0cm, height: 442 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")
#let thin = st(ink, 0.7pt)
#let lab = 8.2pt

#context canvas({
  draw.rect(P(0, 0), P(W, 442), fill: white, stroke: none)

  // ============ 共用：小图注文字 ============
  let cap(x, y, s) = txt(x, y, s, size: lab)

  // ================= (a) 数字计算 =================
  txt(28, 16, [(a)], size: 10pt, weight: "bold")
  rect(20, 34, 148, 82, stroke: st(ink, 1.1pt))
  txt(84, 58, [01011010], size: 11pt, font: ("Courier New",))
  cap(84, 112, [数字计算])

  // ================= (b) 存内计算 =================
  txt(256, 16, [(b)], size: 10pt, weight: "bold")
  // RAM 芯片
  rect(250, 58, 310, 92, stroke: thin)
  txt(280, 74, [RAM], size: 8pt)
  for i in range(8) { ln((256 + i * 6.5, 58), (256 + i * 6.5, 50), stroke: thin) }
  for i in range(8) { ln((256 + i * 6.5, 92), (256 + i * 6.5, 100), stroke: thin) }
  // CPU 芯片
  rect(340, 58, 400, 92, stroke: thin)
  txt(370, 74, [CPU], size: 8pt)
  for i in range(8) {
    ln((346 + i * 6.5, 58), (346 + i * 6.5, 50), stroke: thin)
    ln((346 + i * 6.5, 92), (346 + i * 6.5, 100), stroke: thin)
  }
  ln((310, 74), (340, 74), stroke: thin)
  // 时钟
  circle(338, 26, 10, stroke: thin)
  pl(((338, 26), (338, 19), (343, 26)), stroke: thin)
  ln((338, 36), (338, 50), stroke: thin)
  // 下方总线
  pl(((280, 100), (280, 110), (370, 110), (370, 100)), stroke: thin)
  cap(340, 124, [存内计算])

  // ================= (c) 向量矩阵乘法 =================
  txt(478, 16, [(c)], size: 10pt, weight: "bold")
  txt(506, 40, [AB =], size: 8.5pt)
  // 矩阵 A
  pl(((500, 52), (494, 52), (494, 112), (500, 112)), stroke: thin)
  pl(((552, 52), (558, 52), (558, 112), (552, 112)), stroke: thin)
  let rows = (("a", "b", "c"), ("d", "e", "f"), ("g", "h", "i"))
  for r in range(3) {
    for c in range(3) { txt(510 + c * 16, 62 + r * 20, rows.at(r).at(c), size: 8pt, style: "italic") }
  }
  // 向量 x
  pl(((560, 52), (566, 52), (566, 112), (560, 112)), stroke: thin)
  pl(((578, 52), (584, 52), (584, 112), (578, 112)), stroke: thin)
  txt(572, 66, [x], size: 8pt, style: "italic")
  txt(572, 84, [y], size: 8pt, style: "italic")
  txt(572, 100, [z], size: 8pt, style: "italic")
  txt(586, 82, [=], size: 10pt)
  // 结果向量
  pl(((594, 46), (600, 46), (600, 118), (594, 118)), stroke: thin)
  pl(((662, 46), (668, 46), (668, 118), (662, 118)), stroke: thin)
  txt(630, 58, [ax + by + cz], size: 7.5pt, style: "italic")
  txt(630, 82, [dx + ey + fz], size: 7.5pt, style: "italic")
  txt(630, 106, [gx + hy + iz], size: 7.5pt, style: "italic")
  cap(590, 132, [向量矩阵乘法])

  // ================= (d) 储备池计算 =================
  txt(28, 150, [(d)], size: 10pt, weight: "bold")
  // 输入层节点
  for i in range(3) { circle(35, 190 + i * 16, 3.5, fill: white, stroke: thin) }
  // 储备池随机网络
  let res = ((95, 175), (110, 170), (125, 180), (140, 172), (150, 188), (100, 196), (112, 205),
    (128, 200), (142, 205), (118, 190), (105, 215), (122, 222), (138, 220), (150, 212), (90, 205), (156, 200))
  for i in range(res.len()) {
    for j in range(i + 1, res.len()) {
      let a = res.at(i)
      let b = res.at(j)
      if calc.abs(a.at(0) - b.at(0)) + calc.abs(a.at(1) - b.at(1)) < 34 {
        ln(a, b, stroke: st(rgb("#555555"), 0.45pt))
      }
    }
  }
  for p in res { circle(p.at(0), p.at(1), 3.2, fill: white, stroke: thin) }
  for i in range(3) {
    ln((38, 190 + i * 16), (92, 196 + i * 4), stroke: st(rgb("#555555"), 0.45pt))
    ln((152, 192 + i * 2), (172, 190 + i * 14), stroke: st(rgb("#555555"), 0.45pt))
  }
  // 输出层
  for i in range(2) { circle(178, 198 + i * 22, 5, fill: white, stroke: thin) }
  pl(((188, 198), (204, 204), (188, 210)), stroke: thin, close: true)
  pl(((188, 220), (204, 226), (188, 232)), stroke: thin, close: true)
  ln((182, 198), (188, 204), stroke: thin)
  ln((182, 220), (188, 226), stroke: thin)
  cap(120, 250, [储备池计算])

  // ================= (e) 振荡器计算 =================
  txt(256, 150, [(e)], size: 10pt, weight: "bold")
  // 云
  let cloud = ((88, 190), (82, 182), (88, 172), (98, 170), (104, 160), (118, 158), (128, 164),
    (140, 158), (154, 162), (160, 172), (170, 176), (174, 188), (166, 196), (150, 198), (138, 202), (120, 200), (100, 200))
  draw.catmull(..cloud.map(p => P(p.at(0) + 130, p.at(1))), close: true, stroke: thin, fill: white)
  // 两个齿轮
  for (cx, cy, r) in ((232, 180, 12), (258, 176, 14)) {
    circle(cx, cy, r, stroke: thin, fill: white)
    circle(cx, cy, r * 0.35, stroke: thin)
    for k in range(8) {
      let a = k * 45deg
      let p0 = (cx + r * calc.cos(a), cy - r * calc.sin(a))
      let p1 = (cx + (r + 4) * calc.cos(a), cy - (r + 4) * calc.sin(a))
      ln(p0, p1, stroke: thin)
    }
  }
  ln((230, 200), (230, 214), stroke: thin)
  ln((226, 214), (234, 214), stroke: thin)
  ln((258, 196), (258, 214), stroke: thin)
  ln((254, 214), (262, 214), stroke: thin)
  ln((228, 214), (260, 214), stroke: thin)
  cap(340, 250, [振荡器计算])

  // ================= (f) 类脑计算 =================
  txt(478, 150, [(f)], size: 10pt, weight: "bold")
  rect(506, 168, 648, 232, stroke: st(ink, 1.1pt))
  for i in range(9) {
    ln((520 + i * 14, 168), (520 + i * 14, 158), stroke: thin)
    ln((520 + i * 14, 232), (520 + i * 14, 242), stroke: thin)
  }
  for i in range(5) {
    ln((506, 178 + i * 12), (496, 178 + i * 12), stroke: thin)
    ln((648, 178 + i * 12), (658, 178 + i * 12), stroke: thin)
  }
  // 芯片内的简单神经连接图
  let chipn = ((530, 190), (548, 182), (566, 196), (584, 184), (600, 198), (618, 186), (632, 202), (556, 212), (590, 214), (622, 214))
  for i in range(chipn.len() - 1) {
    ln(chipn.at(i), chipn.at(i + 1), stroke: st(rgb("#555555"), 0.5pt))
  }
  ln(chipn.at(2), chipn.at(7), stroke: st(rgb("#555555"), 0.5pt))
  ln(chipn.at(3), chipn.at(8), stroke: st(rgb("#555555"), 0.5pt))
  ln(chipn.at(4), chipn.at(9), stroke: st(rgb("#555555"), 0.5pt))
  for p in chipn { circle(p.at(0), p.at(1), 3.2, fill: white, stroke: thin) }
  cap(575, 262, [类脑计算])

  // ================= (g) 概率计算 =================
  txt(28, 300, [(g)], size: 10pt, weight: "bold")
  txt(60, 316, [$P(x)$], size: 8pt, style: "italic")
  txt(60, 372, [$P(y)$], size: 8pt, style: "italic")
  // 与门
  draw.arc(P(100, 316), start: -90deg, stop: 90deg, radius: (24 * u, 26 * u), stroke: thin)
  pl(((100, 316), (126, 342), (100, 368)), stroke: thin)
  txt(108, 342, [与门], size: 8pt)
  arr((74, 324), (98, 330), t: 0.6pt, scale: 0.35)
  arr((74, 360), (98, 352), t: 0.6pt, scale: 0.35)
  ln((126, 342), (146, 342), stroke: thin)
  arr((146, 342), (146, 354), t: 0.6pt, scale: 0.35)
  txt(170, 330, [$P(x) times P(y)$], size: 8.5pt, style: "italic")
  txt(105, 408, [概率计算], fill: rgb("#1f7a8c"))

  // ================= (h) 元胞自动机 =================
  txt(256, 300, [(h)], size: 10pt, weight: "bold")
  // 三角形点阵
  for r in range(16) {
    let y = 318 + r * 5.2
    let n = r + 1
    for c in range(n) {
      let x = 330 - r * 4.5 + c * 9
      let on = (calc.rem(r * 7 + c * 13, 5)) < 3
      if on { draw.rect(P(x - 2.2, y - 2.2), P(x + 2.2, y + 2.2), fill: rgb("#6b6b6b"), stroke: none) }
      else { draw.rect(P(x - 2.2, y - 2.2), P(x + 2.2, y + 2.2), fill: rgb("#dedede"), stroke: none) }
    }
  }
  txt(330, 408, [元胞自动机], fill: rgb("#1f7a8c"))

  // ================= (j) 量子计算 =================
  txt(478, 300, [(j)], size: 10pt, weight: "bold")
  circle(585, 352, 48, stroke: thin)
  // 赤道与经线
  draw.circle(P(585, 352), radius: (48 * u, 14 * u), stroke: thin)
  draw.circle(P(585, 352), radius: (18 * u, 48 * u), stroke: st(ink, 0.5pt))
  ln((537, 352), (633, 352), stroke: st(ink, 0.5pt))
  ln((585, 304), (585, 400), stroke: st(ink, 0.5pt))
  // 态矢量
  arr((585, 352), (607, 322), t: 0.8pt, scale: 0.4)
  circle(616, 318, 3, fill: ink)
  txt(603, 306, [|0 〉], size: 6.5pt)
  txt(586, 342, [|1 〉], size: 6.5pt, fill: rgb("#1f4e9c"))
  txt(566, 352, [|− 〉], size: 6.5pt)
  txt(650, 340, $|Phi 〉 = (|0 〉 + |1 〉) / sqrt(2)$, size: 6.5pt)
  txt(585, 408, [量子计算], fill: rgb("#1f7a8c"))
})
