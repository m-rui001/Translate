// =====================================================================
// 图 9-17 —— 岩石露头层理照片与磁化率（MS）旋回信号
// 原图：figures/ch9_fig17.png（1200×635）
// 上部 (c)：露头照片示意（灰色岩层、斜向层理；红/蓝/黄线标出层位，
// 白圈 e/E 标出取样/层位）；下部：MS 曲线（黑）与短偏心率（蓝）、
// 长偏心率（棕）信号，绿色箭头连接剖面与曲线。照片以矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 635
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, curve, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve, kit.circle)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3f5fa8")
#let c-red = rgb("#a8503a")
#let c-yel = rgb("#e8c83a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上部露头照片（矢量示意） ============
  rect(78, 8, 1045, 360, fill: rgb("#8a9088"), stroke: st(ink, 1.0pt))
  // 岩层斜向条带（深灰/浅灰交替）
  for i in range(26) {
    let y = 8 + i * 14.0
    let shade = if calc.rem(i, 3) == 0 { rgb("#6f756f") } else if calc.rem(i, 3) == 1 { rgb("#9aa09a") } else { rgb("#7f867f") }
    draw.line(P(80, y), P(1043, y + 205), stroke: (paint: shade.transparentize(30%), thickness: 9pt + 3pt * calc.sin(i * 0.9)))
  }
  // 风化裂隙/深色斑块
  for k in range(28) {
    let x = 90 + k * 34
    let y = 20 + calc.rem(k * 73, 320)
    draw.line(P(x, y), P(x + 40, y + 80), stroke: (paint: rgb("#5a605a").transparentize(55%), thickness: 2.4pt))
  }
  // 粗红线（长偏心率信号层位，弧形）
  curve(((95, 130), (180, 90), (340, 48), (520, 38), (700, 52), (860, 105), (975, 172)), stroke: st(c-red, 5pt))
  // 蓝线（短偏心率信号层位）
  curve(((82, 138), (200, 168), (360, 205), (560, 236), (760, 272), (930, 300), (1040, 322)), stroke: st(c-blue, 4pt))
  // 黄色虚线层理
  for seg in (((120, 238), (250, 275)), ((300, 286), (520, 320)), ((560, 330), (780, 356))) {
    draw.line(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), stroke: st(c-yel, 4pt, dash: "dashed"))
  }
  // 白圈 e / E
  for (x, y, lab, r) in ((180, 150, "e", 20), (340, 200, "e", 20), (598, 228, "e", 20), (805, 236, "e", 20), (975, 262, "e", 20), (585, 112, "E", 31)) {
    circle(x, y, r, fill: white, stroke: st(luma(140), 0.8pt))
    txt(x, y, lab, size: 13pt, fill: rgb("#6a3d8f"))
  }
  // (c)
  txt(1006, 30, [(c)], size: 15pt, fill: c-yel, weight: "bold")

  // ============ 下部曲线 ============
  let gx0 = 78
  let gx1 = 1100
  let gyT = 392
  let gyB = 565
  let X(d) = gx0 + (d - 69.7) * (gx1 - gx0) / 5.7  // 深度 69.7 → 64.0（向右倒序）
  let Y(v) = gyB - (v + 1.5) * (gyB - gyT) / 4.0
  // 坐标轴
  ln((gx0, gyT), (gx0, gyB), stroke: st(ink, 1.0pt))
  ln((gx0, gyB), (gx1, gyB), stroke: st(ink, 1.2pt))
  for i in range(-6, 10) {
    let v = i * 0.5
    if calc.rem(i, 2) == 0 {
      ln((gx0, Y(v)), (gx0 - 6, Y(v)), stroke: st(ink, 0.8pt))
      txt(gx0 - 12, Y(v), if v == 0.0 { "0" } else if v < 0 { "-" + str(calc.round(-v, digits: 0)) } else { str(calc.round(v, digits: 0)) }, size: 8pt, anchor: "east")
    }
  }
  txt(30, 478, [MS（SI×10⁻⁵）], size: 9pt, angle: 90deg)
  // 深度轴刻度（向右递减 69→64）
  for d in range(64, 70) {
    let x = X(d)
    ln((x, gyB), (x, gyB + 10), stroke: st(ink, 0.9pt))
    txt(x, gyB + 24, str(d), size: 9pt)
  }
  // 小刻度
  for i in range(0, 58) {
    let d = 69.7 - i * 0.1
    ln((X(d), gyB), (X(d), gyB + 4), stroke: st(ink, 0.6pt))
  }
  txt(600, gyB + 50, [深度（m）], size: 10pt)

  // 黑色 MS 高频曲线
  let ms = ()
  for i in range(0, 900) {
    let d = 69.7 - i * 5.7 / 900.0
    let v = 0.3 * calc.sin(d * 25.0) + 0.25 * calc.sin(d * 61.0 + 0.4) + 0.38 * calc.sin(d * 13.0 + 1.2) + 0.25 * calc.sin(d * 4.3)
    // 调制包络
    v *= 0.6 + 0.5 * calc.abs(calc.sin(d * 8.3 + 0.5))
    ms.push((X(d), Y(calc.max(-1.3, calc.min(1.7, v)))))
  }
  pl(ms, stroke: st(ink, 1.1pt))

  // 蓝色短偏心率信号（周期约 100 kyr → 对应 ~0.9 m）
  let short = ()
  for i in range(0, 600) {
    let d = 69.7 - i * 5.7 / 600.0
    let v = 0.25 + 0.85 * calc.sin((d - 64.0) * 2 * calc.pi / 0.95 + 0.4)
    short.push((X(d), Y(v)))
  }
  pl(short, stroke: st(c-blue, 3.4pt))

  // 棕色长偏心率信号（周期约 400 kyr → 对应 ~3.8 m）
  let long = ()
  for i in range(0, 600) {
    let d = 69.7 - i * 5.7 / 600.0
    let v = -0.55 + 1.35 * calc.sin((d - 64.0) * 2 * calc.pi / 4.2 + 0.8)
    long.push((X(d), Y(v)))
  }
  pl(long, stroke: st(c-red, 4.6pt))

  // 绿色箭头：从露头取样位置指向曲线
  let gpos = ((150, 190), (250, 240), (360, 280), (470, 300), (570, 310), (690, 315), (790, 320), (900, 330), (1010, 340))
  for p in gpos {
    let x = p.at(0)
    ln((x, 362), (x + 30, gyB - 20), stroke: st(rgb("#4a8a4a"), 0.9pt), mark: (end: "stealth", scale: 0.6, fill: rgb("#4a8a4a")))
  }

  // 右侧文字与箭头
  txt(1130, 390, [短偏心率周期], size: 11pt, fill: c-blue, anchor: "west")
  txt(1130, 412, [信号], size: 11pt, fill: c-blue, anchor: "west")
  ln((1150, 430), (1095, 448), stroke: st(c-blue, 1.2pt), mark: (end: "stealth", scale: 0.7, fill: c-blue))
  txt(1130, 520, [长偏心率周期], size: 11pt, fill: c-red, anchor: "west")
  txt(1130, 542, [信号], size: 11pt, fill: c-red, anchor: "west")
  ln((1150, 538), (1090, 555), stroke: st(c-red, 1.2pt), mark: (end: "stealth", scale: 0.7, fill: c-red))
})
