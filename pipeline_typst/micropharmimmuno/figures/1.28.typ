// =====================================================================
// 图 1.28 —— 抗体依赖细胞介导的细胞毒作用（ADCC）：NK 细胞经 Fc 受体识别
// 结合在病原体表面的 IgG 并释放细胞毒素
// 原图：1.28.jpg（818×282）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 818
#let H = 282
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let nk-fill = rgb("#d4c6e0")
#let nk-edge = rgb("#a48cb8")
#let nuc = rgb("#8a6aa8")
#let nuc-d = rgb("#5e4480")
#let green = rgb("#8cb84a")
#let green-d = rgb("#5a7a26")
#let purple = rgb("#8a6ab0")
#let bact = rgb("#c8ac78")
#let bact-d = rgb("#7a6438")
#let bact-hot = rgb("#d87a48")
#let red = rgb("#e8746a")
#let red-d = rgb("#a83a30")
#let toxin = rgb("#a8cc5a")

// NK 细胞：紫色圆 + 大核 + 表面绿色 Fc 受体方块
#let nk(cx, cy, r, hot: false) = {
  circle(cx, cy, r, fill: if hot { rgb("#dcc6e0") } else { nk-fill }, stroke: st(nk-edge, 2pt))
  // 细胞核
  circle(cx + 2, cy - 2, r * 0.48, fill: nuc, stroke: nuc-d + 1.4pt)
  for i in range(5) {
    let a = i * 1.25
    curve(((cx + 2 + r * 0.22 * calc.cos(a), cy - 2 + r * 0.22 * calc.sin(a)),
           (cx + 2 + r * 0.34 * calc.cos(a + 0.5), cy - 2 + r * 0.34 * calc.sin(a + 0.5)),
           (cx + 2 + r * 0.12 * calc.cos(a + 1), cy - 2 + r * 0.12 * calc.sin(a + 1))),
          stroke: st(rgb("#b39cd4"), 1.2pt))
  }
  // 表面绿色受体（沿圆周）
  for i in range(14) {
    let a = (i * 360 / 14 + 8) * 1deg
    if calc.sin(a) < 0.86 {
      let x = cx + r * calc.cos(a)
      let y = cy + r * calc.sin(a)
      let q = ((-4, -4), (4, -4), (4, 4), (-4, 4)).map(pt => (x + pt.at(0), y + pt.at(1)))
      pl(q, fill: green, stroke: st(green-d, 0.9pt), close: true)
    }
  }
}

// IgG：紫色重链 + 绿色轻链
#let igg(cx, cy, ang) = {
  let a = ang / 1rad
  let arm = 22
  let stem = 15
  for sgn in (-1, 1) {
    let aa = a + sgn * 0.58
    draw.line(P(cx, cy), P(cx + arm * calc.cos(aa), cy + arm * calc.sin(aa)),
              stroke: (paint: purple, thickness: 3.8pt, cap: "round"))
    let nx = -calc.sin(aa) * sgn
    let ny = calc.cos(aa) * sgn
    draw.line(P(cx + 8 * calc.cos(aa) + 4.6 * nx, cy + 8 * calc.sin(aa) + 4.6 * ny),
              P(cx + arm * calc.cos(aa) + 4.6 * nx, cy + arm * calc.sin(aa) + 4.6 * ny),
              stroke: (paint: green, thickness: 2.4pt, cap: "round"))
  }
  draw.line(P(cx, cy), P(cx - stem * calc.cos(a), cy - stem * calc.sin(a)),
            stroke: (paint: purple, thickness: 3.8pt, cap: "round"))
}

// 病原体：胶囊形 + 表面红色抗原
#let pathogen(cx, cy, w, h, rot, hot: false) = {
  let a = rot / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let pts = ()
  let hl = w / 2 - h / 2
  for i in range(9) {
    let t = -calc.pi / 2 + i / 8 * calc.pi
    pts.push(rp(hl + h / 2 * calc.cos(t), h / 2 * calc.sin(t)))
  }
  for i in range(9) {
    let t = calc.pi / 2 + i / 8 * calc.pi
    pts.push(rp(-hl + h / 2 * calc.cos(t), h / 2 * calc.sin(t)))
  }
  curve(pts, fill: if hot { bact-hot } else { bact }, stroke: st(bact-d, 2pt), close: true)
  // 表面抗原（红色小圆）
  for i in range(11) {
    let t = i / 11 * 2 * calc.pi
    let x = rp((w / 2 - 2) * calc.cos(t), (h / 2 - 2) * calc.sin(t))
    circle(x.at(0), x.at(1), 7, fill: red, stroke: st(red-d, 1.3pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左面板：抗体桥接，尚未杀伤 ============
  nk(178, 62, 68)
  pathogen(204, 228, 260, 86, -8deg)
  // 三个 IgG 桥接（Fc 朝上结合 NK 细胞，Fab 朝下结合病原体抗原）
  igg(120, 142, 95deg)
  igg(196, 148, -85deg)
  igg(286, 146, -90deg)
  // 标注
  txt(100, 12, [Fc 受体], size: 8.6pt)
  draw.line(P(138, 22), P(160, 52), stroke: st(ink, 1.3pt))
  txt(122, 62, [NK 细胞], size: 8.8pt)
  draw.line(P(160, 66), P(122, 96), stroke: st(ink, 1.3pt))
  txt(56, 112, [IgG 抗体], size: 8.6pt)
  draw.line(P(112, 120), P(138, 130), stroke: st(ink, 1.3pt))
  txt(46, 190, [抗原], size: 8.6pt)
  draw.line(P(88, 190), P(122, 208), stroke: st(ink, 1.3pt))
  txt(14, 228, [病原体], size: 8.8pt)
  draw.line(P(76, 232), P(112, 228), stroke: st(ink, 1.3pt))

  // ============ 中间灰色大箭头 ============
  draw.line(P(404, 124), P(476, 124), stroke: st(rgb("#8a8a8a"), 7pt),
    mark: (end: "triangle", fill: rgb("#8a8a8a"), scale: 1.8))

  // ============ 右面板：释放细胞毒素 ============
  nk(650, 62, 68, hot: true)
  pathogen(640, 228, 260, 86, 4deg, hot: true)
  // 细胞毒素（绿色小圆，由 NK 细胞向下释放）
  for (x, y, r) in ((612, 128, 6), (638, 132, 6), (664, 140, 6), (620, 150, 5), (650, 156, 5),
                    (676, 128, 4), (598, 144, 4), (632, 168, 5), (668, 170, 4), (610, 166, 4),
                    (648, 184, 5), (684, 148, 4), (622, 182, 3), (658, 196, 4)) {
    circle(x, y, r, fill: toxin, stroke: st(rgb("#6a8a2a"), 1pt))
  }
  // 病原体表面被毒素破坏的白色裂纹
  curve(((620, 206), (630, 220), (618, 232), (634, 240)), stroke: st(white, 2.6pt))
  curve(((652, 200), (646, 214), (658, 226), (650, 242)), stroke: st(white, 2.4pt))
  // 抗体仍桥接
  igg(586, 146, 85deg)
  igg(660, 148, -88deg)
  igg(740, 146, -90deg)
  // 标注
  txt(750, 166, [细胞毒素], size: 8.8pt)
  draw.line(P(744, 164), P(696, 150), stroke: st(ink, 1.3pt))
})
