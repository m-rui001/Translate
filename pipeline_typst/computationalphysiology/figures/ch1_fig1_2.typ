// ============================================================
//  ch1_fig1_2 —— 图 1.2 无刺激条件下模型配置 1（MC1）校准后的系统动力学
//  原图尺寸 1582×1057 px。左半：空间分布（x = 0–300 μm，t = 30 s）；
//  右半：时间演化（t = 0–30 s，x = 1.50×10^-4 m）。4 行 × 4 列共 16 个面板，
//  每个面板中的变量在无刺激条件下均为恒定直线。坐标沿用原图像素。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1582
#let H = 1057
#let u = 16.3cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

// 颜色
#let c-green = rgb("#7fc97f")
#let c-purple = rgb("#beaed4")
#let c-orange = rgb("#fdc086")
#let c-teal = rgb("#29788e")
#let c-dpurple = rgb("#440153")
#let c-blue = rgb("#404387")

// 面板框：左列/右列 x 范围，四行 y 范围
#let xcol = ((100, 371), (471, 742), (911, 1178), (1285, 1552))
#let yrow = ((37, 235), (289, 487), (542, 739), (794, 992))

// 在像素框内按数据坐标映射 y
#let ymap(box, ymin, ymax, v) = {
  let (x0, y0, x1, y1) = box
  y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
}

// 单个面板：框、刻度、标签、直线与面板字母
#let subplot(box, xlim, xticks, xlabels, xlab, ylim, yticks, ylabels, ylab, lines, letter, xshow: false, offset: none) = {
  let (x0, y0, x1, y1) = box
  p-frame(u, x0, y0, x1, y1, lw: 0.9pt)
  // x 刻度
  let xs = ()
  for t in xticks { xs.push(x0 + (t - xlim.at(0)) / (xlim.at(1) - xlim.at(0)) * (x1 - x0)) }
  p-xticks(u, xs, if xshow { xlabels } else { () }, y1, fs: 4.6pt, len: 4, lw: 0.9pt)
  if xshow and xlab != none {
    p-text(u, (x0 + x1) / 2, y1 + 30, xlab, size: 5.4pt, anchor: "center")
  }
  // y 刻度
  let ys = ()
  for t in yticks { ys.push(ymap(box, ylim.at(0), ylim.at(1), t)) }
  p-yticks(u, ys, ylabels, x0, fs: 4.6pt, len: 4, lw: 0.9pt)
  // y 轴标题（旋转）
  p-text(u, x0 - 60, (y0 + y1) / 2, ylab, size: 5.5pt, anchor: "center", angle: -90deg)
  // 水平直线
  for ln in lines {
    let yy = ymap(box, ylim.at(0), ylim.at(1), ln.at(0))
    p-line(u, ((x0, yy), (x1 - 2, yy)), color: ln.at(1), thickness: ln.at(2), dash: ln.at(3))
  }
  // 面板字母
  p-text(u, x0 - 14, y0 + 0, letter, size: 7pt, weight: "bold", anchor: "south-west")
  // 科学计数法偏移量
  if offset != none {
    p-text(u, x0 + 14, y0 + 0, offset, size: 4.2pt, anchor: "south-west")
  }
}

// 离子图例（Na+ / K+ / Cl-）
#let ion-legend(box) = {
  p-legend(u, box, (
    (c-green, none, [Na#super[+]]),
    (c-purple, (1.6pt, 1.6pt), [K#super[+]]),
    (c-orange, (3.2pt, 1.8pt), [Cl#super[−]]),
  ), fs: 4.8pt, swatch: 18, lw: 1.4pt)
}

#canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  // ---------------- 左半：空间分布 ----------------
  // 行 1：A j_input^K；B j_decay^K
  subplot((xcol.at(0).at(0), yrow.at(0).at(0), xcol.at(0).at(1), yrow.at(0).at(1)), (0, 300), (0, 50, 100, 150, 200, 250, 300), ("0", "50", "100", "150", "200", "250", "300"), none,
    (-1.25, 0.25), (0, -0.5, -1.0), ("0.0", "−0.5", "−1.0"), [#text(size: 5.6pt)[$j_("input")^K$] (μmol/(m#super[2]s))],
    ((0, black, 1.5pt, (1.2pt, 1.4pt)),), "A")
  subplot((xcol.at(1).at(0), yrow.at(0).at(0), xcol.at(1).at(1), yrow.at(0).at(1)), (0, 300), (0, 50, 100, 150, 200, 250, 300), ("0", "50", "100", "150", "200", "250", "300"), none,
    (-1.25, 0.25), (0, -0.5, -1.0), ("0.0", "−0.5", "−1.0"), [#text(size: 5.6pt)[$j_("decay")^K$] (μmol/(m#super[2]s))],
    ((0, black, 1.5pt, none),), "B")
  // 行 2：C Δ[k]_e；D Δ[k]_i
  subplot((xcol.at(0).at(0), yrow.at(1).at(0), xcol.at(0).at(1), yrow.at(1).at(1)), (0, 300), (0, 50, 100, 150, 200, 250, 300), ("0", "50", "100", "150", "200", "250", "300"), none,
    (-1.25, 0.25), (0, -0.5, -1.0), ("0.0", "−0.5", "−1.0"), [#text(size: 5.6pt)[Δ$[k]_e$] (mM)],
    ((0, c-green, 1.5pt, none), (0, c-purple, 1.5pt, (1.6pt, 1.6pt)), (0, c-orange, 1.5pt, (3.2pt, 1.8pt))), "C")
  ion-legend((628, 384, 726, 472))
  subplot((xcol.at(1).at(0), yrow.at(1).at(0), xcol.at(1).at(1), yrow.at(1).at(1)), (0, 300), (0, 50, 100, 150, 200, 250, 300), ("0", "50", "100", "150", "200", "250", "300"), none,
    (-1.25, 0.25), (0, -0.5, -1.0), ("0.0", "−0.5", "−1.0"), [#text(size: 5.6pt)[Δ$[k]_i$] (mM)],
    ((0, c-green, 1.5pt, none), (0, c-purple, 1.5pt, (1.6pt, 1.6pt)), (0, c-orange, 1.5pt, (3.2pt, 1.8pt))), "D")
  // 行 3：E Δα_e；F Δα_i
  subplot((xcol.at(0).at(0), yrow.at(2).at(0), xcol.at(0).at(1), yrow.at(2).at(1)), (0, 300), (0, 50, 100, 150, 200, 250, 300), ("0", "50", "100", "150", "200", "250", "300"), none,
    (-15, 15), (10, 0, -10), ("10", "0", "−10"), [#text(size: 5.6pt)[Δ$α_e$] (%)],
    ((0, c-teal, 1.8pt, none),), "E")
  subplot((xcol.at(1).at(0), yrow.at(2).at(0), xcol.at(1).at(1), yrow.at(2).at(1)), (0, 300), (0, 50, 100, 150, 200, 250, 300), ("0", "50", "100", "150", "200", "250", "300"), none,
    (-15, 15), (10, 0, -10), ("10", "0", "−10"), [#text(size: 5.6pt)[Δ$α_i$] (%)],
    ((0, c-teal, 1.8pt, none),), "F")
  // 行 4：G Δ(p_i - p_e)；H φ_m
  subplot((xcol.at(0).at(0), yrow.at(3).at(0), xcol.at(0).at(1), yrow.at(3).at(1)), (0, 300), (0, 50, 100, 150, 200, 250, 300), ("0", "50", "100", "150", "200", "250", "300"), [$x$ (μm)],
    (-0.055, 0.055), (0.050, 0.025, 0.000, -0.025, -0.050), ("0.050", "0.025", "0.000", "−0.025", "−0.050"), [#text(size: 5.6pt)[Δ$[p_i - p_e]$] (Pa)],
    ((0, c-dpurple, 1.8pt, none),), "G", xshow: true)
  subplot((xcol.at(1).at(0), yrow.at(3).at(0), xcol.at(1).at(1), yrow.at(3).at(1)), (0, 300), (0, 50, 100, 150, 200, 250, 300), ("0", "50", "100", "150", "200", "250", "300"), [$x$ (μm)],
    (-90, -60), (-60, -70, -80, -90), ("−60", "−70", "−80", "−90"), [#text(size: 5.6pt)[$φ_"m"$] (mV)],
    ((-85, c-blue, 1.8pt, none),), "H", xshow: true)

  // ---------------- 右半：时间演化 ----------------
  // 行 1：A j_input^K；B j_decay^K
  subplot((xcol.at(2).at(0), yrow.at(0).at(0), xcol.at(2).at(1), yrow.at(0).at(1)), (0, 30), (0, 10, 20, 30), ("0", "10", "20", "30"), none,
    (-0.055, 0.055), (0.050, 0.025, 0.000, -0.025, -0.050), ("0.050", "0.025", "0.000", "−0.025", "−0.050"), [#text(size: 5.6pt)[$j_("input")^K$] (μmol/(m#super[2]s))],
    ((0, black, 1.5pt, (1.2pt, 1.4pt)),), "A")
  subplot((xcol.at(3).at(0), yrow.at(0).at(0), xcol.at(3).at(1), yrow.at(0).at(1)), (0, 30), (0, 10, 20, 30), ("0", "10", "20", "30"), none,
    (1.23, 1.35), (1.35, 1.30, 1.25), ("1.35", "1.30", "1.25"), [#text(size: 5.6pt)[$j_("decay")^K$] (μmol/(m#super[2]s))],
    ((1.29, black, 1.5pt, none),), "B", offset: [×10#super[−17]])
  // 行 2：C Δ[k]_e；D Δ[k]_i
  subplot((xcol.at(2).at(0), yrow.at(1).at(0), xcol.at(2).at(1), yrow.at(1).at(1)), (0, 30), (0, 10, 20, 30), ("0", "10", "20", "30"), none,
    (-0.055, 0.055), (0.050, 0.025, 0.000, -0.025, -0.050), ("0.050", "0.025", "0.000", "−0.025", "−0.050"), [#text(size: 5.6pt)[Δ$[k]_e$] (mM)],
    ((0, c-green, 1.5pt, none), (0, c-purple, 1.5pt, (1.6pt, 1.6pt)), (0, c-orange, 1.5pt, (3.2pt, 1.8pt))), "C")
  ion-legend((1100, 400, 1172, 480))
  subplot((xcol.at(3).at(0), yrow.at(1).at(0), xcol.at(3).at(1), yrow.at(1).at(1)), (0, 30), (0, 10, 20, 30), ("0", "10", "20", "30"), none,
    (-0.055, 0.055), (0.050, 0.025, 0.000, -0.025, -0.050), ("0.050", "0.025", "0.000", "−0.025", "−0.050"), [#text(size: 5.6pt)[Δ$[k]_i$] (mM)],
    ((0, c-green, 1.5pt, none), (0, c-purple, 1.5pt, (1.6pt, 1.6pt)), (0, c-orange, 1.5pt, (3.2pt, 1.8pt))), "D")
  // 行 3：E Δα_e；F Δα_i
  subplot((xcol.at(2).at(0), yrow.at(2).at(0), xcol.at(2).at(1), yrow.at(2).at(1)), (0, 30), (0, 10, 20, 30), ("0", "10", "20", "30"), none,
    (-2.93, -2.63), (-2.7, -2.8, -2.9), ("−2.7", "−2.8", "−2.9"), [#text(size: 5.6pt)[Δ$α_e$] (%)],
    ((-2.77, c-teal, 1.8pt, none),), "E", offset: [×10#super[−14]])
  subplot((xcol.at(3).at(0), yrow.at(2).at(0), xcol.at(3).at(1), yrow.at(2).at(1)), (0, 30), (0, 10, 20, 30), ("0", "10", "20", "30"), none,
    (-0.055, 0.055), (0.050, 0.025, 0.000, -0.025, -0.050), ("0.050", "0.025", "0.000", "−0.025", "−0.050"), [#text(size: 5.6pt)[Δ$α_i$] (%)],
    ((0, c-teal, 1.8pt, none),), "F")
  // 行 4：G Δ(p_i - p_e)；H φ_m
  subplot((xcol.at(2).at(0), yrow.at(3).at(0), xcol.at(2).at(1), yrow.at(3).at(1)), (0, 30), (0, 10, 20, 30), ("0", "10", "20", "30"), [时间 (s)],
    (-0.055, 0.055), (0.050, 0.025, 0.000, -0.025, -0.050), ("0.050", "0.025", "0.000", "−0.025", "−0.050"), [#text(size: 5.6pt)[Δ$[p_i - p_e]$] (Pa)],
    ((0, c-dpurple, 1.8pt, none),), "G", xshow: true)
  subplot((xcol.at(3).at(0), yrow.at(3).at(0), xcol.at(3).at(1), yrow.at(3).at(1)), (0, 30), (0, 10, 20, 30), ("0", "10", "20", "30"), [时间 (s)],
    (-89.2, -81.2), (-82, -84, -86, -88), ("−82", "−84", "−86", "−88"), [#text(size: 5.6pt)[$φ_"m"$] (mV)],
    ((-84.5, c-blue, 1.8pt, none),), "H", xshow: true)
})
