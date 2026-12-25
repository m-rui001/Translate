// =====================================================================
//  图 ch01_fig04 —— 生物神经元结构示意（轴突、髓鞘、Ranvier 结、突触间隙、动作电位）
//  原图：figures/ch01_fig04.png（685×365），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal, mblue

#let W = 685
#let kit = kit(685, 365, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 365 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let axon-c = rgb("#3d8f9e")
#let axon-d = rgb("#1f5f74")

#context canvas({
  draw.rect(P(0, 0), P(W, 365), fill: white, stroke: none)

  // ---------------- 右侧胞体与树突 ----------------
  // 胞体（多角形）
  let soma = ((508, 112), (532, 100), (554, 104), (566, 120), (560, 140), (544, 150), (520, 148), (504, 134))
  draw.line(..soma.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#8fc6cf"), stroke: st(axon-d, 1.0pt))
  // 树突分支（向右上、右下延伸）
  let dend = (
    ((560, 120), (590, 108), (615, 100), (640, 92)),
    ((612, 101), (622, 88), (635, 80)),
    ((565, 132), (595, 140), (620, 150), (645, 158)),
    ((592, 138), (602, 124), (614, 118)),
    ((560, 142), (580, 160), (596, 176), (618, 190)),
    ((588, 166), (604, 164)),
    ((548, 104), (562, 86), (578, 76)),
    ((566, 90), (582, 92)),
  )
  for d in dend { draw.catmull(..d.map(p => P(p.at(0), p.at(1))), stroke: st(axon-c, 2.0pt)) }
  // 细胞核
  circle(536, 126, 11, fill: rgb("#3d7f8e"), stroke: st(axon-d, 0.8pt))
  // 胞体上缘短线（轴突丘）
  pl(((492, 128), (508, 132), (506, 146), (492, 148)), stroke: st(axon-c, 2.2pt))

  // ---------------- 轴突主干与髓鞘 ----------------
  let ax-pts = ((492, 138), (410, 132), (330, 136), (250, 158), (170, 140), (110, 132))
  draw.catmull(..ax-pts.map(p => P(p.at(0), p.at(1))), stroke: st(axon-c, 3.2pt))
  // 髓鞘节段（椭圆形包绕）
  for (cx, cy, rx, ry, rot) in ((440, 128, 26, 10, 0), (392, 122, 20, 9, 0), (300, 136, 26, 10, 0), (250, 148, 20, 9, 0)) {
    draw.line(P(cx - rx, cy - ry), P(cx + rx, cy + ry), stroke: st(axon-d, 5.5pt))
    draw.line(P(cx - rx, cy - ry), P(cx + rx, cy + ry), stroke: st(axon-c, 3pt))
  }
  // 轴突末梢分支（左侧）
  let term = (
    ((112, 132), (70, 108), (40, 80), (18, 52)),
    ((60, 100), (70, 82), (84, 70)),
    ((112, 132), (75, 132), (40, 138), (12, 136)),
    ((112, 132), (60, 152), (30, 162), (8, 172)),
  )
  for t in term { draw.catmull(..t.map(p => P(p.at(0), p.at(1))), stroke: st(axon-c, 2.0pt)) }

  // ---------------- 左上角其他神经元 ----------------
  let nb(cx, cy, s) = {
    for (dx, dy) in ((-18 * s, -10 * s), (16 * s, -14 * s), (20 * s, 10 * s), (-16 * s, 14 * s), (0, -22 * s), (-4 * s, 22 * s)) {
      draw.catmull(P(cx, cy), P(cx + dx * 0.5, cy + dy * 0.5), P(cx + dx, cy + dy), stroke: st(axon-c, 1.6pt))
    }
    circle(cx, cy, 8 * s, fill: rgb("#8fc6cf"), stroke: st(axon-d, 0.9pt))
    circle(cx + 1 * s, cy, 4 * s, fill: rgb("#3f7f8e"))
  }
  nb(28, 26, 1.0)
  nb(112, 22, 0.9)
  nb(54, 78, 0.85)
  // 轴突末梢与邻近神经元连接的小分支
  draw.catmull(P(18, 52), P(10, 44), P(4, 40), stroke: st(axon-c, 1.6pt))
  draw.catmull(P(18, 52), P(26, 42), P(34, 36), stroke: st(axon-c, 1.6pt))

  // ---------------- 左下方突触间隙放大框 ----------------
  rect(10, 176, 148, 322, stroke: st(ink, 0.8pt))
  // 放大引出虚线（从主轴突末端连到放大框）
  draw.line(P(12, 172), P(44, 140), stroke: st(rgb("#333333"), 0.5pt, dash: "dashed"))
  draw.line(P(48, 182), P(96, 148), stroke: st(rgb("#333333"), 0.5pt, dash: "dashed"))
  // 放大的突触前膜（蓝色）
  bez(((18, 232), (34, 222), (40, 250), (56, 244), (64, 226), (82, 224), (96, 242), (112, 230), (132, 236), (140, 250)),
    stroke: st(axon-d, 1pt), fill: rgb("#5a8fa8"), close: true)
  // 突触囊泡/递质
  for (x, y) in ((56, 222), (66, 228), (76, 216), (84, 226), (70, 234)) { circle(x, y, 3, fill: ink) }
  // 突触后膜
  bez(((22, 286), (40, 274), (58, 290), (78, 278), (98, 292), (118, 280), (138, 288)),
    stroke: st(axon-d, 1pt), fill: rgb("#2f6f86"), close: true)
  // 间隙标注
  txt(78, 262, [突触间隙], size: 7pt)
  txt(190, 250, [突触间隙], size: 8pt)
  ln((150, 256), (110, 262), stroke: st(ink, 0.5pt))
  // 小箭头指向神经递质
  arr((128, 208), (98, 222), t: 0.5pt, scale: 0.3)

  // ---------------- 动作电位坐标图 ----------------
  let ox = 300
  let oy = 296
  // 坐标轴
  draw.line(P(ox, oy), P(ox, oy - 72), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(ox, oy), P(ox + 112, oy), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(ox - 8, oy - 40, [电压], size: 7pt, angle: 90deg)
  txt(ox + 55, oy + 16, [时间], size: 7pt)
  // 动作电位曲线
  let sp = ((ox + 4, oy - 12), (ox + 20, oy - 12), (ox + 26, oy - 14), (ox + 30, oy - 50), (ox + 35, oy - 62),
    (ox + 40, oy - 52), (ox + 44, oy - 22), (ox + 52, oy - 14), (ox + 66, oy - 12), (ox + 90, oy - 12))
  draw.catmull(..sp.map(p => P(p.at(0), p.at(1))), stroke: st(mblue, 1.6pt))
  txt(372, 316, [动作电位：脉冲], size: 7.5pt)
  // 绿色箭头（指向左，表示轴突传导方向）
  pl(((438, 190), (352, 190)), stroke: st(rgb("#2f8f8f"), 5pt))
  pl(((362, 180), (344, 190), (362, 200)), stroke: st(rgb("#2f8f8f"), 5pt), close: true)

  // ---------------- 文字标注与引线 ----------------
  txt(286, 84, [朗飞结], size: 7.5pt)
  txt(286, 96, [环], size: 7.5pt)
  ln((300, 100), (306, 128), stroke: st(ink, 0.5pt))
  txt(406, 84, [髓鞘], size: 7.5pt)
  txt(406, 96, [膜], size: 7.5pt)
  ln((420, 100), (430, 116), stroke: st(ink, 0.5pt))
  txt(474, 70, [轴突], size: 7.5pt)
  txt(474, 82, [轴丘], size: 7.5pt)
  ln((482, 86), (496, 112), stroke: st(ink, 0.5pt))
  txt(510, 176, [胞体], size: 7.5pt)
  ln((526, 160), (532, 142), stroke: st(ink, 0.5pt))
  txt(628, 232, [树突], size: 7.5pt)
})
