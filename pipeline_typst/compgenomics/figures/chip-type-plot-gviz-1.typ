// ChIP-seq 质量/类型 Gviz 图：21 号染色体区域上的基因模型与 H3K4me3、H3K9me3、POL2 信号轨。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

// 蓝色面积信号轨（从基线向上填充）
#let track(y0, y1, vals, maxv, x0, x1) = {
  draw.rect(P(108, y0), P(940, y1), fill: white, stroke: 0.7pt + rgb("#dddddd"))
  let n = vals.len()
  let pts = range(n).map(i => P(x0 + (x1 - x0) * i / (n - 1), y1 - (y1 - y0) * calc.min(maxv, vals.at(i)) / maxv))
  draw.line(..pts, P(x1, y1), P(x0, y1), close: true, fill: rgb("#1a7ae0"), stroke: none)
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 左侧黑色标签栏
  draw.rect(P(0, 0), P(96, 960), fill: black, stroke: none)
  // ===== 顶部染色体 21 示意 =====
  draw.content(P(120, 38), text(size: 10.5pt, fill: rgb("#555555"))[21 号染色体], anchor: "west")
  // 染色体带型（白/黑/灰/红）
  let bands = ((300, 40, rgb("#111111")), (340, 60, rgb("#b01010")), (400, 40, rgb("#111111")), (440, 25, rgb("#ffffff")),
    (465, 70, rgb("#111111")), (535, 50, rgb("#ffffff")), (585, 45, rgb("#333333")), (630, 35, rgb("#ffffff")),
    (665, 45, rgb("#555555")), (710, 55, rgb("#111111")), (765, 35, rgb("#777777")), (800, 55, rgb("#111111")), (855, 45, rgb("#888888")), (900, 70, rgb("#ffffff")))
  for (x, w, col) in bands {
    draw.rect(P(x, 66), P(x + w, 114), fill: col, stroke: 0.5pt + rgb("#888888"))
  }
  draw.rect(P(296, 62), P(956, 118), stroke: 1.4pt + black)
  // 染色体着丝粒凹陷示意
  draw.line(P(440, 62), P(450, 80), P(440, 118), stroke: 1.4pt + black)
  // 红色竖线（目标区域）
  draw.line(P(738, 30), P(738, 160), stroke: 3.0pt + rgb("#f01010"))
  // 基因组标尺（32.32–32.39 mb）
  draw.line(P(120, 205), P(880, 205), stroke: 6pt + rgb("#b0b0b0"))
  draw.line(P(120, 225), P(880, 225), stroke: 2.0pt + rgb("#999999"))
  let gx(mb) = 120 + (880 - 120) * (mb - 32.315) / (32.395 - 32.315)
  for (mb, off, lab) in ((32.32, -26, "32.32 mb"), (32.33, 26, "32.33 mb"), (32.34, -26, "32.34 mb"), (32.35, 26, "32.35 mb"),
    (32.36, -26, "32.36 mb"), (32.37, 26, "32.37 mb"), (32.38, -26, "32.38 mb"), (32.39, 26, "32.39 mb")) {
    draw.line(P(gx(mb), 205), P(gx(mb), 220), stroke: 1.2pt + rgb("#555555"))
    draw.content(P(gx(mb), 205 + off), text(size: 13pt)[#lab], anchor: "center")
  }
  // ===== GeneRegionTrack =====
  draw.rect(P(0, 248), P(96, 444), fill: black, stroke: white)
  draw.content(P(32, 346), text(size: 9pt, fill: white, rot(-90deg, reflow: true)[GeneRegionTrack]), anchor: "center")
  // 上方两条转录本（ENST...）
  draw.content(P(560, 300), text(size: 13pt)[ENST00000363922], anchor: "east")
  draw.rect(P(850, 292), P(856, 316), fill: rgb("#e8c080"), stroke: 0.6pt + black)
  draw.content(P(700, 356), text(size: 13pt)[ENST00000534991], anchor: "east")
  draw.rect(P(895, 348), P(903, 372), fill: rgb("#e8c080"), stroke: 0.6pt + black)
  // 主转录本外显子
  draw.line(P(150, 404), P(904, 404), stroke: 1.2pt + rgb("#888888"))
  let exons = ((150, 12), (168, 5), (190, 12), (220, 5), (240, 5), (262, 5), (290, 5), (318, 5), (340, 5), (360, 5),
    (392, 5), (410, 5), (432, 5), (452, 5), (480, 5), (495, 12), (512, 5), (530, 5), (548, 5), (572, 5), (590, 5),
    (612, 5), (630, 5), (670, 5), (690, 5), (712, 5), (735, 5), (760, 5), (800, 12), (826, 5), (860, 5), (900, 5))
  for (x, w) in exons {
    draw.rect(P(x, 396), P(x + w, 412), fill: rgb("#e8c080"), stroke: 0.6pt + black)
  }
  // 方向箭头（向左）
  for x in (340, 600, 820) {
    draw.line(P(x + 6, 396), P(x, 404), P(x + 6, 412), stroke: 1.0pt + rgb("#555555"))
  }
  // ===== 三条信号轨 =====
  let n = 240
  let sig = ((), (), ())
  for i in range(n) {
    let t = i / (n - 1)
    // H3K4me3：基线 1–2，右端大峰（t~0.9）达 10
    let v1 = 1.2 + 0.8 * rnd(i, 1) + 8.6 * calc.exp(-calc.pow((t - 0.92) / 0.035, 2)) + 1.2 * calc.exp(-calc.pow((t - 0.86) / 0.03, 2))
    // H3K9me3：0–15 波动，中部偏左有高峰
    let v2 = 4 + 4 * rnd(i, 2) + 5 * calc.sin(t * 38) * (0.5 + 0.5 * rnd(i, 3))
    if i > 90 and i < 100 { v2 = 18 }
    if i > 120 and i < 128 { v2 = 13 }
    v2 = calc.max(0.5, calc.min(17, v2))
    // POL2：基线 2–6，右端高峰到 20
    let v3 = 2.5 + 2.5 * rnd(i, 4) + 5 * calc.exp(-calc.pow((t - 0.3) / 0.18, 2)) + 14.5 * calc.exp(-calc.pow((t - 0.94) / 0.02, 2))
    v3 = calc.min(20, v3)
    sig.at(0).push(v1); sig.at(1).push(v2); sig.at(2).push(v3)
  }
  track(452, 628, sig.at(0), 10.8, 112, 940)
  track(640, 816, sig.at(1), 18, 112, 940)
  track(828, 952, sig.at(2), 21, 112, 940)
  // 左侧 y 轴标签与刻度
  let ylab = ((452, 628, "H3K4me3", 10, 2), (640, 816, "H3K9me3", 15, 2), (828, 952, "POL2", 20, 2))
  for (ya, yb, nm, mx, step) in ylab {
    draw.rect(P(0, ya), P(96, yb), fill: black, stroke: white)
    draw.content(P(28, (ya + yb) / 2), text(size: 13pt, fill: white, rot(-90deg, reflow: true)[#nm]), anchor: "center")
    for k in range(0, int(mx / 5) + 1) {
      let v = k * 5
      if v <= mx {
        let yy = yb - (yb - ya) * v / (mx + 1)
        let yyc = calc.max(ya + 14, calc.min(yb - 14, yy))
        draw.line(P(96, yy), P(108, yy), stroke: 1.0pt + white)
        draw.content(P(82, yyc), text(size: 11pt, fill: white)[#v], anchor: "center")
      }
    }
  }
})
