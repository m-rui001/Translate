// =====================================================================
//  图 ch03_fig01 —— 阻变器件截面示意：(a) 氧空位聚集形成导电细丝；
//  (b) 氧离子/空位在氧化物层中随机分布（金属–氧化物–金属 三明治结构）
//  原图：figures/ch03_fig01.png（685×379），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 379, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)
#set page(width: 14.0cm, height: 379 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let metal = rgb("#a6a6a6")
#let oxide = rgb("#4f7a45")
#let vac = rgb("#b32020")

#let stack(x0, x1) = {
  rect(x0, 48, x1, 80, fill: metal, stroke: none)
  rect(x0, 80, x1, 234, fill: oxide, stroke: none)
  rect(x0, 234, x1, 258, fill: metal, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 379), fill: white, stroke: none)

  // ================= (a) =================
  txt(8, 22, [(a)], size: 16pt)
  stack(4, 230)
  // 导电细丝：自下而上收窄的红色氧空位球
  let rows = ((224, 3), (214, 4), (203, 5), (192, 5), (181, 5), (170, 4), (159, 4), (148, 3), (137, 3),
    (126, 2), (115, 2), (104, 2), (93, 1), (86, 1))
  for (yy, n) in rows {
    for c in range(n) {
      let xx = 116 + (c - (n - 1) / 2) * 10
      circle(xx, yy, 4.6, fill: vac, stroke: st(rgb("#7a1010"), 0.5pt))
    }
  }
  // 文字与引线
  draw.line(P(228, 66), P(300, 66), stroke: st(ink, 3pt))
  draw.line(P(240, 160), P(300, 160), stroke: st(ink, 3pt))
  draw.line(P(228, 242), P(300, 242), stroke: st(ink, 3pt))
  draw.line(P(432, 66), P(370, 66), stroke: st(ink, 3pt))
  draw.line(P(432, 160), P(370, 160), stroke: st(ink, 3pt))
  draw.line(P(432, 242), P(370, 242), stroke: st(ink, 3pt))
  txt(334, 66, [金属], size: 14pt)
  txt(334, 160, [氧化物], size: 14pt)
  txt(334, 242, [金属], size: 14pt)
  // 箭头与标注
  arr((88, 292), (108, 222), col: ink, t: 2.4pt, scale: 0.5)
  txt(58, 328, [氧], size: 14pt)
  txt(62, 356, [空位], size: 14pt)

  // ================= (b) =================
  txt(436, 22, [(b)], size: 16pt)
  stack(440, 680)
  // 离散分布的氧离子/空位
  let dots = ((462, 120), (480, 146), (498, 134), (512, 116), (530, 140), (548, 124), (566, 108),
    (584, 132), (602, 114), (620, 138), (640, 120), (658, 136), (468, 174), (520, 160), (556, 164),
    (600, 148), (648, 174), (672, 190))
  for (x, y) in dots { circle(x, y, 6, fill: vac, stroke: none) }
  // 箭头与标注
  arr((482, 302), (536, 176), col: ink, t: 2.8pt, scale: 0.5)
  txt(466, 328, [氧离子或], size: 14pt)
  txt(476, 356, [空位], size: 14pt)
})
