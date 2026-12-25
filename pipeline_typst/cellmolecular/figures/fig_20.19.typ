// =====================================================================
// 图 20.19 —— 原始核酶“学会”催化多肽合成，原始酶接管自催化功能
// 原图：figures/fig_20.19.png（1240×583）
// 文字全部保留：Primitive ribozymes ‘learn’ to catalyze polypeptide synthesis.
// primitive ribozyme / primitive enzyme / Primitive enzyme begins to take over
// RNA’s auto-catalytic function. / Only the fittest co-catalytic pairs survive!
// 蓝色为原始核酶（RNA 折叠），绿色为原始酶（多肽折叠），弯曲箭头表示二者互作。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1240
#let H = 583
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.39pt, lang: "zh", region: "cn")

#let bblue = rgb("#1212e0")
#let ggreen = rgb("#178a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 顶部两行 ----------------
  txt(620, 46, [Primitive #text(fill: bblue)[核酶] ‘learn’ to], size: 8.08pt, weight: "bold")
  txt(620, 98, [催化多肽合成。], size: 8.08pt, weight: "bold")

  // ---------------- 左：primitive ribozyme ----------------
  txt(80, 216, [原始的], size: 7.55pt, weight: "bold")
  txt(80, 254, [核酶], size: 7.55pt, weight: "bold")

  // 环形自催化箭头（绕核酶逆时针再指向自身）
  curve(((300, 290), (255, 230), (270, 170), (340, 150), (395, 158)), stroke: st(ink, 5pt))
  arr((380, 155), (408, 168), col: ink, t: 5pt, scale: 0.65)
  curve(((255, 300), (250, 370), (300, 420), (390, 425)), stroke: st(ink, 5pt))
  arr((372, 424), (402, 420), col: ink, t: 5pt, scale: 0.65)

  // 蓝色原始核酶：不规则折叠 RNA 轮廓（粗蓝线）
  let ribo = ((392, 208), (425, 196), (442, 220), (430, 250), (450, 275), (425, 300),
              (440, 330), (470, 350), (455, 388), (420, 392), (410, 360), (385, 340),
              (390, 300), (372, 270), (395, 240), (392, 208))
  poly(ribo, stroke: st(bblue, 4.5pt))
  // 内部小环/发夹
  curve(((398, 250), (415, 262), (410, 285), (392, 292)), stroke: st(bblue, 4pt))
  curve(((430, 330), (448, 338), (442, 362), (425, 365)), stroke: st(bblue, 4pt))

  // ---------------- 两条互作箭头 ----------------
  // 上箭头：核酶 → 酶
  curve(((492, 232), (580, 195), (720, 205), (820, 228)), stroke: st(ink, 4pt))
  arr((806, 224), (834, 234), col: ink, t: 4pt, scale: 0.6)
  // 下箭头：酶 → 核酶
  curve(((860, 300), (760, 340), (620, 340), (500, 308)), stroke: st(ink, 4pt))
  arr((516, 312), (488, 304), col: ink, t: 4pt, scale: 0.6)

  // ---------------- 右：primitive enzyme ----------------
  // 绿色折叠多肽（粗绿线）
  let enz = ((880, 250), (915, 222), (950, 240), (965, 275), (940, 300),
             (970, 330), (955, 365), (915, 372), (890, 345), (865, 355),
             (850, 325), (872, 300), (855, 275), (880, 250))
  poly(enz, stroke: st(ggreen, 4.2pt))
  curve(((895, 265), (925, 280), (920, 310), (900, 320)), stroke: st(ggreen, 4pt))
  curve(((920, 330), (945, 340), (940, 355), (915, 352)), stroke: st(ggreen, 4pt))

  txt(1030, 218, [原始的], size: 7.55pt, weight: "bold")
  txt(1030, 256, [酶], size: 7.55pt, weight: "bold")

  // ---------------- 下方说明 ----------------
  txt(530, 456, [Primitive #text(fill: ggreen)[酶] begins to take], size: 7.81pt, weight: "bold")
  txt(530, 498, [超过RNA的自催化功能。], size: 7.81pt, weight: "bold")

  // ---------------- 末行 ----------------
  txt(620, 556, [只有最适合的共催化对才能存活！], size: 8.35pt, weight: "bold")
})
