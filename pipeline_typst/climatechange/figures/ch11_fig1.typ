// =====================================================================
// 图 11-1 —— 太阳辐射管理（SRM）与二氧化碳移除（CDR）的地球能量收支
// 原图：figures/ch11_fig1.png（1122×623）
// 黄色圆：太阳；绿色半球：地球；淡蓝穹顶：大气层。
// SRM：反射短波（+）、气溶胶/云（+）、下行短波（-）；
// CDR：减少排放/捕获（-）；CO₂ 增温效应（+ 辐射捕获）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1122
#let H = 623
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse, circle, arr, dot) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.circle, kit.arr, kit.dot)
#let u = kit.u

#set page(width: 15.6cm, height: 8.37cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let c-sun = rgb("#f5c518")
#let c-atm = rgb("#cfe8f7")
#let c-earth = rgb("#78b45f")
#let c-earthline = rgb("#2f5a2f")
#let c-red = rgb("#e23b2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 大气层：大椭圆穹顶（仅绘制页面内的上半部分）
  let apts = ()
  for i in range(121) {
    let a = -1.4733 + i * (2.9466 / 120)
    apts.push((570 + 560 * calc.sin(a), 660 - 380 * calc.cos(a)))
  }
  pl(apts, fill: c-atm, stroke: none, close: true)
  // 地球：底部大圆（仅绘制页面内的圆顶，避免圆超出页面边界）
  let epts = ()
  for i in range(121) {
    let a = -0.7195 + i * (1.439 / 120)
    epts.push((570 + 580 * calc.sin(a), 1060 - 580 * calc.cos(a)))
  }
  pl(epts, fill: c-earth, stroke: none, close: true)
  pl(epts, stroke: st(c-earthline, 2.2pt))

  // 太阳与光芒
  circle(205, 118, 52, fill: c-sun, stroke: st(rgb("#d9a400"), 1.5pt))
  for i in range(14) {
    let a = i * 2 * calc.pi / 14
    let r1 = 62
    let r2 = 78
    ln((205 + r1 * calc.cos(a), 118 + r1 * calc.sin(a)), (205 + r2 * calc.cos(a), 118 + r2 * calc.sin(a)), stroke: st(c-sun, 2.2pt))
  }

  // 太阳入射短波箭头（多段颜色）
  let solar = ((295, 205), (430, 505))
  let segs = ((rgb("#e8842a"), 0.0, 0.25), (rgb("#f5c518"), 0.25, 0.5), (rgb("#4fb07a"), 0.5, 0.75), (rgb("#2f9fc0"), 0.75, 1.0))
  for s in segs {
    let t0 = s.at(1)
    let t1 = s.at(2)
    let a = (295 + (430 - 295) * t0, 205 + (505 - 205) * t0)
    let b = (295 + (430 - 295) * t1, 205 + (505 - 205) * t1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(s.at(0), 3.0pt), mark: if t1 == 1.0 { (end: "stealth", scale: 0.85, fill: s.at(0)) } else { none })
  }

  // 反射短波箭头（绿→青，向上）
  draw.line(P(295, 355), P(360, 250), stroke: st(rgb("#3fa86a"), 3.0pt))
  draw.line(P(360, 250), P(425, 140), stroke: st(rgb("#2f8fb8"), 3.0pt), mark: (end: "stealth", scale: 0.9, fill: rgb("#2f8fb8")))

  // 气溶胶/云灰色颗粒
  for k in range(78) {
    let a = k * 2.399
    let r = 44 * calc.sqrt(k / 78.0)
    let x = 300 + r * calc.cos(a) * 1.15
    let y = 300 + r * calc.sin(a) * 0.75
    dot(x, y, 6.0, fill: rgb("#9a9a9a"))
  }

  // 上行长波（红，粗）
  draw.line(P(580, 505), P(730, 310), stroke: st(c-red, 3.4pt))
  draw.line(P(730, 310), P(890, 118), stroke: st(c-red, 3.4pt), mark: (end: "stealth", scale: 0.9, fill: c-red))
  // 被捕获/下行长波
  draw.line(P(880, 310), P(835, 400), stroke: st(c-red, 3.0pt))
  draw.line(P(835, 400), P(785, 500), stroke: st(c-red, 3.0pt), mark: (end: "stealth", scale: 0.9, fill: c-red))

  // 温室气体粉色颗粒
  for k in range(68) {
    let a = k * 2.399
    let r = 52 * calc.sqrt(k / 68.0)
    let x = 760 + r * calc.cos(a) * 1.25
    let y = 320 + r * calc.sin(a) * 0.85
    dot(x, y, 6.5, fill: rgb("#e8a0b0"))
  }

  // 标注文字
  txt(120, 190, [太阳通量], size: 8.4pt, weight: "bold", anchor: "west")
  txt(410, 118, [反射短波], size: 8.4pt, weight: "bold", anchor: "west")
  txt(410, 148, [\+ under SRM], size: 7.8pt, style: "italic", anchor: "west")
  txt(345, 290, [气溶胶/云], size: 8.4pt, weight: "bold", anchor: "west")
  txt(345, 318, [\+ under SRM], size: 7.8pt, style: "italic", anchor: "west")
  txt(35, 445, [下行短波], size: 8.4pt, weight: "bold", anchor: "west")
  txt(185, 472, [\- under SRM], size: 7.8pt, style: "italic", anchor: "west")
  txt(535, 385, [上行长波], size: 8.4pt, weight: "bold", anchor: "west")
  txt(835, 150, [发射长波], size: 8.4pt, weight: "bold", anchor: "west")
  txt(858, 178, [\- under CO₂], size: 7.8pt, style: "italic", anchor: "west")
  txt(858, 204, [\+ under CDR], size: 7.8pt, style: "italic", anchor: "west")
  txt(815, 300, [温室气体], size: 8.4pt, weight: "bold", anchor: "west")
  txt(825, 326, [\+ under CO₂], size: 7.8pt, style: "italic", anchor: "west")
  txt(825, 352, [\- under CDR], size: 7.8pt, style: "italic", anchor: "west")
  txt(835, 455, [捕获长波], size: 8.4pt, weight: "bold", anchor: "west")
  txt(840, 482, [\+ under CO₂], size: 7.8pt, style: "italic", anchor: "west")
  txt(840, 508, [\- under CDR], size: 7.8pt, style: "italic", anchor: "west")
})
