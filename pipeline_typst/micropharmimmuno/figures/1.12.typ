// =====================================================================
// 图 1.12 —— 自然杀伤（NK）细胞的识别：健康细胞（MHC I 抑制受体）与感染细胞
// 原图：1.12.jpg（646×708）
// 说明：上下两行：上行为健康细胞（展示 MHC I，NK 细胞不杀伤）；
//       下行为感染细胞（无 MHC I，呈递激活配体，NK 细胞触发杀伤）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 646
#let H = 708
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let nk-fill = rgb("#d6e2ef")
#let nk-edge = rgb("#7fa0c4")
#let nuc-p = rgb("#8e5aa8")
#let nuc-pd = rgb("#6a3c82")
#let cell-fill = rgb("#fbe3c8")
#let cell-edge = rgb("#e0a862")
#let mhc = rgb("#8fae6a")
#let gray-arr = rgb("#7e7e7e")
#let red-arr = rgb("#c23a3a")

// 不规则 NK 细胞胞体
#let nk-cell(cx, cy, w, h) = {
  let pts = range(40).map(i => {
    let t = i / 40 * 2 * calc.pi
    let r = 1 + 0.12 * calc.sin(2 * t + 0.8) + 0.06 * calc.cos(5 * t + 0.4)
    let x = cx + w * r * calc.cos(t)
    let y = cy + h * r * calc.sin(t)
    // 右边缘略向内凹（避开受体接触）
    let d = calc.sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy))
    if x > cx and d > w * 0.55 { x = x - 15 }
    (x, y)
  })
  curve(pts, fill: nk-fill, stroke: st(nk-edge, 1.8pt), close: true)
  // 细胞核（深紫，含染色质纹理）
  circle(cx + 8, cy + 22, 44, fill: nuc-p, stroke: nuc-pd + 1.4pt)
  for i in range(5) {
    let a = i * 1.082
    curve(((cx + 8 + 26 * calc.cos(a), cy + 22 + 26 * calc.sin(a)),
           (cx + 8 + 36 * calc.cos(a + 0.4), cy + 22 + 36 * calc.sin(a + 0.4)),
           (cx + 8 + 18 * calc.cos(a + 0.8), cy + 22 + 18 * calc.sin(a + 0.8))),
          stroke: st(rgb("#b18cc8"), 1.4pt))
  }
  circle(cx - 2, cy + 16, 20, fill: rgb("#a574bc"), stroke: none)
}
// 健康细胞：圆形淡橙 + 紫色核 + 绿色 MHC I 三角
#let healthy(cx, cy, r: 68) = {
  circle(cx, cy, r, fill: cell-fill, stroke: cell-edge + 2pt)
  circle(cx - 20, cy + 12, 22, fill: nuc-p, stroke: nuc-pd + 1pt)
  circle(cx - 24, cy + 8, 10, fill: rgb("#b18cc8"), stroke: none)
  // 8 个 MHC I（绿色三角，尖端朝外）
  for i in range(8) {
    let a = i * 45deg + 10deg
    let r0 = r - 2
    let r1 = r + 20
    let x0 = cx + r0 * calc.cos(a)
    let y0 = cy + r0 * calc.sin(a)
    let x1 = cx + r1 * calc.cos(a)
    let y1 = cy + r1 * calc.sin(a)
    let px = -calc.sin(a)
    let py = calc.cos(a)
    pl(((x1, y1), (x0 + px * 9, y0 + py * 9), (x0 - px * 9, y0 - py * 9)),
       fill: mhc, stroke: st(rgb("#5f7d42"), 1pt), close: true)
  }
}
// 病毒（灰色小刺球）
#let virus(x, y, r: 14) = {
  for i in range(10) {
    let a = i * 36deg
    draw.line(P(x + r * calc.cos(a), y + r * calc.sin(a)),
              P(x + (r + 7) * calc.cos(a), y + (r + 7) * calc.sin(a)), stroke: st(ink, 1.6pt))
  }
  circle(x, y, r * 0.8, fill: rgb("#f0e8d8"), stroke: st(ink, 1.8pt))
  circle(x - 2, y - 2, 3, fill: rgb("#c8c0b0"), stroke: none)
}
#let thick-arrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray-arr, 4.5pt),
    mark: (end: "triangle", fill: gray-arr, scale: 2.0))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上半部分：健康细胞 =================
  txt(10, 14, [自然杀伤（NK）细胞识别 MHC I], size: 8.6pt, anchor: "west")
  txt(10, 32, [健康细胞上，并不杀伤它。], size: 8.6pt, anchor: "west")

  // NK 细胞
  nk-cell(88, 212, 78, 108)
  // 抑制性受体（绿色横杆）
  draw.line(P(150, 160), P(205, 160), stroke: st(mhc, 5pt))
  draw.line(P(205, 160), P(220, 160), stroke: st(mhc, 3pt))
  // 激活受体（紫色杆 + 圆球，未结合配体）
  draw.line(P(150, 204), P(186, 204), stroke: st(rgb("#9a6ab8"), 3.4pt))
  circle(194, 204, 7, fill: rgb("#b48fd0"), stroke: rgb("#7a4a98") + 1pt)
  txt(165, 66, [抑制性], size: 8.4pt)
  txt(165, 84, [受体], size: 8.4pt)
  draw.line(P(174, 94), P(150, 152), stroke: st(ink, 0.9pt))
  txt(205, 270, [激活性], size: 8.4pt)
  txt(205, 288, [受体], size: 8.4pt)
  draw.line(P(190, 262), P(184, 218), stroke: st(ink, 0.9pt))
  txt(100, 362, [NK 细胞], size: 8.8pt)

  // 健康细胞 1
  healthy(310, 180)
  txt(430, 42, [MHC I], size: 8.8pt)
  draw.line(P(418, 54), P(352, 92), stroke: st(ink, 1pt))
  txt(315, 304, [健康细胞], size: 8.8pt)
  // 右侧同一健康细胞（未杀伤）
  thick-arrow((392, 160), (430, 160))
  healthy(520, 180)

  // ================= 下半部分：感染细胞 =================
  txt(10, 386, [感染细胞不呈递 MHC I，], size: 8.6pt, anchor: "west")
  txt(10, 404, [但呈递激活性受体的配体。], size: 8.6pt, anchor: "west")
  txt(10, 422, [NK 细胞将触发反应并杀死该细胞。], size: 8.6pt, anchor: "west")

  // NK 细胞
  nk-cell(85, 604, 74, 96)
  // 绿色抑制受体（未结合 MHC I）
  draw.line(P(148, 540), P(212, 540), stroke: st(mhc, 5pt))
  pl(((212, 534), (230, 540), (212, 546)), fill: mhc, stroke: none, close: true)
  // 激活受体与感染细胞表面的激活分子结合
  draw.line(P(150, 586), P(245, 586), stroke: st(rgb("#9a6ab8"), 5pt))
  circle(226, 586, 9, fill: rgb("#c8a8e0"), stroke: rgb("#7a4a98") + 1pt)
  txt(230, 650, [激活性], size: 8.4pt)
  txt(230, 668, [分子], size: 8.4pt)
  draw.line(P(218, 640), P(200, 598), stroke: st(ink, 0.9pt))
  txt(102, 700, [NK 细胞], size: 8.6pt)

  // 感染细胞
  circle(300, 585, 68, fill: cell-fill, stroke: cell-edge + 2pt)
  circle(282, 608, 22, fill: nuc-p, stroke: nuc-pd + 1pt)
  virus(330, 556, r: 12)
  virus(358, 590, r: 11)
  virus(322, 612, r: 11)
  txt(420, 452, [病毒], size: 8.6pt)
  draw.line(P(410, 464), P(346, 520), stroke: st(ink, 1pt))
  txt(310, 704, [感染细胞], size: 8.8pt)

  // 杀伤箭头 → 破碎的细胞残骸
  thick-arrow((392, 575), (432, 575))
  for (x, y, rx, ry, a) in (
    (505, 540, 20, 12, -0.4), (540, 560, 17, 11, 0.5), (515, 600, 19, 13, 0.2),
    (560, 612, 17, 12, -0.3), (535, 645, 18, 11, 0.4), (580, 575, 12, 9, 0.8),
    (495, 575, 14, 9, 0.1),
  ) {
    let pts = range(20).map(i => {
      let t = i / 20 * 2 * calc.pi
      let lx = rx * calc.cos(t)
      let ly = ry * calc.sin(t)
      (x + lx * calc.cos(a) - ly * calc.sin(a), y + lx * calc.sin(a) + ly * calc.cos(a))
    })
    curve(pts, fill: cell-fill, stroke: st(cell-edge, 1.4pt), close: true)
  }
  // 胞内紫色核碎片与绿色颗粒
  for (x, y, a) in ((520, 565, 0.6), (545, 632, -0.3), (560, 588, 0.2)) {
    let pts = ((x - 12 * calc.cos(a), y - 12 * calc.sin(a)), (x + 12 * calc.cos(a), y + 12 * calc.sin(a)),
               (x - 4 * calc.cos(a + 1), y - 4 * calc.sin(a + 1)))
    curve(pts, fill: nuc-p, stroke: st(nuc-pd, 0.8pt), close: true)
  }
  for (x, y) in ((530, 585), (548, 600), (568, 560), (508, 550)) {
    circle(x, y, 4, fill: mhc, stroke: st(rgb("#5f7d42"), 0.8pt))
  }
})
