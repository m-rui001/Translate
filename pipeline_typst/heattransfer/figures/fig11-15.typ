// =====================================================================
// 图 11.15 —— 掠过平板的浓度边界层：m_i 从 m_i,s 过渡到 m_i,e
// 原图：figures/fig11-15.png（1424×491）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1424
#let H = 491
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 14.02cm, height: 4.90cm, margin: (left: 0.01cm, top: 0.07cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部标题（原图斜体英文，顶部被裁切） =================
  txt(20, 40, [穿过浓度边界层由 $m_(i,s)$ 到 $m_(i,e)$。],
    size: 18pt, style: "italic", anchor: "west")

  // ================= 来流箭头 =================
  for yy in (135, 160, 185, 210, 235, 260) {
    arr((195, yy), (315, yy), t: 2.2pt, scale: 0.75)
  }
  txt(120, 160, [$U_e$], size: 13pt)
  txt(120, 198, [$m_(i,e)$], size: 13pt)

  // ================= 平板与坐标轴 =================
  draw.line(P(355, 320), P(1010, 320), stroke: st(ink, 4.0pt))
  for i in range(0, 42) {
    let xx = 380 + i * 15
    pl(((xx, 322), (xx, 340)), stroke: st(ink, 1.0pt))
  }
  // 前缘斜底与阴影
  pl(((355, 322), (420, 390), (450, 380), (355, 322)), fill: white, stroke: st(ink, 2.4pt), close: true)
  for i in range(0, 6) {
    pl(((368 + i * 8, 328 + i * 6), (392 + i * 8, 338 + i * 6)), stroke: st(ink, 0.9pt))
  }
  // y 轴
  arr((355, 320), (355, 130), t: 2.6pt, scale: 0.8)
  txt(370, 145, [$y$], size: 14pt)
  // x 轴
  arr((1010, 320), (1090, 320), t: 2.6pt, scale: 0.8)
  txt(1065, 348, [$x$], size: 14pt)
  txt(330, 300, [$s$], size: 11pt)
  txt(1015, 300, [$s$], size: 11pt)

  // ================= 浓度边界层（虚线） =================
  let bl = ()
  for i in range(0, 26) {
    let t = i / 25
    let xx = 360 + t * 430
    bl.push((xx, 305 - 150 * calc.pow(t, 0.42)))
  }
  pl(bl, stroke: st(ink, 3.0pt, dash: (12pt, 8pt)))
  pl(((790, 155), (1010, 155)), stroke: st(ink, 3.0pt, dash: (12pt, 8pt)))
  txt(580, 155, [边界层], size: 14pt)
  txt(1025, 155, [$e$], size: 12pt)
  // 近壁虚线（m_i,s）
  pl(((365, 295), (990, 295)), stroke: st(ink, 2.2pt, dash: (14pt, 8pt)))
  txt(585, 265, [$m_(i,s)$], size: 14pt)

  // 法向扩散通量 n_i,s
  arr((780, 410), (780, 255), t: 2.6pt, scale: 0.8)
  txt(805, 250, [$n_(i,s)$], size: 12pt)

  // 底部居中符号（原图截断的 equation 标记）
  txt(645, 430, [•], size: 9pt)
})
