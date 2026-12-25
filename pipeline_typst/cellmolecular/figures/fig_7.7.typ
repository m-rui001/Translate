// =====================================================================
// 图 7.7 —— 光合作用的作用光谱（Action Spectrum of Photosynthesis）
// 原图：figures/fig_7.7.png（1363×602）
// 纵轴：光合作用速率（e,.g., rate of photosynthesis，保留原图原样）；
// 横轴：波长 λ(nm)，300–700 nm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1363
#let H = 602
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, curve, txt, u) = (k.P, k.ln, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.32pt, lang: "zh", region: "cn")

#let greenc = rgb("#18a53a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  draw.content(P(680, 42), anchor: "center", text(size: 9.26pt, weight: "bold")[
    An #text(style: "italic")[作用光谱] of Photosynthesis
  ])

  // 纵轴说明
  txt(200, 225, [例如，\光合作用], size: 7.81pt, weight: "bold")

  // 坐标轴
  ln((422, 95), (422, 460), stroke: st(ink, 2.2pt))
  ln((422, 460), (1360, 460), stroke: st(ink, 2.2pt))
  for (x, lab) in ((520, [300]), (720, [400]), (910, [500]), (1100, [600]), (1310, [700])) {
    txt(x, 488, lab, size: 7.53pt, weight: "bold")
  }
  txt(840, 555, [λ(nm)], size: 11.58pt, weight: "bold")

  // 作用光谱曲线
  curve(((422, 262), (455, 230), (500, 195), (550, 165), (595, 152), (640, 165),
         (680, 195), (720, 225), (755, 240), (780, 242), (805, 225), (840, 195),
         (880, 178), (910, 176), (940, 185), (975, 190), (1010, 175), (1050, 155),
         (1090, 138), (1130, 134), (1170, 145), (1210, 170), (1250, 195), (1290, 215),
         (1330, 230)), stroke: st(greenc, 2.8pt))
})
