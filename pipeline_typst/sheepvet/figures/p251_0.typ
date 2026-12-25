// =====================================================================
// p251_0 —— 母羊发情周期血中激素（P4、E2、LH）相对浓度变化示意图
// 原图：p251_0.jpg（942×335）
// 内容：横轴 Days（0–24，覆盖两个发情周期），纵轴 Relative blood hormone concentrations；
//       P4（洋红）双峰平台曲线、E2（青）两次卵泡期峰、LH（橙）两次排卵前峰；
//       两处 "*Ovulation" 标注；右侧 P4 曲线以虚线延伸。
// 说明：曲线按原图像素位置近似描点（示意图）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 942
#let H = 335
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let c-p4 = rgb("#b01050")     // P4 洋红
#let c-e2 = rgb("#40c0c0")     // E2 青
#let c-lh = rgb("#c06020")     // LH 橙

#let p4 = ((130, 212), (155, 212), (230, 211), (250, 200), (270, 185), (290, 160), (310, 130), (330, 120), (480, 119), (510, 124), (535, 150), (555, 185), (568, 212), (610, 212), (650, 211), (680, 202), (700, 185), (718, 155), (735, 124), (760, 119), (840, 119))
#let e2a = ((150, 212), (165, 185), (180, 148), (190, 133), (202, 145), (218, 185), (235, 212))
#let e2b = ((520, 212), (535, 175), (548, 143), (560, 134), (575, 148), (590, 178), (605, 206), (614, 212))
#let lh = ((155, 212), (168, 212), (178, 120), (188, 212), (200, 212), (260, 211), (282, 198), (300, 190), (322, 195), (345, 210), (380, 211), (392, 192), (404, 211), (480, 212), (495, 210), (520, 212), (556, 212), (575, 120), (586, 212))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  draw.line(P(130, 242), P(862, 242), stroke: st(ink, 1.2pt))
  draw.line(P(130, 242), P(130, 42), stroke: st(ink, 1.2pt))
  // x 刻度：0–24 每 4
  for i in range(0, 7) {
    let d = i * 4
    let x = 155 + d * 25
    draw.line(P(x, 242), P(x, 248), stroke: st(ink, 1pt))
    txt(x, 262, str(d), size: 8pt)
  }
  txt(445, 282, [日], size: 9pt, weight: "bold")
  txt(58, 140, [血液激素相对浓度], size: 9pt, weight: "bold", angle: -90deg)

  // ---------------- 三条激素曲线 ----------------
  pl(p4, stroke: st(c-p4, 2.2pt))
  // 右侧虚线延伸段
  draw.line(P(840, 119), P(862, 119), stroke: st(c-p4, 2.2pt, dash: (array: (5pt, 3pt))))
  pl(e2a, stroke: st(c-e2, 2.2pt))
  pl(e2b, stroke: st(c-e2, 2.2pt))
  pl(lh, stroke: st(c-lh, 2pt))

  // ---------------- 标注 ----------------
  txt(160, 100, [\*排卵], size: 7.6pt, anchor: "west")
  txt(582, 98, [\*排卵], size: 7.6pt, anchor: "west")
  txt(395, 92, [P#sub[4]], size: 8.5pt, fill: c-p4, weight: "bold")
  txt(525, 126, [E#sub[2]], size: 8.5pt, fill: c-e2, weight: "bold")
  txt(315, 190, [LH], size: 8.5pt, fill: c-lh, weight: "bold")
})
