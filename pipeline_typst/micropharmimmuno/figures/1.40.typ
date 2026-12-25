// =====================================================================
// 图 1.40 —— B 细胞激活、克隆选择、克隆扩增与分化为记忆 B 细胞 / 浆细胞
// 原图：1.40.jpg（738×824）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 738
#let H = 824
#let k = kit(W, H, wcm: 12.5)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 12.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let salmon = rgb("#e89888")
#let salmon-d = rgb("#b05a48")
#let salmon-l = rgb("#f4c4b8")
#let nuc = rgb("#8a6ab0")
#let nuc-d = rgb("#5a4080")
#let lg = rgb("#cfe0a0")
#let lg-d = rgb("#8aa850")
#let lg-l = rgb("#e2ecc0")
#let bact = rgb("#f2d06a")
#let bact-d = rgb("#b89030")
#let red = rgb("#e06050")
#let red-d = rgb("#a03a2a")
#let purple = rgb("#8a6ab0")
#let green = rgb("#9ac85a")
#let gray = rgb("#b0b0b0")
#let gray-d = rgb("#6e6e6e")

// Y 形抗体（tec 等）
#let ab(cx, cy, ang, s: 0.85, col: purple, col2: green) = {
  let a = if type(ang) == angle { ang / 1rad } else { ang }
  let arm = 15 * s
  let stem = 12 * s
  for sgn in (-1, 1) {
    let aa = a + sgn * 0.6
    draw.line(P(cx, cy), P(cx + arm * calc.cos(aa), cy + arm * calc.sin(aa)),
              stroke: (paint: col, thickness: 3pt * s, cap: "round"))
    let nx = -calc.sin(aa) * sgn
    let ny = calc.cos(aa) * sgn
    draw.line(P(cx + 5 * s * calc.cos(aa) + 3.6 * s * nx, cy + 5 * s * calc.sin(aa) + 3.6 * s * ny),
              P(cx + arm * calc.cos(aa) + 3.6 * s * nx, cy + arm * calc.sin(aa) + 3.6 * s * ny),
              stroke: (paint: col2, thickness: 2pt * s, cap: "round"))
  }
  draw.line(P(cx, cy), P(cx - stem * calc.cos(a), cy - stem * calc.sin(a)),
            stroke: (paint: col, thickness: 3pt * s, cap: "round"))
}
// 红色抗原帽（小椭圆）与糖块
#let antigen(x, y, s: 1.0) = {
  let pts = range(16).map(i => {
    let t = i / 16 * 2 * calc.pi
    (x + 9 * s * calc.cos(t), y + 6 * s * calc.sin(t))
  })
  curve(pts, fill: red, stroke: st(red-d, 1pt), close: true)
}
// B 细胞（鲑红圆 + 紫核 + 受体）
#let bcell(cx, cy, r: 62, nrec: 4, fill: salmon, edge: salmon-d, dots: false) = {
  circle(cx, cy, r, fill: fill, stroke: st(edge, 2pt))
  circle(cx - 4, cy - 4, r * 0.55, fill: nuc, stroke: st(nuc-d, 1.4pt))
  for i in range(5) {
    let a = i * 1.25
    curve(((cx - 4 + r * 0.26 * calc.cos(a), cy - 4 + r * 0.26 * calc.sin(a)),
           (cx - 4 + r * 0.42 * calc.cos(a + 0.5), cy - 4 + r * 0.42 * calc.sin(a + 0.5)),
           (cx - 4 + r * 0.16 * calc.cos(a + 1), cy - 4 + r * 0.16 * calc.sin(a + 1))),
          stroke: st(rgb("#b49ad0"), 1.2pt))
  }
  if dots {
    for (x, y) in ((cx + 28, cy - 16), (cx + 34, cy - 2), (cx + 26, cy + 10)) {
      circle(x, y, 4, fill: rgb("#f2c4b8"), stroke: st(red-d, 0.8pt))
    }
  }
  // 表面受体：放在 30/130/250/330 等角度
  for a0 in (300deg, 210deg, 100deg, 40deg) {
    if nrec > 0 {
      let a = a0 / 1rad
      let x = cx + r * calc.cos(a)
      let y = cy + r * calc.sin(a)
      let dx = calc.cos(a)
      let dy = calc.sin(a)
      // 重链（紫）+ 轻链（绿）
      draw.line(P(x, y), P(x + dx * 30, y + dy * 30), stroke: st(purple, 3.6pt))
      draw.line(P(x + dx * 12, y + dy * 12), P(x + dx * 30, y + dy * 30), stroke: st(green, 2.4pt))
      let nx = -dy
      let ny = dx
      draw.line(P(x + dx * 14 + nx * 6, y + dy * 14 + ny * 6), P(x + dx * 30 + nx * 6, y + dy * 30 + ny * 6),
                stroke: st(rgb("#b8a8d0"), 3pt))
    }
  }
}
// 灰色块箭头（实心多边形）
#let blockarrow(pts) = pl(pts, fill: gray, stroke: st(gray-d, 1.6pt), close: true)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：抗原结合 B 细胞受体 =================
  // 细菌（黄色杆，斜置）
  let ba = -18deg / 1rad
  let bp = ((-30, -11), (30, -11), (30, 11), (-30, 11)).map(p => (130 + p.at(0) * calc.cos(ba) - p.at(1) * calc.sin(ba),
                                                                    12 + p.at(0) * calc.sin(ba) + p.at(1) * calc.cos(ba)))
  curve(bp, fill: bact, stroke: st(bact-d, 1.6pt), close: true)
  // 细菌表面抗原（红色）
  antigen(168, 34, s: 1.2)
  // 受体 Y 接住抗原（位于细胞顶部）
  draw.line(P(252, 86), P(250, 62), stroke: st(purple, 4pt))
  draw.line(P(250, 62), P(236, 44), stroke: st(purple, 4pt))
  draw.line(P(250, 62), P(266, 44), stroke: st(purple, 4pt))
  draw.line(P(246, 56), P(228, 48), stroke: st(green, 2.8pt))
  // B 细胞
  bcell(250, 150, r: 66, dots: true)
  txt(110, 44, [B 细胞上的抗原], size: 8.6pt)
  txt(110, 62, [细菌], size: 8.6pt)
  draw.line(P(172, 40), P(160, 32), stroke: st(ink, 1.2pt))
  txt(492, 40, [B 细胞受体], size: 8.6pt)
  draw.line(P(486, 46), P(272, 48), stroke: st(ink, 1.2pt))
  txt(492, 106, [B 细胞], size: 8.8pt)
  draw.line(P(486, 108), P(318, 114), stroke: st(ink, 1.2pt))

  // 向下块箭头
  blockarrow(((378, 222), (444, 222), (444, 262), (466, 262), (411, 300), (356, 262), (378, 262)))

  // ================= 中部：活化 B 细胞与辅助性 T 细胞 =================
  // 细菌抗原仍在受体上
  let bp2 = bp.map(p => (p.at(0) + 10, p.at(1) + 272))
  curve(bp2, fill: bact, stroke: st(bact-d, 1.6pt), close: true)
  antigen(178, 306, s: 1.2)
  bcell(268, 410, r: 66, fill: rgb("#f4bcae"), dots: true)
  // 克隆选择虚线内圈
  let dash = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    (268 + 44 * calc.cos(t), 410 + 44 * calc.sin(t))
  })
  curve(dash, stroke: st(rgb("#c46a58"), 1.2pt, dash: "dashed"))
  // MHC II（绿色小块，带红色抗原，位于 B 细胞右侧表面）
  pl(((330, 396), (356, 392), (360, 420), (334, 424)), fill: green, stroke: st(rgb("#5a7a2a"), 1.3pt), close: true)
  antigen(358, 406, s: 1.1)
  // 辅助性 T 细胞（绿色，右侧）
  circle(524, 400, 56, fill: lg, stroke: st(lg-d, 2pt))
  circle(520, 398, 31, fill: nuc, stroke: st(nuc-d, 1.4pt))
  for i in range(5) {
    let a = i * 1.25
    curve(((520 + 15 * calc.cos(a), 398 + 15 * calc.sin(a)),
           (520 + 24 * calc.cos(a + 0.5), 398 + 24 * calc.sin(a + 0.5)),
           (520 + 9 * calc.cos(a + 1), 398 + 9 * calc.sin(a + 1))),
          stroke: st(rgb("#b49ad0"), 1.2pt))
  }
  // TCR（黄色/橙色）与 CD4（蓝色）连接 MHC II
  draw.line(P(452, 392), P(382, 404), stroke: st(rgb("#d0a040"), 5pt))
  draw.line(P(452, 392), P(382, 404), stroke: st(rgb("#f0d060"), 3pt))
  draw.line(P(438, 368), P(378, 402), stroke: st(rgb("#7a9ad0"), 4pt))
  // 细胞因子（红色小点云，位于两细胞之间下方）
  for i in range(28) {
    let x = 366 + calc.rem(i * 37, 96)
    let y = 438 + calc.rem(i * 23, 52)
    circle(x, y, 2.8, fill: rgb("#e89080"), stroke: st(rgb("#a84a38"), 0.6pt))
  }
  // 标注
  txt(2, 352, [活化的 B 细胞正在经历], size: 8.4pt, anchor: "west")
  txt(2, 372, [克隆选择], size: 8.4pt, anchor: "west")
  draw.line(P(190, 360), P(232, 378), stroke: st(ink, 1.2pt))
  txt(376, 320, [MHC II], size: 8.4pt)
  draw.line(P(386, 330), P(340, 392), stroke: st(ink, 1.2pt))
  txt(468, 286, [CD4], size: 8.4pt)
  draw.line(P(472, 296), P(420, 364), stroke: st(ink, 1.2pt))
  txt(590, 344, [辅助性 T 细胞], size: 8.4pt)
  draw.line(P(584, 352), P(570, 378), stroke: st(ink, 1.2pt))
  txt(590, 424, [细胞因子], size: 8.4pt)
  draw.line(P(584, 428), P(470, 440), stroke: st(ink, 1.2pt))
  txt(404, 456, [T 细胞受体], size: 8.4pt)
  draw.line(P(442, 450), P(420, 404), stroke: st(ink, 1.2pt))

  // ================= 底部：克隆扩增 → 记忆 B 细胞 / 浆细胞 =================
  // 分叉灰色块箭头
  blockarrow(((372, 510), (402, 510), (382, 566), (330, 592), (306, 574), (350, 554)))
  blockarrow(((434, 510), (464, 510), (452, 554), (496, 574), (472, 592), (426, 566)))
  txt(402, 580, [由于细胞增殖导致的克隆扩增], size: 8.6pt)
  txt(402, 600, [到细胞增殖], size: 8.6pt)

  // 记忆 B 细胞（左侧 4 个）
  for (x, y, r) in ((106, 636, 34), (238, 640, 34), (118, 756, 34), (240, 760, 34)) {
    circle(x, y, r, fill: salmon, stroke: st(salmon-d, 1.8pt))
    circle(x - 2, y - 2, r * 0.52, fill: nuc, stroke: st(nuc-d, 1.2pt))
    // 受体
    for a0 in (300deg, 210deg, 40deg) {
      let a = a0 / 1rad
      let px = x + r * calc.cos(a)
      let py = y + r * calc.sin(a)
      draw.line(P(px, py), P(px + 14 * calc.cos(a), py + 14 * calc.sin(a)), stroke: st(purple, 2.8pt))
      draw.line(P(px + 6 * calc.cos(a), py + 6 * calc.sin(a)), P(px + 14 * calc.cos(a), py + 14 * calc.sin(a)), stroke: st(green, 2pt))
    }
  }
  txt(156, 796, [记忆 B 细胞], size: 8.8pt)

  // 浆细胞（右侧 4 个，核偏位）
  for (x, y, r) in ((584, 636, 34), (700, 640, 34), (520, 756, 34), (700, 760, 34)) {
    circle(x, y, r, fill: salmon, stroke: st(salmon-d, 1.8pt))
    circle(x - 10, y - 4, r * 0.46, fill: nuc, stroke: st(nuc-d, 1.2pt))
  }
  txt(630, 796, [浆细胞], size: 8.8pt)
  // 分泌的抗体与出射小箭头
  for (x, y, a) in ((566, 596, -60), (620, 596, -40), (660, 600, -50), (730, 596, -30),
                    (540, 704, -40), (600, 704, -30), (640, 720, -50), (742, 720, -40)) {
    ab(x, y, a, s: 0.8)
  }
  // 右侧两枚淡灰箭头表示分泌输出
  draw.line(P(662, 540), P(678, 500), stroke: st(gray, 5pt), mark: (end: "triangle", fill: gray, scale: 1.8))
  draw.line(P(720, 770), P(742, 752), stroke: st(gray, 5pt), mark: (end: "triangle", fill: gray, scale: 1.8))
})
