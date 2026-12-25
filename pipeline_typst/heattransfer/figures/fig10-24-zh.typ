// =====================================================================
// 图 10.24 —— 压力修正因子 C = ε/ε0 随 p_CO2·L 的变化（四个温度面板）
// 原图：figures/fig10-24-zh.png（2150×2105）
// 说明：纵轴 0.8–1.2，横轴 p_CO2·L（0–80 bar·cm）；曲线族按 p_CO2
//       （40 bar 到 0.1 bar）标值；(b) 800 K、(c) 1000 K、(d) 1500 K。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 2150
#let H = 2105
#let wcm = 15.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 15.21cm, height: 14.82cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let X0 = 170.0
#let X1 = 1990.0
#let px(v) = X0 + v / 80 * (X1 - X0)

// 单个面板：y0..y1，压力列表，各曲线平台值
#let panel(y0, y1, plist, levels) = {
  rect(X0, y0, X1, y1, stroke: st(ink, 1.2pt))
  let py(v) = y1 - (v - 0.8) / 0.4 * (y1 - y0)
  // 纵轴刻度
  for (v, lab) in ((0.8, [0.8]), (0.9, [0.9]), (1.0, [1.0]), (1.1, [1.1]), (1.2, [1.2])) {
    pl(((X0, py(v)), (X0 + 16, py(v))), stroke: st(ink, 1.0pt))
    txt(X0 - 12, py(v), lab, size: 7.0pt, anchor: "east")
  }
  // 横轴刻度 0..80 step 10
  for v in range(0, 81, step: 10) {
    pl(((px(v), y1), (px(v), y1 + 14)), stroke: st(ink, 1.0pt))
    txt(px(v), y1 + 34, str(v), size: 6.8pt)
  }
  txt(X0 - 160, (y0 + y1) / 2, rotate(-90deg, reflow: true)[$C = epsilon \/ epsilon_0$], size: 7.4pt)
  // 曲线族
  for (i, pv) in plist.enumerate() {
    let lv = levels.at(i)
    let pts = ()
    for j in range(0, 48) {
      let xx = j * 1.7
      let f = lv + (1.0 - lv) * calc.exp(-xx / (3.5 + 0.15 * pv))
      // 40 bar 等高压曲线在高 pL 处略上翘
      if lv > 1.0 { f = lv - 0.06 * calc.exp(-xx / 8) + 0.015 * xx / 80 }
      pts.push((px(xx), py(calc.min(f, 1.2))))
    }
    curve(pts, stroke: st(ink, 0.9pt))
    // 曲线标注
    txt(px(60) + 12, py(calc.min(lv + (1 - lv) * 0.45 + (if lv > 1.0 { 0.01 } else { 0.0 }), 1.2)) - 2,
      if i == 0 and pv >= 40 { [40 bar] } else if pv == 20 { [20 bar] } else if pv == 10 { [10 bar] } else if pv == 5 { [5 bar] } else if pv == 2 { [2 bar] } else if pv == 1 { [1 bar] } else if pv == 0.5 { [0.5 bar] } else if pv == 0.2 { [0.2 bar] } else if pv == 0.1 { [0.1 bar] } else { str(pv) },
      size: 6.2pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 第一面板（原图顶部标题被裁切） =================
  panel(40, 460, (40, 20, 10, 5, 2, 1, 0.5, 0.2, 0.1), (1.14, 1.12, 1.10, 1.07, 1.03, 1.0, 0.97, 0.93, 0.87))
  txt(px(0) - 120, 500, [$p_("CO"_2) = 40$], size: 7.0pt)
  txt(px(38), 440, [$e_("CO"_2)$], size: 7.4pt)

  // ================= (b) T = 800 K =================
  panel(640, 1080, (40, 20, 10, 5, 2, 1, 0.5, 0.2, 0.1), (1.15, 1.13, 1.10, 1.07, 1.04, 1.02, 0.99, 0.95, 0.89))
  txt(X1 / 2 + 80, 540, [(b) T = 800 K], size: 7.6pt)

  // ================= (c) T = 1000 K =================
  panel(1260, 1700, (5, 40, 20, 10, 5, 2, 1, 0.5, 0.2, 0.1), (1.07, 1.13, 1.11, 1.09, 1.06, 1.04, 1.02, 0.99, 0.96, 0.92))
  txt(X1 / 2 + 80, 1150, [(c) T = 1000 K], size: 7.6pt)

  // ================= (d) T = 1500 K =================
  panel(1820, 2050, (40, 20, 10, 5, 2, 1, 0.5, 0.2, 0.1), (1.10, 1.10, 1.09, 1.08, 1.06, 1.04, 1.02, 1.00, 0.97))
  txt(X1 / 2 + 80, 1765, [(d) T = 1500 K], size: 7.6pt)
  // 高压曲线（1、2、5、10、20 bar）在 (d) 面板的标签
  for (xx, lab) in ((440, [1 bar]), (740, [2 bar]), (1000, [5 bar]), (1280, [10 bar]), (1530, [20 bar])) {
    txt(xx, 1795, lab, size: 6.4pt)
  }
  txt(X1 / 2, 2095, [$p_("CO"_2) dot L$, 单位 bar·cm], size: 7.8pt)
})
