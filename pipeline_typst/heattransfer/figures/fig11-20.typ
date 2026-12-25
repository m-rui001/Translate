// =====================================================================
// 图 11.20 —— 壁面附近的温度边界层（δ_t）与热流 q_s、扩散通量 n_i,s
// 原图：figures/fig11-20.png（1445×522）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1445
#let H = 522
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((85, 490), (85, 20), t: 3.0pt, scale: 0.8)
  txt(55, 40, [$y$], size: 12pt)
  arr((85, 440), (1400, 440), t: 3.0pt, scale: 0.8)
  txt(1390, 475, [$x$], size: 12pt)

  // ================= 边界面 e（虚线） =================
  draw.line(P(85, 100), P(1330, 100), stroke: st(ink, 2.4pt, dash: (18pt, 10pt)))
  txt(1260, 95, [$e$], size: 11pt)
  txt(865, 65, [$T_e$], size: 12pt)

  // ================= 壁面 s（粗线 + 斜线阴影） =================
  draw.line(P(90, 420), P(1350, 420), stroke: st(ink, 4.0pt))
  for i in range(0, 60) {
    let xx = 120 + i * 20
    pl(((xx, 425), (xx + 16, 445)), stroke: st(ink, 1.2pt))
  }
  draw.line(P(85, 385), P(1320, 385), stroke: st(ink, 2.4pt, dash: (18pt, 10pt)))
  txt(1300, 392, [$s$], size: 11pt)
  txt(130, 362, [$T_s$], size: 12pt)

  // ================= 边界层厚度 δ_t =================
  arr((245, 110), (245, 225), t: 2.2pt, scale: 0.65)
  arr((245, 385), (245, 270), t: 2.2pt, scale: 0.65)
  txt(220, 245, [$delta_t$], size: 10pt)

  // ================= 热流与扩散通量箭头 =================
  // q_s
  arr((360, 390), (360, 265), t: 2.2pt, scale: 0.65)
  txt(380, 310, [$q_s = -k$$ frac(d T, d y) |_s$], size: 9.6pt)
  // (nh)_i,s
  arr((660, 390), (660, 265), t: 2.2pt, scale: 0.65)
  txt(680, 310, [$(n h)_(i,s)$], size: 10pt)
  // n_i = n_i,s
  arr((950, 385), (950, 165), t: 2.2pt, scale: 0.65)
  txt(975, 255, [$n_i = n_(i,s)$], size: 10pt)
})
