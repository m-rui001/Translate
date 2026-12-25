// =====================================================================
// 图 2.96 —— 白喉毒素的作用机制：A 亚基催化 EF-2 的 ADP-核糖基化，
//             使核糖体延伸停止、蛋白质合成受阻
// 原图：2.96.png（720×540）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 540
#let k = kit(W, H, wcm: 13.5)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let orange = rgb("#e8a050")
#let orange-d = rgb("#a86020")
#let green = rgb("#a8c84a")
#let green-d = rgb("#6a8a20")
#let pink = rgb("#f09080")
#let pink-d = rgb("#c85a48")
#let blue = rgb("#b8e0f0")
#let blue-d = rgb("#5a9ab8")
#let purple = rgb("#9a7ab0")
#let purple-d = rgb("#6a4a80")
#let gray = rgb("#8a8a8a")
#let headc = rgb("#e0d0a0")
#let headd = rgb("#a89060")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部细胞膜（双层圆头，弧形）=================
  // 外圈与内圈小圆沿弧线排列
  for row in (0, 1) {
    for i in range(96) {
      let t = i / 95
      let x = 0 + t * 720
      let y = 168 - 44 * calc.sin(t * calc.pi) + row * 13
      circle(x, y, 5.2, fill: headc, stroke: st(headd, 1.1pt))
    }
  }
  // 疏水尾部（短波浪）
  for i in range(96) {
    let t = i / 95
    let x = t * 720
    let y = 170 - 44 * calc.sin(t * calc.pi)
    draw.line(P(x - 2, y + 5), P(x - 2, y + 11), stroke: st(rgb("#a89060"), 1.2pt))
    draw.line(P(x + 2, y + 5), P(x + 2, y + 11), stroke: st(rgb("#a89060"), 1.2pt))
  }
  // B 亚基（嵌入膜上的橙色块，倾斜）
  let a = -28deg / 1rad
  let rp(x, y) = (150 + x * calc.cos(a) - y * calc.sin(a), 96 + x * calc.sin(a) + y * calc.cos(a))
  let bq = ((-14, -24), (14, -24), (14, 24), (-14, 24)).map(p => rp(p.at(0), p.at(1)))
  pl(bq, fill: rgb("#f4c070"), stroke: st(orange-d, 1.8pt), close: true)
  // B 亚基顶端橙红色片
  let bq2 = ((-14, -24), (14, -24), (14, -10), (-14, -10)).map(p => rp(p.at(0), p.at(1)))
  pl(bq2, fill: rgb("#e87848"), stroke: st(orange-d, 1.4pt), close: true)
  txt(150, 94, [B], size: 10pt, weight: "bold")

  // ================= 左侧：A 亚基与 NAD、EF-2 =================
  // A 亚基（橙色小圆）
  circle(62, 360, 12, fill: rgb("#e0a860"), stroke: st(orange-d, 1.8pt))
  txt(62, 360, [A], size: 9pt, weight: "bold")
  draw.line(P(62, 372), P(62, 390), stroke: st(orange, 3pt))
  // 灰色弯箭头：A 亚基 → EF-2
  curve(((80, 340), (110, 290), (170, 272), (250, 292)), stroke: st(gray, 5pt))
  pl(((268, 300), (250, 286), (252, 306)), fill: gray, stroke: none, close: true)
  // NAD 标注与弧线
  txt(128, 240, [NAD], size: 9pt)
  curve(((160, 252), (196, 268), (230, 280)), stroke: st(gray, 5pt))
  pl(((244, 286), (228, 276), (232, 292)), fill: gray, stroke: none, close: true)

  // EF-2（绿色椭圆）与 ADP-ribose 标注
  let ef = range(24).map(i => {
    let t = i / 24 * 2 * calc.pi
    (296 + 26 * calc.cos(t), 214 + 15 * calc.sin(t) + 3 * calc.sin(2 * t))
  })
  curve(ef, fill: green, stroke: st(green-d, 1.8pt), close: true)
  txt(198, 186, [EF-2], size: 9pt)
  draw.line(P(228, 194), P(270, 206), stroke: st(ink, 1.4pt))
  txt(310, 156, [ADP-ribose], size: 9pt)
  draw.line(P(310, 166), P(306, 196), stroke: st(ink, 1.4pt))

  // 向下箭头：EF-2 → 核糖体
  draw.line(P(270, 238), P(270, 300), stroke: st(gray, 6pt))
  pl(((270, 316), (260, 298), (280, 298)), fill: gray, stroke: none, close: true)

  // ================= 核糖体（大亚基粉 + 小亚基蓝）=================
  // 小亚基（左侧蓝）
  let ss = ((172, 340), (206, 334), (238, 360), (244, 406), (224, 438), (190, 440), (170, 412), (162, 372))
  curve(ss, fill: blue, stroke: st(blue-d, 2.4pt), close: true)
  // 大亚基（右侧粉）
  let ls = ((238, 336), (282, 314), (336, 318), (376, 344), (400, 392), (398, 438), (364, 472),
            (314, 480), (276, 466), (246, 434), (232, 388))
  curve(ls, fill: pink, stroke: st(pink-d, 2.4pt), close: true)
  // 大亚基上的浅色高光
  curve(((270, 344), (312, 334), (350, 352), (368, 380)), stroke: st(rgb("#f8c0b4"), 12pt))
  // 核糖体上带 ADP-核糖的 EF-2（绿椭圆 + 橙小块）
  let ef2 = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    (246 + 24 * calc.cos(t), 350 + 14 * calc.sin(t))
  })
  curve(ef2, fill: green, stroke: st(green-d, 1.6pt), close: true)
  curve(((258, 340), (274, 338), (278, 352), (264, 356)), fill: orange, stroke: st(orange-d, 1.2pt), close: true)
  txt(234, 350, [EF-2], size: 8pt)

  // 核糖体标注
  txt(340, 512, [核糖体], size: 9.2pt)
  draw.line(P(358, 502), P(338, 476), stroke: st(ink, 1.4pt))

  // ================= mRNA（底部波浪灰线）与正在合成的蛋白 =================
  let mr = range(60).map(i => {
    let t = i / 59
    let x = 118 + t * 460
    let y = 446 + 8 * calc.sin(t * 7 * calc.pi)
    (x, y)
  })
  curve(mr, stroke: st(rgb("#7a7a7a"), 3.4pt))
  txt(508, 410, [mRNA], size: 9.2pt)
  draw.line(P(520, 418), P(484, 446), stroke: st(ink, 1.4pt))

  // 蛋白（紫色串珠链，自核糖体顶部伸出）
  let beads = ((392, 330), (382, 314), (392, 296), (406, 280), (396, 262), (410, 246), (424, 232), (414, 214))
  for (i, pt) in beads.enumerate() {
    circle(pt.at(0), pt.at(1), 9, fill: purple, stroke: st(purple-d, 1.8pt))
    circle(pt.at(0) - 3, pt.at(1) - 3, 3, fill: rgb("#c8b0dc"), stroke: none)
  }
  txt(452, 196, [蛋白质], size: 9.2pt)
  draw.line(P(448, 204), P(420, 216), stroke: st(ink, 1.4pt))

  // 延伸停止（右侧灰色弯箭头）
  curve(((398, 388), (438, 372), (466, 352)), stroke: st(gray, 5pt))
  pl(((482, 342), (462, 344), (470, 360)), fill: gray, stroke: none, close: true)
  txt(540, 322, [延伸停止], size: 9.2pt)
})
