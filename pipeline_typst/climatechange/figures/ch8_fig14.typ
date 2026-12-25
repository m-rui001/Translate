// =====================================================================
// 图 8-14 —— PETM 期间 δ¹³C、δ¹¹B 与 B/Ca 的多站位记录
// 原图：figures/ch8_fig14.png（886×1063）
// 上：全岩 δ¹³C（1209 绿、1263 棕、690 蓝）在 PETM 开始后 0–40 kyr
// 出现约 −3‰ 负偏；中：有孔虫 δ¹¹B 散点；下：B/Ca（μmol/mol）散点。
// 各站点点位按原图分布与趋势重建，含误差棒。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 886
#let H = 1063
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 12.36cm, height: 13.29cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")

#let c-green = rgb("#3faa5a")
#let c-brown = rgb("#8a7a2a")
#let c-blue = rgb("#2c4f9a")
#let c-red = rgb("#d62728")
#let c-pink = rgb("#e88a8a")
#let c-lblue = rgb("#6f9ad8")

#let x0 = 82
#let x1 = 870
#let X(t) = x0 + (t + 100) * (x1 - x0) / 460.0

#let interp(pts, t) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (a0, v0) = pts.at(i)
    let (a1, v1) = pts.at(i + 1)
    if t >= a0 and t <= a1 { v = v0 + (v1 - v0) * (t - a0) / (a1 - a0) }
  }
  v
}

// 上面板曲线控制点（时间 kyr，δ13C ‰）
#let g1209 = ((-100, 2.35), (-80, 2.45), (-50, 2.5), (-30, 2.45), (-15, 2.55), (-8, 2.4), (-2, 1.0), (5, 0.2), (12, -0.1), (20, -0.25), (30, -0.15), (40, 0.1), (55, 0.35), (70, 0.85), (85, 1.15), (100, 1.3), (120, 1.55), (150, 1.65), (180, 1.7), (210, 1.65), (250, 1.6), (300, 1.65), (350, 1.62))
#let b1263 = ((-100, 2.1), (-80, 2.2), (-50, 2.15), (-25, 2.15), (-15, 1.7), (-8, 2.3), (-2, 1.05), (4, 0.1), (10, -0.1), (15, -0.2), (22, -0.55), (30, -0.85), (40, -0.8), (50, -0.6), (60, -0.35), (70, 0.25), (80, 0.75), (90, 0.95), (105, 1.25), (125, 1.45), (150, 1.55), (180, 1.68), (210, 1.72), (260, 1.65))
#let r690 = ((-100, 2.05), (-70, 2.1), (-40, 2.2), (-20, 2.05), (-10, 2.15), (-5, 1.6), (0, 0.95), (6, 0.65), (12, 0.25), (18, 0.3), (25, 0.15), (32, 0.0), (40, 0.15), (48, 0.45), (56, 0.2), (63, -0.05), (70, 0.2), (78, 0.55), (88, 0.85), (100, 1.1), (115, 1.15), (130, 1.4), (150, 1.6), (175, 1.7), (210, 1.7), (260, 1.6), (300, 1.75), (320, 1.55), (340, 1.62), (360, 1.72), (375, 2.2), (385, 1.7), (395, 2.1), (405, 1.75), (415, 2.15), (430, 1.6))

// 面板 y 映射
#let Y1(v) = 310 - (v + 1.5) * (310 - 14) / 4.5
#let Y2(v) = 625 - (v - 13) * (625 - 335) / 3.0
#let Y3(v) = 1005 - v * (1005 - 660) / 100.0

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上面板：δ13C =================
  rect(82, 14, 870, 310, stroke: st(ink, 0.9pt))
  for v in (-1, 0, 1, 2, 3) {
    let y = Y1(v)
    txt(74, y, if v == 0 { "0" } else { str(v) }, size: 8.6pt, anchor: "east")
  }
  txt(24, 162, [全岩 δ¹³C（‰，V-PDB）], size: 9.0pt, angle: 90deg)
  // 曲线
  let drawline(ctrl, col, t: 1.5pt) = {
    let pts = ()
    for i in range(0, 531) {
      let tt = -100 + i * 1.0
      if tt <= 350 or ctrl == r690 {
        if tt >= ctrl.at(0).at(0) and tt <= ctrl.at(ctrl.len() - 1).at(0) {
          pts.push((X(tt), Y1(interp(ctrl, tt) + 0.05 * calc.sin(tt * 0.9))))
        }
      }
    }
    pl(pts, stroke: st(col, t))
  }
  drawline(g1209, c-green)
  drawline(b1263, c-brown)
  drawline(r690, c-blue)
  // 箭头（橙色）
  let c-orange = rgb("#e08a2a")
  ln((145, Y1(0.0)), (215, Y1(0.25)), stroke: st(c-orange, 2.6pt), mark: (end: "stealth", scale: 0.8, fill: c-orange))
  ln((275, Y1(-0.55)), (215, Y1(-0.1)), stroke: st(c-orange, 2.6pt), mark: (end: "stealth", scale: 0.8, fill: c-orange))
  ln((430, Y1(-0.6)), (350, Y1(-0.55)), stroke: st(c-orange, 2.6pt), mark: (end: "stealth", scale: 0.8, fill: c-orange))
  // 图例
  for (i, (col, lab)) in ((0, (c-green, "1209 站位")), (1, (c-brown, "1263 站位")), (2, (c-blue, "690 站位"))) {
    let y = 222 + i * 30
    ln((560, y), (630, y), stroke: st(col, 2.4pt))
    txt(640, y, lab, size: 9.0pt, anchor: "west")
  }
  // 上面板 x 轴刻度（框内）
  for t in (-100, -50, 0, 50, 100, 150, 200, 250, 300) {
    if t != -100 { ln((X(t), 310), (X(t), 303), stroke: st(ink, 0.7pt)) }
  }

  // ================= 中面板：δ11B =================
  rect(82, 335, 870, 625, stroke: st(ink, 0.9pt))
  for v in (13, 14, 15, 16) {
    txt(884, Y2(v), str(v), size: 8.6pt, anchor: "west")
  }
  txt(868, 480, [δ¹¹B（‰，SRM-951）], size: 9.0pt, angle: 90deg)
  // 散点 + 误差棒（4 类）
  let pts2 = ((-5, 15.6, 0.5), (2, 15.5, 0.45), (8, 14.7, 0.4), (12, 15.3, 0.15), (20, 14.5, 0.5), (26, 14.0, 0.4), (36, 14.75, 0.35), (48, 13.9, 0.4), (58, 14.7, 0.45), (65, 13.6, 0.5), (75, 15.2, 0.3), (82, 14.7, 0.4), (95, 15.3, 0.45), (105, 14.9, 0.25), (112, 15.1, 0.55), (120, 15.4, 0.4), (128, 14.8, 0.5), (135, 15.2, 0.35), (158, 15.7, 0.5), (162, 15.1, 0.4), (180, 15.7, 0.5), (205, 15.6, 0.35), (218, 15.3, 0.3), (225, 15.2, 0.4), (245, 14.6, 0.5))
  for p in pts2 {
    let (t, v, e) = p
    draw.line(P(X(t), Y2(v - e)), P(X(t), Y2(v + e)), stroke: st(luma(90), 0.8pt))
    circle(X(t), Y2(v), 4.5, fill: c-red, stroke: none)
  }
  // 少量 × 与空心方块
  for (t, v) in ((20, 15.45), (55, 14.2), (65, 14.4), (75, 15.9)) {
    ln((X(t) - 4, Y2(v) - 4), (X(t) + 4, Y2(v) + 4), stroke: st(c-pink, 1.3pt))
    ln((X(t) - 4, Y2(v) + 4), (X(t) + 4, Y2(v) - 4), stroke: st(c-pink, 1.3pt))
  }
  for (t, v, e) in ((5, 14.05, 0.4), (40, 15.35, 0.35)) {
    rect(X(t) - 5, Y2(v) - 5, X(t) + 5, Y2(v) + 5, stroke: st(c-red, 1.2pt), fill: none)
    draw.line(P(X(t), Y2(v - e)), P(X(t), Y2(v + e)), stroke: st(luma(90), 0.7pt))
  }
  // 图例
  circle(560, 558, 5, fill: c-red, stroke: none)
  txt(575, 558, [1209 站位], size: 8.6pt, anchor: "west")
  txt(620, 558, [M. vel], size: 8.0pt, anchor: "west")
  ln((557, 584), (565, 592), stroke: st(c-pink, 1.3pt)); ln((565, 584), (557, 592), stroke: st(c-pink, 1.3pt))
  txt(575, 588, [1263 站位 M. vel], size: 8.6pt, anchor: "west")
  rect(557, 609, 567, 619, stroke: st(c-red, 1.2pt), fill: none)
  txt(575, 614, [865 站位 M. vel], size: 8.6pt, anchor: "west")
  txt(78, 480, [−1], size: 8.6pt, anchor: "east")

  // ================= 下面板：B/Ca =================
  rect(82, 660, 870, 1005, stroke: st(ink, 0.9pt))
  for v in range(0, 101, step: 20) {
    txt(74, Y3(v), str(v), size: 8.6pt, anchor: "east")
  }
  txt(26, 850, [B/Ca（μmol/mol）], size: 9.0pt, angle: 90deg)
  // 蓝色圆点（实心与空心）
  for k in range(46) {
    let t = -95 + k * 9 + 5 * calc.sin(k * 1.7)
    let base = 45 - 0.08 * t + 10 * calc.exp(-0.5 * calc.pow((t - 10) / 35, 2)) * -1
    let v = 38 + 8 * calc.sin(k * 1.3) - 14 * calc.exp(-0.5 * calc.pow((t - 15) / 35, 2))
    let e = 4 + 2 * calc.abs(calc.sin(k))
    draw.line(P(X(t), Y3(v - e)), P(X(t), Y3(v + e)), stroke: st(luma(110), 0.7pt))
    if calc.rem(k, 4) == 0 {
      circle(X(t), Y3(v), 4.5, stroke: st(c-blue, 1.3pt), fill: none)
    } else {
      circle(X(t), Y3(v), 4.5, fill: c-blue, stroke: none)
    }
  }
  // 红色方块/圆点（1209 与 689/690）
  for k in range(42) {
    let t = -50 + k * 7.4 + 8 * calc.sin(k * 2.1)
    let v = 55 + 14 * calc.sin(k * 0.9) - 27 * calc.exp(-0.5 * calc.pow((t - 20) / 42, 2))
    let e = 5 + 3 * calc.abs(calc.sin(k * 1.4))
    draw.line(P(X(t), Y3(v - e)), P(X(t), Y3(v + e)), stroke: st(luma(100), 0.8pt))
    if calc.rem(k, 3) == 0 {
      rect(X(t) - 5, Y3(v) - 5, X(t) + 5, Y3(v) + 5, stroke: st(c-red, 1.2pt), fill: none)
    } else if calc.rem(k, 3) == 1 {
      rect(X(t) - 5, Y3(v) - 5, X(t) + 5, Y3(v) + 5, fill: c-red, stroke: none)
    } else {
      circle(X(t), Y3(v), 4.5, fill: c-red, stroke: none)
    }
  }
  // 黄色大箭头（从左上指向右下的下降趋势）
  draw.line(P(110, 710), P(215, 870), stroke: st(rgb("#e8d43a"), 9pt), mark: (end: "stealth", scale: 1.6, fill: rgb("#e8d43a")))
  // 图例（两列）
  circle(430, 960, 4.5, fill: c-red, stroke: none)
  txt(440, 960, [1209 M.vel B/Ca], size: 8.0pt, anchor: "west")
  rect(430, 985, 440, 995, fill: c-red, stroke: none)
  txt(448, 990, [1209 A.sol B/Ca], size: 8.0pt, anchor: "west")
  circle(430, 1020, 4.5, fill: c-blue, stroke: none)
  txt(440, 1020, [1209 Sub B/Ca], size: 8.0pt, anchor: "west")
  rect(675, 960, 685, 970, stroke: st(c-red, 1.2pt), fill: none)
  txt(693, 965, [689/690 A.sol B/Ca], size: 8.0pt, anchor: "west")
  ln((675, 988), (685, 988), stroke: st(c-red, 1.3pt)); ln((680, 983), (680, 993), stroke: st(c-red, 1.3pt))
  txt(693, 990, [689/690 A.p5c B/Ca], size: 8.0pt, anchor: "west")
  circle(675, 1018, 4.5, stroke: st(c-blue, 1.3pt), fill: none)
  txt(693, 1018, [689/690 Sub B/Ca], size: 8.0pt, anchor: "west")

  // 横轴
  for t in range(-100, 351, step: 50) {
    ln((X(t), 1005), (X(t), 1014), stroke: st(ink, 0.8pt))
    txt(X(t), 1024, str(t), size: 8.6pt)
  }
  txt(480, 1052, [PETM 开始后的时间（千年）], size: 9.4pt)
})
