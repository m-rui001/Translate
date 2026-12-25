// 图 2.32 —— 拟合的人口统计模型：非洲与欧洲群体的近期增长、OAA 瓶颈与欧洲二次瓶颈
// 原图 1890×722
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1890
#let H = 722
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let green = rgb("#1f9d55")
  let red = rgb("#d9382b")
  let greyc = rgb("#9a9a9a")
  // 左图
  txt(410, 30, "Population Size", size: 9pt)
  // 斜轴（时间）
  txt(60, 55, "Past", size: 8pt)
  ln((20, 140), (20, 650), stroke: st(ink, 0.8pt))
  arr((20, 640), (60, 680), col: ink, t: 0.8pt, scale: 0.4)
  txt(45, 690, "Today", size: 8pt)
  txt(150, 65, "Time (kya)", size: 8pt, anchor: "west")
  for (y, lab) in ((120, "51"), (360, "23"), (490, "5.1")) {
    ln((20, y), (700, y), stroke: st(rgb("#888888"), 0.6pt, dash: "dashed"))
    txt(18, y + 20, lab, size: 8pt)
  }
  txt(30, 110, "OOA split and bottleneck", size: 8pt)
  txt(30, 345, "European second bottleneck,", size: 8pt)
  txt(30, 370, "growth begins", size: 8pt)
  txt(30, 475, "Accelerated growth begins", size: 8pt)
  // 非洲（绿）与欧洲（红）柱状人口大小曲线
  // 绿色基底
  pl(((100, 650), (420, 650), (420, 345), (455, 260), (465, 120), (470, 60), (475, 120), (490, 320), (520, 560), (560, 650)), fill: green, stroke: st(green, 0.5pt), close: true)
  pl(((475, 650), (700, 650), (700, 595), (490, 590), (480, 650)), fill: red, stroke: st(red, 0.5pt), close: true)
  // 灰色竖框
  rect(462, 60, 482, 400, fill: rgb("#b0b0b0").transparentize(35%), stroke: st(rgb("#666666"), 0.5pt))
  txt(430, 670, "Africans (Nₑ=424,000)", size: 8pt)
  txt(760, 670, "Europeans (Nₑ=512,000)", size: 8pt)
  // 右图 inset
  let bx = 930
  let by = 560
  ln((bx, by), (bx + 560, by), stroke: st(ink, 0.8pt))
  ln((bx, by), (bx, 110), stroke: st(ink, 0.8pt))
  for (i, lab) in ("10⁰", "10²", "10⁴", "10⁵", "10⁶").enumerate() {
    let y = by - i * 100
    txt(bx - 12, y, lab, size: 6pt, anchor: "east")
  }
  for (i, lab) in ("10⁰", "10²", "10³", "10⁵").enumerate() {
    let x = bx + i * 160
    txt(x, by + 18, lab, size: 6pt)
  }
  txt(bx - 48, 340, "Number of sites", size: 6.5pt, angle: 90deg)
  txt(bx + 280, 620, "Minor allele counts in population", size: 7pt)
  let bl = rgb("#2b6cb0")
  let rd = rgb("#d9382b")
  let c1 = ()
  let c2 = ()
  for i in range(60) {
    let t = i / 59.0
    let x = bx + 30 + t * 500
    c1.push((x, 140 + 300 * t + 18 * calc.sin(i * 1.7)))
    c2.push((x, 165 + 360 * t + 22 * calc.sin(i * 2.3)))
  }
  curve(c1, stroke: st(bl, 1.4pt))
  curve(c2, stroke: st(rd, 1.4pt))
  txt(1180, 240, "A.A. (model", size: 8pt, fill: bl)
  txt(1210, 275, "and data)", size: 8pt, fill: bl)
  txt(1020, 400, "E.A (model", size: 8pt, fill: rd)
  txt(1050, 435, "and data)", size: 8pt, fill: rd)
})
