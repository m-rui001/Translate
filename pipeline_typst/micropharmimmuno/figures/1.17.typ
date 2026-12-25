// =====================================================================
// 图 1.17 —— 巨噬细胞的吞噬作用：细菌 → 吞噬体 → 吞噬溶酶体 → 未消化残渣
// 原图：1.17.jpg（518×302）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 518
#let H = 302
#let k = kit(W, H, wcm: 12.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let cyto = rgb("#a8dff0")
#let cyto-l = rgb("#c8ecf7")
#let mem-d = rgb("#3a9ac0")
#let red = rgb("#c83232")
#let bact = rgb("#a8764a")
#let bact-d = rgb("#6e4a2a")

// 吞噬小泡（蓝色圈 + 内容物）
#let vesicle(x, y, r, fill: white, edge: mem-d) = {
  circle(x, y, r, fill: fill, stroke: st(edge, 2pt))
  circle(x, y, r - 4, fill: none, stroke: st(rgb("#8ac8e0"), 1.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 巨噬细胞胞体（不规则豆形）----
  let body = ((40, 82), (90, 66), (160, 62), (250, 60), (330, 58), (410, 62), (470, 70),
              (492, 104), (486, 150), (478, 196), (452, 232), (400, 254), (330, 266),
              (250, 266), (170, 256), (110, 238), (70, 210), (44, 172), (28, 132), (26, 102))
  curve(body, fill: cyto, stroke: st(mem-d, 2.4pt), close: true)
  // 内侧浅色高光带
  curve(((42, 92), (100, 78), (200, 74), (300, 72), (400, 74), (462, 82)), stroke: st(cyto-l, 4pt))

  // ---- 阶段 1：细菌被吞入（左上）----
  vesicle(84, 104, 30, fill: rgb("#d4eef8"))
  // 细菌（棕色杆状）
  let bp = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    (84 + 20 * calc.cos(t), 104 + 9 * calc.sin(t))
  })
  curve(bp, fill: bact, stroke: st(bact-d, 1.4pt), close: true)
  draw.line(P(74, 100), P(94, 100), stroke: st(rgb("#c8965a"), 2pt))
  txt(88, 18, [细菌], size: 8.4pt)
  draw.line(P(88, 30), P(84, 70), stroke: st(ink, 1.2pt))

  // ---- 阶段 2：吞噬体 ----
  vesicle(228, 80, 28)
  let bp2 = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    (228 + 19 * calc.cos(t), 80 + 9 * calc.sin(t))
  })
  curve(bp2, fill: bact, stroke: st(bact-d, 1.4pt), close: true)
  txt(226, 12, [吞噬体], size: 8.4pt)
  draw.line(P(226, 24), P(226, 50), stroke: st(ink, 1.2pt))

  // 红色箭头：阶段 1 → 2
  draw.line(P(124, 98), P(184, 84), stroke: st(red, 3.2pt), mark: (end: "triangle", fill: red, scale: 1.8))

  // ---- 溶酶体（含黄色消化酶）----
  vesicle(170, 178, 22, fill: rgb("#d8f0f8"))
  for (x, y) in ((164, 172), (172, 176), (178, 182), (166, 184), (176, 170)) {
    circle(x, y, 3.2, fill: rgb("#e8c84a"), stroke: st(rgb("#b08a20"), 0.8pt))
  }
  txt(52, 238, [溶酶体], size: 8.2pt)
  txt(52, 256, [含有], size: 8.2pt)
  txt(52, 274, [消化酶], size: 8.2pt)
  draw.line(P(148, 234), P(166, 192), stroke: st(ink, 1.2pt))

  // 红色箭头：溶酶体 → 融合
  draw.line(P(194, 174), P(232, 162), stroke: st(red, 3.2pt), mark: (end: "triangle", fill: red, scale: 1.8))
  // 红色箭头：吞噬体 → 吞噬溶酶体
  draw.line(P(244, 108), P(268, 134), stroke: st(red, 3.2pt), mark: (end: "triangle", fill: red, scale: 1.8))

  // ---- 阶段 3：吞噬溶酶体（融合中：黄酶 + 细菌）----
  vesicle(268, 152, 30, fill: rgb("#d8f0f8"))
  for (x, y) in ((258, 146), (268, 150), (276, 158), (260, 158)) {
    circle(x, y, 3.2, fill: rgb("#e8c84a"), stroke: st(rgb("#b08a20"), 0.8pt))
  }
  // 旁边融合中的细菌泡
  vesicle(302, 168, 26)
  let bp3 = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    (304 + 18 * calc.cos(t), 170 + 8 * calc.sin(t))
  })
  curve(bp3, fill: bact, stroke: st(bact-d, 1.4pt), close: true)
  txt(430, 238, [吞噬溶酶体], size: 8.4pt)
  draw.line(P(382, 228), P(310, 186), stroke: st(ink, 1.2pt))

  // 红色箭头：→ 残渣
  draw.line(P(340, 158), P(390, 140), stroke: st(red, 3.2pt), mark: (end: "triangle", fill: red, scale: 1.8))

  // ---- 阶段 4：未消化残渣（右上）----
  vesicle(424, 118, 28, fill: rgb("#cfeef8"))
  for (x, y) in ((414, 112), (424, 108), (434, 116), (418, 124), (430, 126)) {
    circle(x, y, 3.6, fill: rgb("#e8c84a"), stroke: st(rgb("#b08a20"), 0.8pt))
  }
  txt(430, 14, [未消化的废物], size: 8.4pt)
  draw.line(P(428, 24), P(424, 88), stroke: st(ink, 1.2pt))
  // 胞吐出胞外的绿色残渣小点
  curve(((456, 108), (472, 104), (492, 100), (500, 108)), stroke: st(mem-d, 2pt))
  for (x, y) in ((468, 92), (478, 86), (488, 82), (494, 90), (476, 78), (500, 76), (486, 72)) {
    let pts = range(6).map(i => (x + 3.2 * calc.cos(i * 60deg), y + 2.6 * calc.sin(i * 60deg)))
    pl(pts, fill: rgb("#c8d86a"), stroke: st(rgb("#8a9a2a"), 0.6pt), close: true)
  }

  // ---- 底部标签 ----
  txt(264, 286, [巨噬细胞], size: 8.8pt)
})
