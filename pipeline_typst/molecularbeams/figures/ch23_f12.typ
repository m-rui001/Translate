// 图 23.12　(a) 分子波函数径向概率密度 4πR²|ψ(R)|² 随 R 的变化（青色填充，横轴在 100 Å 与 230 Å 间断开；
// 右侧薄带示 1% 水平）；(b) 有效势 V(R) [K] 随核间距 R [Å] 的变化：深势阱 + 放大 1000 倍的远尾，红色虚线示束缚能 E_b。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 888
#let w-cm = 12.0
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt)
#let P(x, y) = (x * u, -y * u)

// Catmull-Rom 平滑插值
#let smooth(pts, segs: 8) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < n { pts.at(i + 2) } else { pts.at(i + 1) }
    for s in range(segs) {
      let t = s / segs
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.last())
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#1c1c1c")
  let gray = rgb("#6a6a6a")
  let cyan-fill = rgb("#b9ebea")
  let cyan-line = rgb("#6fc0cf")
  let blue = rgb("#4268b5")
  let red = rgb("#ec9c99")

  // ==================== (a) 面板 ====================
  // 左侧双竖轴
  draw.line(P(71, 8), P(71, 409), stroke: 1.6pt + ink)
  draw.line(P(88, 38), P(88, 409), stroke: 1.2pt + ink)
  // 基线（1% 水平以下为填充分界）与底部横轴
  draw.line(P(71, 339), P(724, 339), stroke: 1.2pt + ink)
  draw.line(P(738, 339), P(791, 339), stroke: 1.2pt + ink)
  draw.line(P(71, 408), P(724, 408), stroke: 1.2pt + ink)
  draw.line(P(736, 408), P(880, 408), stroke: 1.2pt + ink)
  // 横轴刻度（左段每 10 Å 一档，右段两端）
  for tx in (91, 136, 199, 263, 325, 390, 452, 517, 578, 641, 704, 751, 879) {
    draw.line(P(tx, 408), P(tx, 393), stroke: 1.0pt + ink)
  }
  // 青色填充区（主曲线下方，左边竖直截于 R≈0）
  let curve-a = (
    (94, 300), (95, 250), (96, 226), (98, 198), (100, 158), (102, 141), (104, 117),
    (106, 106), (108, 85), (110, 77), (112, 64), (114, 59), (116, 51), (118, 49),
    (120, 42), (124, 40), (128, 34), (133, 32), (138, 33), (142, 35), (146, 38),
    (150, 40), (160, 52), (170, 60), (180, 68), (190, 77), (210, 92), (230, 111),
    (250, 125), (270, 138), (290, 150), (310, 162), (330, 173), (350, 183), (370, 193),
    (390, 202), (410, 211), (430, 219), (450, 227), (470, 234), (490, 242), (510, 249),
    (530, 256), (550, 262), (570, 268), (590, 273), (610, 277), (630, 281), (650, 286),
    (670, 290), (690, 294), (710, 298),
  )
  let sm = smooth(curve-a)
  let fillpts = sm.map(p => P(p.at(0), p.at(1)))
  fillpts.push(P(710, 339))
  fillpts.push(P(94, 339))
  draw.line(..fillpts, close: true, fill: cyan-fill, stroke: none)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + cyan-line)
  draw.line(P(94, 339), P(94, 300), stroke: 1.0pt + cyan-line)
  // 近 R=0 处的细曲线（基线下方）
  draw.line(..smooth(((89, 405), (93, 384), (98, 364), (103, 351), (108, 347), (113, 343), (120, 340))).map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + ink)
  // 右侧薄青带（1% 水平）
  draw.line(P(738, 329), P(850, 326), P(850, 341), P(738, 341), close: true, fill: cyan-fill, stroke: 0.9pt + cyan-line)
  // 断开符号（基线与横轴上各一对）
  let brk(x, y0, y1) = draw.line(..smooth(((x + 3.5, y0), (x - 3.5, y0 + (y1 - y0) * 0.33), (x + 3.5, y0 + (y1 - y0) * 0.66), (x - 3.5, y1)), segs: 6).map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + ink)
  for xb in (722, 737) {
    brk(xb, 319, 347)
    brk(xb, 392, 417)
  }
  // 1% 上下对指箭头
  draw.line(P(819, 290), P(819, 316), stroke: 0.9pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(819, 358), P(819, 344), stroke: 0.9pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(849, 301), text(size: 10pt, fill: ink)[1%])
  // <R> 标注与蓝色向下粗箭头
  draw.line(P(397, 112), P(397, 172), stroke: 2.6pt + blue, mark: (end: "stealth", fill: blue, scale: 0.8))
  draw.content(P(398, 92), text(size: 10.5pt, fill: ink)[⟨#text(style: "italic")[R]⟩])
  // (a) 面板标号
  draw.content(P(900, 398), text(size: 16pt, fill: ink)[(a)])
  // (a) 轴文字
  draw.content(P(32, 208), text(size: 13.5pt, fill: ink, rotate(90deg, reflow: true)[4π R#super[2]|ψ(R)|#super[2]]))
  draw.content(P(75, 437), text(size: 11pt, fill: ink)[0])
  draw.content(P(396, 437), text(size: 11pt, fill: ink)[50])
  draw.content(P(692, 437), text(size: 11pt, fill: ink)[100])
  draw.content(P(827, 437), text(size: 11pt, fill: ink)[230])
  draw.content(P(543, 466), text(size: 11.5pt, fill: ink)[R [Å]])

  // ==================== (b) 面板 ====================
  // 坐标轴
  draw.line(P(77, 516), P(77, 818), stroke: 1.4pt + ink)
  draw.line(P(77, 817), P(545, 817), stroke: 1.2pt + ink)
  // 横轴刻度与数字（0, 5, 10, 15 Å）
  for (tx, lab) in ((78, "0"), (223, "5"), (368, "10"), (506, "15")) {
    draw.line(P(tx, 817), P(tx, 805), stroke: 1.0pt + ink)
    draw.content(P(tx, 833), text(size: 9.5pt, fill: ink)[#lab])
  }
  // 纵轴刻度（短刻线向右）——按原图位置
  for ty in (545, 580, 620, 650, 680, 715, 750, 780) {
    draw.line(P(77, ty), P(86, ty), stroke: 1.0pt + ink)
  }
  // 纵轴数字与标题
  draw.content(P(57, 619), text(size: 9.5pt, fill: ink)[0])
  draw.content(P(48, 816), text(size: 9.5pt, fill: ink)[−10])
  draw.content(P(36, 533), text(size: 10.5pt, fill: ink)[V (R)])
  draw.content(P(43, 572), text(size: 10.5pt, fill: ink)[[ K ]])
  draw.content(P(330, 861), text(size: 10pt, fill: ink)[Internuclear Distance R [Å]])
  // 零势能虚线（灰色长虚线）
  draw.line(P(97, 618), P(536, 618), stroke: (paint: rgb("#8a8a8a"), thickness: 1.4pt, dash: (array: (5.2pt, 2.8pt), phase: 0pt)))
  // 势阱曲线 V(R)（左侧竖直壁 + 深谷 + 上升并入零线）
  let vwell = ((153, 552), (153, 650), (153, 740), (154, 765), (158, 783), (163, 796), (166, 794), (168, 787), (172, 770), (178, 736), (186, 690), (194, 665), (200, 654), (220, 635), (240, 624), (260, 619))
  draw.line(..smooth(vwell).map(p => P(p.at(0), p.at(1))), stroke: 1.25pt + gray)
  // 红色虚线（束缚能位置）
  draw.line(P(326, 650), P(466, 650), stroke: (paint: red, thickness: 1.4pt, dash: (array: (5.0pt, 2.8pt), phase: 0pt)))
  // 放大 1000 倍的远尾曲线
  let vtail = ((322, 817), (335, 815), (345, 808), (352, 798), (360, 793), (370, 766), (380, 742), (390, 721), (400, 703), (410, 692), (420, 679), (430, 670), (440, 664), (450, 657), (460, 651), (470, 648), (480, 645), (490, 642), (500, 640), (510, 639), (520, 637), (530, 636), (540, 635), (555, 634), (580, 633), (600, 633), (612, 633))
  draw.line(..smooth(vtail).map(p => P(p.at(0), p.at(1))), stroke: 1.25pt + gray)
  // 上下对指箭头：零线与红线之间，标 E_b
  draw.line(P(365, 548), P(365, 608), stroke: 0.9pt + ink, mark: (end: "stealth", fill: ink, scale: 0.55))
  draw.line(P(365, 706), P(365, 655), stroke: 0.9pt + ink, mark: (end: "stealth", fill: ink, scale: 0.55))
  // E_b 标注
  draw.content(P(440, 571), text(size: 10.5pt, fill: ink)[E#sub[b] ≃ 10#super[−3] K])
  // X 1000 标注
  draw.content(P(423, 742), text(size: 10.5pt, fill: ink)[X 1000])
  // R_out 与引线
  draw.line(P(461, 650), P(478, 672), stroke: 1.0pt + ink)
  draw.content(P(503, 672), text(size: 10.5pt, fill: ink)[R#sub[out]])
  // (b) 面板标号
  draw.content(P(585, 822), text(size: 15pt, fill: ink)[(b)])
})
