// =====================================================================
//  图 ch11_fig02 —— (a) 增材制造/多层堆叠结构中的「单层（Individual layers）」；
//  (b) 数字设计–打印–迭代闭环：CAD ⇄ Printer ⇄ Product
//  原图：figures/ch11_fig02.png（685×293），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 293, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 293 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let layerc = rgb("#f2ddb0")
#let layerd = rgb("#a8853a")

// 单层（圆角长条）
#let layer(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: layerc, stroke: st(layerd, 1.0pt), radius: 6pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 293), fill: white, stroke: none)

  // ================= (a) 多层堆叠 =================
  txt(8, 12, [(a)], size: 14pt)
  txt(176, 16, [各层], size: 10.5pt)
  // 左侧主体堆叠
  for (y, a, b) in (
    (58, 20, 238), (72, 12, 238), (86, 20, 152), (100, 28, 152), (114, 28, 152), (128, 28, 152),
    (142, 28, 152), (156, 28, 172), (170, 28, 152), (184, 28, 152), (198, 28, 152), (212, 28, 172),
    (226, 28, 152), (240, 28, 152), (254, 28, 152), (268, 28, 342),
  ) { layer(a, y, b, y + 11) }

  // 右侧两组堆叠
  for (y, a, b) in (
    (58, 220, 348), (72, 220, 348),
    (86, 240, 290), (100, 240, 290), (114, 240, 290), (128, 240, 290),
    (86, 304, 346), (100, 304, 346), (114, 304, 346), (128, 304, 346),
    (142, 220, 290), (156, 220, 290),
    (142, 304, 346), (156, 304, 346),
    (170, 240, 340), (184, 240, 340), (198, 304, 346), (212, 304, 346),
    (212, 240, 290), (226, 240, 290), (240, 240, 340), (254, 240, 340),
  ) { layer(a, y, b, y + 11) }

  // 指向单层的箭头（左上两个小箭头）
  ln((190, 46), (190, 58), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.3, fill: ink))
  ln((208, 46), (208, 58), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.3, fill: ink))
  arr((190, 56), (208, 56), col: ink, t: 0.8pt, scale: 0.25)

  // ================= (b) 设计–打印–迭代三角 =================
  txt(388, 14, [(b)], size: 14pt)
  let pn = (542, 56)
  let cd = (456, 198)
  let pd = (620, 198)
  circle(pn.at(0), pn.at(1), 54, fill: rgb("#bcb8dc"), stroke: none)
  circle(cd.at(0), cd.at(1), 54, fill: rgb("#a6d4d4"), stroke: none)
  circle(pd.at(0), pd.at(1), 48, fill: rgb("#a6d48c"), stroke: none)
  txt(pn.at(0), pn.at(1), [打印机], size: 12pt)
  txt(cd.at(0), cd.at(1), [CAD], size: 12pt)
  txt(pd.at(0), pd.at(1), [产品], size: 11pt)

  // 三条顺时针弧形箭头（CAD → Printer → Product → CAD）
  // CAD → Printer

  // 用显式曲线更可靠地绘制三条弧
  draw.catmull(
    P(446, 148), P(434, 136), P(436, 112), P(456, 94), P(492, 96),
    stroke: st(ink, 2.8pt), mark: (end: "stealth", scale: 0.6, fill: ink),
  )
  draw.catmull(
    P(592, 108), P(602, 92), P(626, 102), P(640, 126), P(636, 150),
    stroke: st(ink, 2.8pt), mark: (end: "stealth", scale: 0.6, fill: ink),
  )
  draw.catmull(
    P(590, 242), P(580, 256), P(545, 268), P(500, 268), P(458, 248),
    stroke: st(ink, 2.8pt), mark: (end: "stealth", scale: 0.6, fill: ink),
  )
  // 箭头文字
  txt(420, 104, [发送], size: 11pt, angle: -42deg)
  txt(650, 118, [打印], size: 11pt, angle: 62deg)
  txt(536, 286, [迭代设计], size: 11pt)
})
