// =====================================================================
// 图 8-16 —— Site 690 钻孔 167–174 mbsf 的 δ¹³C、Fe 与 Ca 剖面
// 原图：figures/ch8_fig16.png（1181×1022）
// 左：δ¹³C（‰，0–3）；中：Fe（cps，500–2500）；右：Ca（cps，6000–12000）。
// 三条曲线为 XRF 扫描连续记录；右侧竖轴为深度（mbsf）；
// 灰色层标注“Base”（~170.5–171.1 mbsf）；数字 1–11 为峰位编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1181
#let H = 1022
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let yT = 130
#let yB = 995
#let Yd(d) = yT + (d - 166.5) * (yB - yT) / 7.5

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部灰色标题带
  rect(6, 4, 1040, 74, fill: rgb("#d9d9d9"), stroke: st(ink, 1.4pt))
  txt(520, 40, [690 站位], size: 22pt, weight: "bold")

  // 三个面板的边界
  let p1x0 = 60
  let p1x1 = 352
  let p2x0 = 352
  let p2x1 = 668
  let p3x0 = 668
  let p3x1 = 990
  for (x0, x1) in ((p1x0, p1x1), (p2x0, p2x1), (p3x0, p3x1)) {
    ln((x0, yT), (x0, yB), stroke: st(ink, 1.2pt))
  }
  ln((p1x0, yT), (p3x1, yT), stroke: st(ink, 1.2pt))
  ln((p1x0, yB), (p3x1, yB), stroke: st(ink, 1.2pt))
  ln((p3x1, yT), (p3x1, yB), stroke: st(ink, 1.2pt))

  // 顶部各面板标题与刻度
  txt((p1x0 + p1x1) / 2, 96, [δ¹³C (‰)], size: 11pt)
  txt((p2x0 + p2x1) / 2, 96, [Fe（cps）], size: 11pt)
  txt((p3x0 + p3x1) / 2, 96, [Ca（cps）], size: 11pt)
  txt(1020, 120, [mbsf], size: 10pt)

  // δ13C 轴（-0.5..3）
  let X1(v) = p1x0 + (v + 0.5) * (p1x1 - p1x0) / 3.5
  for v in (-0.5, 0, 1, 2, 3) {
    let x = X1(v)
    ln((x, yT), (x, yT - 8), stroke: st(ink, 0.8pt))
    txt(x, 112, if v == 0 { "0" } else if v == -0.5 { "-0.5" } else { str(v) }, size: 8.0pt)
  }
  // Fe 轴（0..3000，标 500/1500/2500）
  let X2(v) = p2x0 + (v - 0) * (p2x1 - p2x0) / 3000.0
  for v in (500, 1500, 2500) {
    ln((X2(v), yT), (X2(v), yT - 8), stroke: st(ink, 0.8pt))
    txt(X2(v), 112, str(v), size: 8.0pt)
  }
  // Ca 轴（6000..12000）
  let X3(v) = p3x0 + (v - 6000) * (p3x1 - p3x0) / 6000.0
  for v in (6000, 8000, 10000, 12000) {
    ln((X3(v), yT), (X3(v), yT - 8), stroke: st(ink, 0.8pt))
    txt(X3(v), 112, str(v), size: 8.0pt)
  }
  // 右侧深度刻度
  for d in range(167, 175) {
    ln((p3x1, Yd(d)), (p3x1 + 8, Yd(d)), stroke: st(ink, 0.8pt))
    txt(p3x1 + 14, Yd(d), str(d), size: 9.0pt, anchor: "west")
  }

  // ---- δ13C 曲线（左）----
  let c1 = ((166.5, 1.75), (167, 1.55), (167.5, 1.65), (168, 1.35), (168.5, 1.4), (169, 1.25), (169.5, 1.55), (170, 1.25), (170.3, 1.15), (170.5, 1.65), (170.6, 1.9), (170.8, 1.85), (171.1, 1.25), (171.3, 1.8), (171.6, 2.1), (172, 2.2), (172.5, 2.05), (173, 1.85), (173.5, 2.25), (174, 2.35))
  let pts1 = ()
  for i in range(0, 601) {
    let d = 166.5 + i * 7.5 / 600.0
    let v = c1.at(0).at(1)
    for k in range(c1.len() - 1) {
      let (d0, v0) = c1.at(k)
      let (d1, v1) = c1.at(k + 1)
      if d >= d0 and d <= d1 { v = v0 + (v1 - v0) * (d - d0) / (d1 - d0) }
    }
    v += 0.09 * calc.sin(i * 2.1) + 0.06 * calc.sin(i * 4.7 + 0.4) + 0.04 * calc.sin(i * 8.3)
    pts1.push((X1(v), Yd(d)))
  }
  pl(pts1, stroke: st(ink, 1.2pt))
  // Base 灰色带（170.55–171.1）与文字
  rect(X1(-0.5), Yd(170.55), p1x1, Yd(171.1), fill: rgb("#9a9a9a"), stroke: none)
  txt((X1(0.2) + X1(1.2)) / 2, Yd(170.78), [基线], size: 10pt)
  for x in (X1(0.0), X1(0.55), X1(1.05)) {
    txt(x, Yd(170.98), [?], size: 10pt, fill: white)
  }
  // 左侧斜向引线（层界/取样层位）
  for (d, xa) in ((166.9, 0), (167.25, 0), (167.55, 0), (167.95, 0), (168.35, 0), (168.55, 0), (168.85, 0), (169.1, 0), (169.5, 0), (169.75, 0)) {
    let yy = Yd(d)
    draw.line(P(6, yy - 40), P(X1(1.5), yy), stroke: st(luma(120), 0.5pt))
  }
  // 横向浅灰层位线
  for (d, xa, xb) in ((167.4, p1x0, p1x1), (168.1, p1x0, p1x1), (168.6, p1x0, p2x1), (169.35, p1x0, p2x1), (170.35, p1x0, p2x1)) {
    draw.line(P(xa, Yd(d)), P(xb, Yd(d)), stroke: st(luma(150), 0.8pt))
  }

  // ---- Fe 曲线（中）----
  let c2 = ((166.5, 450), (167, 380), (167.5, 420), (168, 360), (168.5, 380), (168.8, 420), (169.0, 700), (169.2, 900), (169.5, 950), (169.8, 1300), (170.0, 1600), (170.2, 2200), (170.4, 2700), (170.45, 2950), (170.6, 2600), (170.8, 2000), (171.0, 2300), (171.2, 1900), (171.5, 2100), (171.8, 1700), (172.0, 1900), (172.3, 1400), (172.6, 1700), (172.8, 1600), (173.0, 2300), (173.2, 1500), (173.4, 2100), (173.6, 1700), (173.8, 2600), (174.0, 2900))
  let pts2 = ()
  for i in range(0, 601) {
    let d = 166.5 + i * 7.5 / 600.0
    let v = c2.at(0).at(1)
    for k in range(c2.len() - 1) {
      let (d0, v0) = c2.at(k)
      let (d1, v1) = c2.at(k + 1)
      if d >= d0 and d <= d1 { v = v0 + (v1 - v0) * (d - d0) / (d1 - d0) }
    }
    v += 0.10 * v * calc.sin(i * 2.9) + 60 * calc.sin(i * 6.1 + 0.8)
    pts2.push((X2(calc.max(0, calc.min(3000, v))), Yd(d)))
  }
  pl(pts2, stroke: st(ink, 1.1pt))
  // Fe 峰编号 1..6?
  let fe_labs = ((170.42, 2950, "1", -12, -8), (170.18, 2300, "2", -8, -10), (169.85, 1400, "3", -10, -10), (169.55, 1000, "4", -10, -12), (169.25, 950, "5", -10, -12), (168.95, 700, "6?", -12, -12))
  for (d, v, lab, dx, dy) in fe_labs {
    txt(X2(v) + dx, Yd(d) + dy, lab, size: 9.0pt)
  }
  txt(X2(380) + 16, Yd(166.75), [11], size: 9.0pt)

  // ---- Ca 曲线（右）----
  let c3 = ((166.5, 9300), (167, 9200), (167.5, 8600), (168, 8800), (168.5, 9600), (169, 9400), (169.6, 8800), (169.8, 8000), (170.0, 7200), (170.2, 6500), (170.4, 6300), (170.55, 6800), (170.75, 6900), (171.0, 8300), (171.3, 8700), (171.7, 8100), (172.0, 8400), (172.5, 7800), (173.0, 8300), (173.5, 7900), (174.0, 8200))
  let pts3 = ()
  let pts3s = ()
  for i in range(0, 601) {
    let d = 166.5 + i * 7.5 / 600.0
    let v = c3.at(0).at(1)
    for k in range(c3.len() - 1) {
      let (d0, v0) = c3.at(k)
      let (d1, v1) = c3.at(k + 1)
      if d >= d0 and d <= d1 { v = v0 + (v1 - v0) * (d - d0) / (d1 - d0) }
    }
    let vv = v + 0.09 * v * calc.sin(i * 3.4) + 450 * calc.sin(i * 7.3 + 0.3) + 260 * calc.sin(i * 11.7 + 1.2)
    pts3.push((X3(calc.max(6000, calc.min(12000, vv))), Yd(d)))
    let vs = v + 0.02 * v * calc.sin(i * 0.4)
    pts3s.push((X3(calc.max(6000, calc.min(12000, vs))), Yd(d)))
  }
  pl(pts3, stroke: st(luma(90), 0.7pt))
  pl(pts3s, stroke: st(ink, 1.4pt))
  // Ca 峰编号 1..11
  let ca_labs = ((170.35, 6300, "1", -10, 2), (170.15, 6800, "2", -10, -2), (169.9, 7200, "3", -12, 0), (169.55, 8000, "4", -12, 0), (169.25, 8700, "5", -12, 0), (169.0, 9200, "6", -14, 0), (168.65, 9600, "7", -10, 0), (168.4, 9800, "8", -10, 0), (168.05, 10000, "9", -10, 0), (167.75, 9800, "10", -16, 0), (167.45, 9600, "11", -16, 0))
  for (d, v, lab, dx, dy) in ca_labs {
    txt(X3(v) + dx, Yd(d) + dy, lab, size: 8.6pt)
  }
  // 图例（右面板）
  ln((800, 555), (830, 555), stroke: st(luma(90), 0.9pt))
  txt(838, 555, [Ca], size: 8.0pt, anchor: "west")
  ln((800, 585), (830, 585), stroke: st(ink, 1.4pt))
  txt(838, 585, [5 点滑动], size: 8.0pt, anchor: "west")
  txt(838, 606, [平均], size: 8.0pt, anchor: "west")

  // 左下角来源
  txt(6, 1008, [—（引自 Bains 等，1999）], size: 8.4pt, anchor: "west")
})
