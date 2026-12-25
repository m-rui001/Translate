// =====================================================================
// 图 4.2 —— 小肠黏膜组织切片示意：肠绒毛(intestinal villi)与杯状细胞
//   (goblet cells，分泌黏液的浅染杯状细胞)
// 原图：4.2.jpg（524×504）；组织切片显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 524
#let H = 504
#let k = kit(W, H, wcm: 10.2)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 10.2cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let epith = rgb("#d888a0")
#let epith-d = rgb("#a85a78")
#let lam = rgb("#e8b8b8")
#let lam-d = rgb("#b87888")
#let nuc = rgb("#6a3a78")
#let gob = rgb("#f4e8dc")
#let gob-d = rgb("#c8a8a0")

// 杯状细胞（浅染椭圆杯状，位于上皮层中）
#let goblet(cx, cy, rx: 12, ry: 20) = {
  curve(((cx - rx, cy - ry * 0.2), (cx - rx * 0.8, cy - ry), (cx, cy - ry * 1.15), (cx + rx * 0.8, cy - ry),
         (cx + rx, cy - ry * 0.2), (cx + rx * 0.7, cy + ry * 0.9), (cx, cy + ry), (cx - rx * 0.7, cy + ry * 0.9)),
        fill: gob, stroke: st(gob-d, 1.4pt), close: true)
  // 内部黏原颗粒（淡点）
  for (dx, dy) in ((-3, -8), (4, -4), (-2, 4), (5, 8), (0, 10)) {
    circle(cx + dx, cy + dy, 2, fill: rgb("#e8d0c4"), stroke: none)
  }
}

// 上皮层（一条弯曲的粉紫带，带基底边界与细胞核列）
#let epithelium(pts, goblets) = {
  // 上皮带（粗线近似）
  curve(pts, stroke: st(epith-d, 34pt))
  curve(pts, stroke: st(epith, 29pt))
  // 柱状细胞核（沿深层排布的椭圆，深紫）
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    for j in range(7) {
      let t = (j + 0.5) / 7
      let x = a.at(0) + (b.at(0) - a.at(0)) * t
      let y = a.at(1) + (b.at(1) - a.at(1)) * t
      curve(((x - 3, y + 7), (x, y + 3), (x + 3, y + 7), (x + 2, y + 13), (x - 2, y + 13)),
            fill: nuc, stroke: none, close: true)
    }
  }
  // 杯状细胞
  for (gx, gy) in goblets {
    goblet(gx, gy)
  }
}

// 固有层（粉红结缔组织，散在深紫核与小血管）
#let lamina(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: lam, stroke: none)
  for i in range(46) {
    let px = x0 + 6 + calc.rem(i * 53, x1 - x0 - 12)
    let py = y0 + 6 + calc.rem(i * 37, y1 - y0 - 12)
    circle(px, py, 2.4 + calc.rem(i, 2), fill: nuc, stroke: none)
  }
  for i in range(4) {
    curve(((x0 + 10, y0 + 14 + i * 22), (x0 + 100, y0 + 8 + i * 24), (x0 + 200, y0 + 18 + i * 22), (x1 - 10, y0 + 10 + i * 24)),
          stroke: st(rgb("#c87878"), 2pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上图：肠绒毛（含左侧双箭头）=================
  // 固有层（上部切片基质）
  lamina(104, 6, 522, 156)
  // 绒毛上皮带（自左向右下倾斜的弯曲绒毛表面，上表面为腔面、下方为固有层）
  epithelium(((104, 34), (180, 28), (260, 38), (340, 30), (420, 40), (520, 30)),
             ((136, 50), (188, 52), (240, 48), (292, 54), (346, 50), (398, 56), (452, 50), (500, 54)))
  // 下缘（游离面，较深色）
  curve(((104, 20), (180, 14), (260, 24), (340, 16), (420, 26), (520, 16)), stroke: st(rgb("#f0b0c0"), 5pt))
  // 固有层内细胞（顶部）
  for i in range(18) {
    let px = 120 + calc.rem(i * 61, 380)
    let py = 100 + calc.rem(i * 29, 46)
    circle(px, py, 3, fill: nuc, stroke: none)
  }
  // 白色肠腔
  draw.rect(P(104, 158), P(522, 250), fill: white, stroke: none)
  // 左侧双箭头（intestinal villi 范围）
  draw.line(P(108, 16), P(108, 192), stroke: st(ink, 2pt), mark: (start: "triangle", end: "triangle", fill: ink, scale: 1.4))
  txt(0, 86, [肠], size: 9pt, anchor: "west")
  txt(0, 102, [绒毛], size: 9pt, anchor: "west")

  // ================= 下图：肠绒毛（下方切片）=================
  // 上皮带（绒毛上表面）
  epithelium(((104, 262), (180, 270), (260, 258), (340, 266), (420, 258), (520, 268)),
             ((150, 280), (206, 282), (262, 276), (318, 284), (374, 278), (430, 284), (486, 278)))
  // 游离面（刷状缘深色）
  curve(((104, 250), (180, 258), (260, 246), (340, 254), (420, 246), (520, 256)), stroke: st(rgb("#f0b0c0"), 5pt))
  // 固有层
  lamina(104, 316, 522, 430)
  // 隐窝（底部一排上皮细胞与杯状细胞）
  epithelium(((104, 420), (200, 430), (300, 418), (400, 428), (520, 420)),
             ((160, 402), (230, 404), (300, 400), (372, 406), (444, 402), (502, 406)))
  // 左侧双箭头
  draw.line(P(108, 256), P(108, 436), stroke: st(ink, 2pt), mark: (start: "triangle", end: "triangle", fill: ink, scale: 1.4))
  txt(0, 370, [肠], size: 9pt, anchor: "west")
  txt(0, 386, [绒毛], size: 9pt, anchor: "west")

  // ================= 中央标注：goblet cells =================
  txt(226, 190, [杯状细胞], size: 9.2pt)
  // 向上箭头（指向上图的杯状细胞）
  draw.line(P(240, 178), P(308, 62), stroke: st(ink, 1.8pt), mark: (end: "triangle", fill: ink, scale: 1.3))
  // 向下箭头（指向下图的杯状细胞）
  draw.line(P(240, 204), P(292, 270), stroke: st(ink, 1.8pt), mark: (end: "triangle", fill: ink, scale: 1.3))
})
