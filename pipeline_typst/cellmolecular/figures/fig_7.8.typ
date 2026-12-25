// =====================================================================
// 图 7.8 —— 叶绿素的吸收光谱（Absorbance Spectrum of Chlorophylls）
// 原图：figures/fig_7.8.png（1345×594）
// 蓝紫光区（约 430 nm）与红光区（约 660 nm）两个吸收峰。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1345
#let H = 594
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, curve, txt, u) = (k.P, k.ln, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.32pt, lang: "zh", region: "cn")

#let bluec = rgb("#2a5a8a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(670, 42), anchor: "center", text(size: 8.68pt, weight: "bold")[
    Absorbance #text(style: "italic")[谱] of Chlorophylls
  ])

  // 纵轴说明
  txt(180, 320, [吸光度], size: 8.1pt, weight: "bold")

  // 坐标轴
  ln((385, 95), (385, 450), stroke: st(ink, 2.2pt))
  ln((385, 450), (1340, 450), stroke: st(ink, 2.2pt))
  for (x, lab) in ((480, [300]), (660, [400]), (845, [500]), (1035, [600]), (1285, [700])) {
    txt(x, 480, lab, size: 7.53pt, weight: "bold")
  }
  txt(800, 540, [λ(nm)], size: 11pt, weight: "bold")

  // 吸收光谱曲线
  curve(((385, 342), (420, 315), (460, 300), (495, 290), (530, 286), (560, 295),
         (590, 308), (615, 320), (640, 330), (655, 318), (668, 280), (680, 215),
         (695, 150), (712, 122), (730, 122), (748, 150), (765, 210), (780, 290),
         (800, 370), (825, 408), (860, 418), (920, 421), (1000, 420), (1080, 422),
         (1130, 435), (1155, 428), (1175, 390), (1195, 310), (1215, 235),
         (1235, 190), (1255, 172), (1275, 182), (1295, 225), (1315, 310),
         (1332, 400)), stroke: st(bluec, 2.8pt))
})
