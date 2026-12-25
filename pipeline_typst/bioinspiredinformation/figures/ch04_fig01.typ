// =====================================================================
//  图 ch04_fig01 —— (a) 浮栅晶体管截面结构（Control Gate / Floating Gate / Source /
//  Drain / Bulk，隧穿层厚度 d_t）；(b) 具有迟滞回线的 I_DS–V_DS 特性
//  原图：figures/ch04_fig01.png（685×205），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 205, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 205 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let gdark = rgb("#4f7d32")
#let gmid = rgb("#6aa84f")
#let glight = rgb("#a9d18e")
#let gsub = rgb("#93c47d")

#context canvas({
  draw.rect(P(0, 0), P(W, 205), fill: white, stroke: none)

  // ================= (a) =================
  txt(8, 12, [(a)], size: 10pt)
  // 衬底与绝缘层
  draw.rect(P(2, 120), P(416, 198), fill: gsub, stroke: none)
  draw.rect(P(8, 112), P(410, 120), fill: glight, stroke: none)
  // Source / Drain 区
  draw.rect(P(94, 128), P(158, 150), fill: gmid, stroke: none)
  draw.rect(P(316, 128), P(410, 150), fill: gmid, stroke: none)
  txt(126, 139, [源极], size: 10pt)
  txt(364, 139, [漏极], size: 10pt, fill: white)
  txt(44, 170, [体区], size: 10pt)

  // 控制栅与浮栅
  draw.rect(P(186, 66), P(362, 84), fill: gdark, stroke: st(rgb("#3a5a24"), 0.6pt))
  txt(274, 77, [控制栅], size: 9pt, fill: white)
  draw.rect(P(168, 94), P(346, 110), fill: gmid, stroke: st(rgb("#3a5a24"), 0.6pt))
  txt(256, 102, [浮栅], size: 10pt, fill: white)

  // 电极接触（黑色块）
  draw.rect(P(34, 106), P(64, 114), fill: ink, stroke: none)
  draw.rect(P(102, 106), P(132, 114), fill: ink, stroke: none)
  draw.rect(P(224, 62), P(256, 72), fill: ink, stroke: none)
  draw.rect(P(382, 104), P(412, 112), fill: ink, stroke: none)

  // 连线与接地
  ln((28, 40), (414, 40), stroke: st(ink, 1.0pt))
  ln((50, 40), (50, 106), stroke: st(ink, 1.0pt))
  ln((116, 40), (116, 106), stroke: st(ink, 1.0pt))
  ln((240, 40), (240, 62), stroke: st(ink, 1.0pt))
  ln((386, 40), (386, 104), stroke: st(ink, 1.0pt))
  // 节点黑点
  for x in (50, 116, 240) { circle(x, 40, 3.5, fill: ink) }
  // 接地符号（左侧）
  ln((28, 40), (28, 52), stroke: st(ink, 1.0pt))
  ln((16, 52), (40, 52), stroke: st(ink, 1.2pt))
  ln((20, 57), (36, 57), stroke: st(ink, 1.2pt))
  ln((24, 62), (32, 62), stroke: st(ink, 1.2pt))
  // 右端端子
  circle(414, 18, 4, fill: white, stroke: st(ink, 1.0pt))
  circle(386, 40, 4, fill: white, stroke: st(ink, 1.0pt))
  ln((414, 18), (386, 18), stroke: st(ink, 1.0pt))
  txt(430, 42, [$V_"DS"$], size: 11pt)
  arr((426, 26), (426, 10), col: ink, t: 0.8pt, scale: 0.3, both: true)

  // d_t 标注
  txt(290, 126, [$d_t$], size: 9pt)
  arr((300, 112), (300, 122), col: ink, t: 0.7pt, scale: 0.25, both: true)

  // ================= (b) =================
  txt(452, 12, [(b)], size: 10pt)
  let ox = 574
  let oy = 108
  arr((ox, oy + 88), (ox, 8), col: ink, t: 1.1pt, scale: 0.35)
  arr((ox - 96, oy), (674, oy), col: ink, t: 1.1pt, scale: 0.35)
  txt(606, 22, [$I_"DS"$], size: 10pt)
  txt(650, 124, [$V_"DS"$], size: 10pt)
  // 主曲线（S 形 + 高场陡升）
  let main = ()
  for k in range(61) {
    let t = -1 + 2 * k / 60
    let xx = ox + t * 88
    let yy = oy - 62 * t * t * t * 0.55 - 6 * t
    main.push((xx, yy))
  }
  draw.catmull(..main.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.2pt))
  // 正向高场两支回线
  let up1 = ((620, 102), (634, 92), (648, 60), (660, 18))
  let up2 = ((626, 104), (642, 96), (656, 66), (668, 26))
  draw.catmull(..up1.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
  draw.catmull(..up2.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
  // 负向回线（左下到右上、右下到左上形成环）
  let neg1 = ((ox, oy), (ox - 38, oy + 24), (ox - 62, oy + 46), (ox - 72, oy + 86))
  let neg2 = ((ox, oy), (ox - 28, oy + 14), (ox - 48, oy + 40), (ox - 58, oy + 64), (ox - 56, oy + 80))
  draw.catmull(..neg1.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
  draw.catmull(..neg2.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
  // "1." 与方向箭头
  txt(604, 120, [1.], size: 8pt)
  arr((606, 108), (622, 108), col: ink, t: 0.8pt, scale: 0.25)
  // 回线方向小箭头（绿色）
  let garr(a, b) = { arr(a, b, col: gdark, t: 1.2pt, scale: 0.35) }
  garr((650, 92), (636, 86))
  garr((638, 60), (650, 50))
  garr((480, 132), (492, 120))
  garr((520, 150), (528, 162))
  garr((500, 150), (506, 136))
})
