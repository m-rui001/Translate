// =====================================================================
// 图 7-11 —— 过去 5 亿年地球平均温度变化（近似）
// 原图：figures/ch7_fig11.png（1200×435）
// 红色=高于无冰盖阈值（约 67°F），蓝色=低于阈值（有极地冰盖）；
// 顶部箭头标出古生代、中生代、新生代。曲线为按原图形态重建的近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 435
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 15.40cm, height: 5.79cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-red = rgb("#d93a2b")
#let c-blue = rgb("#2c8fd0")

#let X(ma) = 60 + (500 - ma) * (1145 - 60) / 500.0
#let Yf(f) = 390 - (f - 50) * (390 - 40) / 40.0
#let Yc(c) = 405 - (c - 10) * (405 - 30) / 22.2

// 温度控制点（Ma, °F，逐段近似原图）
#let ctrl = ((500, 93), (485, 92.5), (470, 92), (462, 92), (455, 90), (450, 79), (446, 78.5), (444, 70), (441, 56.5), (438, 79), (435, 79), (432, 70), (428, 82), (423, 86), (419, 88), (416, 80), (413, 84), (410, 89), (405, 82), (400, 84), (395, 83), (390, 86), (380, 87), (370, 90), (360, 88), (355, 85), (350, 52), (345, 52), (342, 60), (340, 66), (336, 53), (330, 53), (326, 62), (322, 66), (318, 52), (312, 52), (305, 60), (298, 52), (292, 59), (286, 52), (280, 60), (272, 64), (268, 52), (262, 52), (256, 65), (250, 67), (246, 88), (240, 91), (236, 90), (225, 84), (210, 72), (205, 67), (195, 68), (190, 66), (184, 63), (178, 65), (170, 69), (165, 72), (155, 72), (145, 73), (135, 70), (125, 70), (115, 72), (105, 74), (98, 76), (93, 86), (88, 82), (80, 80), (72, 77), (65, 74), (58, 77), (54, 80), (50, 82), (47, 85), (43, 74), (38, 68), (34, 70), (28, 67), (24, 68), (18, 64), (14, 67), (9, 63), (5, 65), (2, 58), (0, 50))
#let interp(pts, ma) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (a0, v0) = pts.at(i)
    let (a1, v1) = pts.at(i + 1)
    if ma >= a0 and ma <= a1 { v = v0 + (v1 - v0) * (ma - a0) / (a1 - a0) }
  }
  v
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  ln((60, 20), (60, 390), stroke: st(luma(50), 0.9pt))
  ln((60, 390), (1145, 390), stroke: st(luma(50), 0.9pt))
  ln((1145, 20), (1145, 405), stroke: st(luma(50), 0.9pt))
  // 左轴 °F
  for f in (50, 60, 70, 80, 90) {
    txt(52, Yf(f), str(f) + "°", size: 9pt, anchor: "east")
  }
  txt(22, 205, [地球平均温度（°F）], size: 10pt, angle: 90deg)
  // 右轴 °C
  for (c, lab) in ((10, "10"), (15.5, "15.5"), (21.1, "21.1"), (26.7, "26.7"), (32.2, "32.2")) {
    txt(1152, Yc(c), lab + "°", size: 9pt, anchor: "west")
  }
  txt(1192, 205, [地球平均温度（°C）], size: 10pt, angle: 90deg)
  // 横轴刻度
  for ma in range(0, 501, step: 50) {
    let lab = if ma == 0 { "今天" } else { str(ma) + " million" }
    ln((X(ma), 390), (X(ma), 396), stroke: st(luma(50), 0.7pt))
    txt(X(ma), 412, lab, size: 9pt)
  }
  txt(600, 432, [时间（年前）], size: 10pt)

  // 70°F 附近虚线阈值
  ln((60, Yf(66.5)), (1145, Yf(66.5)), stroke: st(luma(80), 0.8pt, dash: "dotted"))
  txt(180, Yf(66.5) - 18, [↑ 无极性冰盖的世界], size: 7.2pt, anchor: "west")
  txt(180, Yf(66.5) + 18, [↓ 有极性冰盖的世界], size: 7.2pt, anchor: "west")
  txt(860, Yf(66.5) - 18, [↑ 无极性冰盖的世界], size: 7.2pt, anchor: "west")
  txt(860, Yf(66.5) + 18, [↓ 有极性冰盖的世界], size: 7.2pt, anchor: "west")

  // 顶部代用标签与箭头
  for (a0, a1, lab) in ((500, 250, "古生代"), (250, 66, "中生代"), (66, 0, "新生代")) {
    txt((X(a0) + X(a1)) / 2, 14, lab, size: 9.5pt, weight: "bold")
  }
  draw.line(P(X(250), 22), P(X(66), 22), stroke: st(ink, 1.4pt), mark: (start: "stealth", end: "stealth", scale: 0.7, fill: ink))

  // 生成折线并分色（阈值 66.5°F）
  let pts = ()
  for i in range(0, 1001) {
    let ma = i * 0.5
    let f = interp(ctrl, ma) + 0.5 * calc.sin(ma * 1.3) + 0.35 * calc.sin(ma * 3.1 + 0.6)
    pts.push((ma, f))
  }
  // 先按蓝色/红色分段绘制
  let n = pts.len()
  let i = 0
  while i < n {
    let warm = pts.at(i).at(1) >= 66.5
    let seg = ()
    let j = i
    while j < n and (pts.at(j).at(1) >= 66.5) == warm {
      seg.push((X(pts.at(j).at(0)), Yf(pts.at(j).at(1))))
      j += 1
    }
    // 保持线段连续：附加下一个点
    if j < n {
      seg.push((X(pts.at(j).at(0)), Yf(pts.at(j).at(1))))
    }
    if seg.len() >= 2 {
      pl(seg, stroke: st(if warm { c-red } else { c-blue }, 2.4pt))
    }
    i = j
  }
})
