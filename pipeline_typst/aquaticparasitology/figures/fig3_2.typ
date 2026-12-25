// =====================================================================
// 图 3.2  微孢子虫成熟孢子超微结构剖面示意图
// 原图 1250 x 1069 px；坐标沿用原图像素（左上原点，y 向下）。
// 由外向内：外孢壁（exospore）→ 内孢壁（endospore）→ 孢原质；
// 顶部为锚定盘 + 层状极质体，中部为盘旋的极管与细胞核，底部为后泡。
// =====================================================================
#set page(width: 16cm, height: 13.683cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1069
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, bold: false, anchor: "west") = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 0.9pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 0.9pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1pt + rgb("#5a4a3a"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -13.683cm), fill: white, stroke: none)

  // 孢子中心与内外半径
  let cx = 392
  let cy = 530
  let rx = 372
  let ry = 518

  // ===================== 1. 孢壁层（由外向内） =====================
  // 外孢壁：厚壁，棕橙色，带高光与暗边
  ell(cx, cy, rx, ry, fill: rgb("#c9896a"), stroke: rgb("#7e4c30"), sw: 1.6pt)
  ell(cx - 6, cy - 6, rx - 22, ry - 22, fill: rgb("#d9a184"), stroke: rgb("#9a6244"), sw: 1.2pt)
  // 外壁高光弧（左上）
  draw.arc(P(cx, cy), radius: (rx - 14) * u, start: 150deg, stop: 215deg, stroke: 10pt + rgb("#ecc4ae").transparentize(60%))
  // 内孢壁：浅奶油色
  ell(cx, cy, rx - 44, ry - 44, fill: rgb("#f5e6ba"), stroke: rgb("#a88a52"), sw: 1.4pt)
  ell(cx, cy, rx - 62, ry - 62, fill: rgb("#f7ecc4"), stroke: none)
  // 孢原质（淡黄）
  ell(cx, cy, 290, 434, fill: rgb("#f6e2a0"), stroke: rgb("#b89a56"), sw: 1pt)

  // 内膜暗影（右侧与底部）
  draw.arc(P(cx, cy), radius: (rx - 54) * u, start: -30deg, stop: 70deg, stroke: 16pt + rgb("#d9bf8a").transparentize(70%))

  // ===================== 2. 后泡（底部青绿色大泡） =====================
  blob(((110, 760), (150, 680), (260, 630), (400, 630), (520, 680), (560, 770), (540, 880), (470, 950), (350, 972), (220, 950), (140, 880)),
    fill: rgb("#5a9a92"), stroke: 1.2pt + rgb("#2f5e58"))
  blob(((150, 760), (190, 690), (290, 652), (400, 652), (490, 692), (518, 764), (488, 850), (420, 910), (320, 926), (220, 906), (160, 852)),
    fill: rgb("#6faa9f"), stroke: none)
  blob(((200, 780), (250, 720), (350, 696), (440, 720), (470, 776), (430, 840), (340, 864), (250, 840)),
    fill: rgb("#84bcb0"), stroke: none, )

  // ===================== 3. 层状极质体（顶部橙红叠层） =====================
  // 9 层弯月形片层，位于孢子顶部（y 130..390）
  for i in range(9) {
    let y = 148 + i * 28
    let halfw = 288 * calc.sqrt(calc.max(0.05, 1 - ((y - cy) / 434) * ((y - cy) / 434)))
    let pts = ()
    for k in range(15) {
      let t = -1 + k / 7
      pts.push((cx + t * halfw * 0.94, y + 20 - 30 * (1 - t * t) + t * 10))
    }
    draw.line(..smooth(pts, closed: false, n: 5).map(p => P(p.at(0), p.at(1))), stroke: 20pt + rgb("#8a4a34"))
    draw.line(..smooth(pts, closed: false, n: 5).map(p => P(p.at(0), p.at(1))), stroke: 16pt + rgb("#dc9470"))
    draw.line(..smooth(pts, closed: false, n: 5).map(p => P(p.at(0), p.at(1) - 4)), stroke: 5pt + rgb("#f0b898"))
  }
  // 片层之间的小红颗粒
  for i in range(20) {
    let a = i * 2.4
    let yy = 160 + calc.rem(i * 37, 220)
    let xx = cx + calc.cos(a) * 180
    ell(xx, yy, 14, 5, fill: rgb("#e07a56"), stroke: rgb("#8a4a34"), sw: 0.8pt, angle: (i * 23) * 1deg)
  }

  // ===================== 4. 囊泡状极质体（中部紫灰叠层） =====================
  for i in range(4) {
    let y = 392 + i * 34
    let pts = ()
    for k in range(15) {
      let t = -1 + k / 7
      pts.push((cx + t * 282 * 0.94, y + 16 - 24 * (1 - t * t)))
    }
    draw.line(..smooth(pts, closed: false, n: 5).map(p => P(p.at(0), p.at(1))), stroke: 26pt + rgb("#6e5a68"))
    draw.line(..smooth(pts, closed: false, n: 5).map(p => P(p.at(0), p.at(1))), stroke: 21pt + rgb("#9a8292"))
  }
  // 紫灰囊泡上的红色椭圆小体
  for i in range(12) {
    let x = cx - 230 + i * 42
    ell(x, 400 + calc.rem(i, 2) * 60, 16, 6, fill: rgb("#d07a5a"), stroke: rgb("#7a3a2a"), sw: 0.8pt, angle: (i * 11 - 20) * 1deg)
  }

  // ===================== 5. 细胞核（中央偏上，绿色椭圆带细点） =====================
  ell(372, 520, 110, 72, fill: rgb("#a9b890"), stroke: rgb("#6e7a54"), sw: 1.4pt)
  ell(366, 512, 88, 54, fill: rgb("#bcc9a4"), stroke: none)
  for i in range(34) {
    let a = i * 2.4
    let rr = 0.1 + 0.8 * calc.fract(i * 0.618)
    circ(372 + calc.cos(a) * 92 * rr, 520 + calc.sin(a) * 58 * rr, 5, fill: rgb("#84926a"))
  }

  // ===================== 6. 锚定盘与极管（粗紫粉色螺旋管） =====================
  // 锚定盘：顶部帽状结构
  blob(((236, 96), (262, 54), (330, 40), (430, 38), (508, 56), (536, 92), (532, 118), (496, 128), (458, 118), (430, 90), (392, 84), (350, 92), (320, 132), (286, 144), (250, 128)),
    fill: rgb("#b894a8"), stroke: 1.6pt + rgb("#6e4e5e"))
  blob(((262, 96), (300, 72), (380, 66), (450, 74), (484, 98), (440, 100), (382, 92), (322, 100)),
    fill: rgb("#d0b2c2"), stroke: none)

  // 极管：自锚定盘向下盘旋的椭圆螺旋（投影）
  let tube = ()
  let nt = 170
  for k in range(nt) {
    let th = 2.2 + k / (nt - 1) * 45.0
    let y = 100 + (th - 2.2) * 17.4 + 10 * calc.sin(th * 0.5)
    let hw = 286 * calc.sqrt(calc.max(0.04, 1 - ((y - cy) / 434) * ((y - cy) / 434)))
    let x = cx + hw * 0.80 * calc.cos(th)
    tube.push((x, y))
  }
  // 先画深色轮廓，再画亮色管体，最后高光
  draw.line(..tube.map(p => P(p.at(0), p.at(1))), stroke: 19pt + rgb("#6e4e5e"))
  draw.line(..tube.map(p => P(p.at(0), p.at(1))), stroke: 15pt + rgb("#c4a2b4"))
  draw.line(..tube.map(p => P(p.at(0), p.at(1) - 3)), stroke: 4pt + rgb("#e6cdd8"))

  // ===================== 7. 引线与右侧文字标注 =====================
  let lx = 925
  let leader(y1, y2) = draw.line(P(462, y1), P(lx - 4, y2), stroke: 2.2pt + rgb("#1c1c1c"))
  // Exospore
  leader(20, 20)
  T(932, 20, [外孢壁], size: 10.5pt, bold: true)
  // Anchoring disk
  leader(64, 62)
  T(932, 62, [锚定盘], size: 10.5pt, bold: true)
  // Endospore
  draw.line(P(636, 128), P(lx - 4, 128), stroke: 2.2pt + rgb("#1c1c1c"))
  T(932, 128, [内孢壁], size: 10.5pt, bold: true)
  // Lamellar polaroplast
  draw.line(P(350, 196), P(lx - 4, 196), stroke: 2.2pt + rgb("#1c1c1c"))
  T(932, 196, [片层极泡], size: 10.5pt, bold: true)
  // Polar tube
  draw.line(P(404, 446), P(lx - 4, 446), stroke: 2.2pt + rgb("#1c1c1c"))
  T(932, 446, [极丝], size: 10.5pt, bold: true)
  // Nucleus
  draw.line(P(408, 520), P(lx - 4, 520), stroke: 2.2pt + rgb("#1c1c1c"))
  T(932, 520, [细胞核], size: 10.5pt, bold: true)
  // Sporoplasm
  draw.line(P(600, 646), P(lx - 4, 646), stroke: 2.2pt + rgb("#1c1c1c"))
  T(932, 646, [孢质], size: 10.5pt, bold: true)
  // Posterior vacuole
  draw.line(P(398, 892), P(lx - 4, 892), stroke: 2.2pt + rgb("#1c1c1c"))
  T(932, 892, [后液泡], size: 10.5pt, bold: true)
})
