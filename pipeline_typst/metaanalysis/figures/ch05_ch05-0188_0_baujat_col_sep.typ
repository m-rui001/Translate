// ============================================================
// 图 5.2 Baujat 图：各研究对总体效应量与异质性的影响
// 原图：ch05_ch05-0188_0_baujat_col_sep.png（980×817）
// 灰色面板 + 白色网格；蓝点大小表示权重，标签框用引线指向研究点。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 980
#let H = 817
#let k = kit(W, H, wcm: 10.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 10.0cm, height: 10.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#2c2cd6")

// 研究点：(x, y, 半径, 名称, 标签框中心 lx, ly, 框宽 lw)
#let studies = (
  (480, 45, 22, [de Vibe et al.], 540, 45, 96),
  (838, 547, 8, [DanitzOrsillo], 795, 552, 92),
  (648, 570, 9, [Shapiro et al.], 678, 598, 88),
  (445, 632, 9, [Lever Taylor et al.], 516, 652, 102),
  (365, 570, 14, [Gallego et al.], 462, 552, 86),
  (365, 570, 14, [Kuhlmann et al.], 462, 500, 98),
  (330, 630, 9, [Hintz et al.], 358, 545, 72),
  (258, 625, 8, [Frazeli et al.], 225, 545, 78),
  (255, 650, 8, [Song & Lindquist], 280, 495, 112),
  (335, 610, 8, [Warncke et al.], 405, 602, 92),
  (205, 665, 8, [Cavanagh et al.], 225, 642, 92),
  (215, 675, 7, [Call et al.], 344, 650, 56),
  (208, 690, 7, [Ratanasiripong], 285, 699, 102),
  (230, 690, 7, [Rasanen et al.], 400, 699, 88),
  (235, 687, 7, [Phang et al.], 476, 699, 64),
  (230, 680, 7, [Kang et al.], 543, 598, 64),
  (235, 688, 7, [Hazlett-Stevens & Oren], 595, 699, 124),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 面板背景与白色网格 ----
  draw.rect(P(168, 15), P(876, 737), fill: rgb("#ebebeb"), stroke: none)
  for x in (204, 314, 425, 535, 645, 755, 865) { ln((x, 15), (x, 737), stroke: st(white, 0.8pt)) }
  for y in (99, 218, 337, 456, 576, 694) { ln((168, y), (876, y), stroke: st(white, 0.8pt)) }

  // ---- 坐标轴刻度 ----
  for (x, lab) in ((204, "0"), (425, "5"), (645, "10"), (865, "15")) {
    txt(x, 760, lab, size: 8.5pt)
  }
    for (y, lab) in ((694, "0.0"), (456, "0.5"), (218, "1.0")) {
    txt(160, y, lab, size: 8.5pt, anchor: "east")
  }
  txt(522, 792, [总异质性贡献], size: 10.5pt)
  txt(92, 376, [对合并效应的影响], size: 10.5pt, angle: -90deg)

  // ---- 引线与点 ----
  for s in studies {
    let (x, y, r, name, lx, ly, lw) = s
    ln((x, y), (lx, ly), stroke: st(blue, 0.8pt))
  }
  for s in studies {
    let (x, y, r, name, lx, ly, lw) = s
    dot(x, y, r, fill: blue)
  }
  // ---- 标签框（2 列 × 9 行错开排布，避免长作者名相互重叠；引线指向研究点） ----
  for (i, s) in studies.enumerate() {
    let (x, y, r, name, lx, ly, lw) = s
    let col = calc.quo(i, 9)
    let row = calc.rem(i, 9)
    let bx = 585 + col * 205
    let by = 350 + row * 44
    let h = 28
    let bw = 190
    draw.rect(P(bx - bw / 2, by - h / 2), P(bx + bw / 2, by + h / 2),
      fill: white, stroke: st(rgb("#777777"), 0.6pt), radius: 2pt)
    txt(bx, by, name, size: 5.8pt)
    ln((x, y), (bx, by), stroke: st(rgb("#9a9ad0"), 0.5pt))
  }
})
