// =====================================================================
//  图 ch10_fig06 —— (a–d) 不同溶剂下金纳米晶（Au NCs）覆盖形貌 SEM（矢量示意近似）；
//  (e) 表面覆盖率随溶剂类型的柱状图（water / aceton water / isopropanol water / 1-hexanol water）
//  原图：figures/ch10_fig06.png（685×303），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 303, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 303 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let rnd(i) = calc.abs(calc.fract(calc.sin(i * 12.9898 + 2.3) * 43758.5453))
#let barblue = rgb("#2f6fbf")
#let barfill = rgb("#2f6fbf")
#let errc = rgb("#e08a6a")

// SEM 颗粒示意：基底 + 随机团簇
#let sem(x0, y0, x1, y1, n, rmin, rmax, seed, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#5a5a5a"), stroke: st(ink, 0.5pt))
  for k in range(n) {
    let x = x0 + 5 + rnd(seed + k * 3.3) * (x1 - x0 - 10)
    let y = y0 + 5 + rnd(seed + k * 7.9) * (y1 - y0 - 10)
    let r = rmin + rnd(seed + k * 11.7) * (rmax - rmin)
    let g = 130 + rnd(seed + k * 5.1) * 85
    // 团簇由 2–4 个小颗粒组成
    for j in range(3) {
      let ox = (rnd(seed + k * 13 + j * 4.1) - 0.5) * r * 1.6
      let oy = (rnd(seed + k * 17 + j * 6.3) - 0.5) * r * 1.4
      circle(x + ox, y + oy, r * (0.5 + 0.4 * rnd(seed + k + j)), fill: rgb(calc.clamp(int(g), 0, 255), calc.clamp(int(g), 0, 255), calc.clamp(int(g), 0, 255)), stroke: st(rgb(50, 50, 50), 0.4pt))
    }
  }
  txt(x0 + 16, y0 + 14, label, size: 13pt, fill: white)
  // 标尺 100 nm
  ln((x1 - 50, y1 - 12), (x1 - 12, y1 - 12), stroke: st(white, 2.4pt))
  txt(x1 - 31, y1 - 22, [100 nm], size: 10.5pt, fill: white)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 303), fill: white, stroke: none)

  // ================= (a)–(d) 四个 SEM 面板 =================
  sem(4, 6, 138, 142, 60, 5.5, 10.5, 1, [(a)])
  sem(148, 6, 282, 142, 120, 3.2, 6.0, 21, [(b)])
  sem(4, 150, 138, 292, 110, 3.6, 7.0, 41, [(c)])
  sem(148, 150, 282, 292, 150, 2.6, 5.4, 61, [(d)])

  // ================= (e) 柱状图 =================
  txt(345, 16, [(e)], size: 14pt)
  let ax0 = 392
  let ax1 = 678
  let ay0 = 20
  let ay1 = 244
  rect(ax0, ay0, ax1, ay1, stroke: st(ink, 1.2pt))
  let Y(v) = ay1 - (ay1 - ay0) * v / 62
  for v in (10, 20, 30, 40, 50, 60) {
    ln((ax0, Y(v)), (ax0 - 6, Y(v)), stroke: st(ink, 1.0pt))
    ln((ax1, Y(v)), (ax1 + 5, Y(v)), stroke: st(ink, 1.0pt))
    txt(ax0 - 10, Y(v), str(v), size: 10.5pt, anchor: "east")
  }
  txt(ax0 - 10, Y(0), [0], size: 10.5pt, anchor: "east")
  txt(362, (ay0 + ay1) / 2, [Au 纳米晶表面覆盖率（%）], size: 11pt, angle: 90deg)

  // 四个柱：类别中心、值、误差
  let bars = ((430, "水", 6.6, 1.3, 0), (488, "丙酮", 21.0, 1.8, 1),
    (546, "异丙醇", 30.5, 2.0, 2), (618, "1-己醇", 51.6, 2.9, 3))
  for (cx, lab, v, e, i) in bars {
    let w = 28
    draw.rect(P(cx - w, Y(0)), P(cx + w, Y(v)), fill: barfill, stroke: st(ink, 0.8pt))
    // 误差棒
    draw.line(P(cx, Y(v - e)), P(cx, Y(v + e)), stroke: st(errc, 2.0pt))
    ln((cx - 8, Y(v - e)), (cx + 8, Y(v - e)), stroke: st(errc, 2.0pt))
    ln((cx - 8, Y(v + e)), (cx + 8, Y(v + e)), stroke: st(errc, 2.0pt))
    // 类别标签（两行）
    if i == 0 { txt(cx, ay1 + 14, lab, size: 8.5pt) }
    else { txt(cx, ay1 + 12, lab, size: 8.5pt); txt(cx, ay1 + 25, [水], size: 8.5pt) }
  }
  txt((ax0 + ax1) / 2 + 20, ay1 + 52, [溶剂类型], size: 12pt)
})
