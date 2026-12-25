// 图 1.9：TET 催化 5-甲基胞嘧啶（5mC）氧化为 5-羟甲基胞嘧啶（5hmC）
// 化学结构用 typed-smiles 绘制（rotation: -60deg 使 N1 朝下）；canvas length 控制键长；
// DNA 用粗贝塞尔曲线示意。原图 CH3/CH2OH 为橙色（此处用橙色文字标注）。
#set page(width: 12cm, height: (12 * 651 / 1399) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1399
#let H = 651
#let u = 12 / W
#let L = 0.72                       // 1 个 canvas 单位 = 0.72 cm，对应原图键长约 84 px
#let P(x, y) = (x * u / L, -(y + 50) * u / L)
#let ink = rgb("#1a1a1a")
#let org = rgb("#e8720c")

// DNA 双链波浪线（两条黑色粗曲线交叉示意）
#let dna(x0, y0, w: 235) = {
  draw.bezier(P(x0, y0 + 34), P(x0 + w, y0 + 34), P(x0 + w * 0.30, y0 - 10), P(x0 + w * 0.64, y0 + 80),
    stroke: (paint: ink, thickness: 3.4pt))
  draw.bezier(P(x0, y0 + 34), P(x0 + w, y0 + 34), P(x0 + w * 0.34, y0 + 78), P(x0 + w * 0.68, y0 - 10),
    stroke: (paint: ink, thickness: 3.4pt))
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部名称
  draw.content(P(150, 42), text(size: 9.5pt, weight: "bold", "5mC"), anchor: "center")
  draw.content(P(1215, 42), text(size: 9.5pt, weight: "bold", "5hmC"), anchor: "center")

  // ===== 左侧：5-甲基胞嘧啶 =====
  smiles-cetz("Cc1cn({})c(=O)nc1N", origin: P(150, 270), color: false,
    font-size: 8pt, bond-stroke: 1.3pt, rotation: -60deg)
  // 橙色 CH3 标注
  draw.content(P(262, 228), text(size: 8pt, fill: org)[CH#sub[3]], anchor: "west")
  // N1 与 DNA 连接
  draw.line(P(150, 424), P(150, 452), stroke: 1.5pt + ink)
  dna(22, 452, w: 232)

  // ===== 中间：TET 反应箭头与辅底物 =====
  draw.line(P(385, 270), P(735, 270), stroke: (paint: ink, thickness: 2.6pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  draw.content(P(562, 240), text(size: 9pt, "TET"), anchor: "center")
  // 弧形辅底物转化箭头
  draw.bezier(P(455, 336), P(648, 352), P(520, 404), P(592, 400),
    stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.75, fill: ink))

  draw.content(P(415, 446), text(size: 8pt, "α-KG"), anchor: "center")
  draw.content(P(702, 446), text(size: 8pt, "琥珀酸"), anchor: "center")
  draw.content(P(402, 498), text(size: 8pt, "O"), anchor: "center")
  draw.content(P(414, 505), text(size: 6pt, "2"), anchor: "center")
  draw.content(P(699, 498), text(size: 8pt, "CO"), anchor: "center")
  draw.content(P(717, 505), text(size: 6pt, "2"), anchor: "center")
  draw.content(P(380, 552), text(size: 8pt, "Fe(II)"), anchor: "center")
  draw.content(P(690, 552), text(size: 8pt, "Fe(III)"), anchor: "center")

  // ===== 右侧：5-羟甲基胞嘧啶 =====
  smiles-cetz("OCc1cn({})c(=O)nc1N", origin: P(1215, 265), color: false,
    font-size: 8pt, bond-stroke: 1.3pt, rotation: -60deg)
  // 橙色 CH2-OH 标注
  draw.content(P(1258, 232), text(size: 8pt, fill: org)[CH#sub[2]], anchor: "west")
  draw.line(P(1215, 424), P(1215, 452), stroke: 1.5pt + ink)
  dna(1095, 452, w: 240)
})
