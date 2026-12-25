// =====================================================================
// 图 11.9 —— 理想溶液与实际溶液的蒸气压–液相组成图（Raoult 定律与 Henry 定律）
// 原图：figures/fig11-09.png（952×1155）
// 说明：实线为实际总压/分压，虚线为拉乌尔定律理想线；两端稀溶液区
//       分别服从 Raoult 定律（浓端）与 Henry 定律（稀端）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 952
#let H = 1155
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  draw.line(P(75, 165), P(75, 895), stroke: st(ink, 2.6pt))
  draw.line(P(75, 895), P(710, 895), stroke: st(ink, 2.6pt))
  // 右侧竖轴
  draw.line(P(710, 165), P(710, 895), stroke: st(ink, 2.6pt))
  // 刻度
  pl(((75, 895), (85, 895)), stroke: st(ink, 1.6pt))
  pl(((700, 895), (710, 895)), stroke: st(ink, 1.6pt))
  txt(55, 920, [0], size: 10pt)
  txt(690, 930, [1.0], size: 10pt)
  txt(40, 560, rotate(-90deg, reflow: true)[蒸气压], size: 11pt)
  txt(390, 945, [液相中 $x_i$], size: 11pt)

  // ================= 曲线 =================
  // 理想总压（上凸虚线）
  draw.line(P(78, 215), P(705, 305), stroke: st(ink, 2.0pt, dash: (14pt, 8pt)))
  // 实际总压（实线，中间下凹）
  let tot = ()
  for i in range(0, 40) {
    let t = i / 39
    let x = 78 + t * 627
    let y = 215 + 90 * t - 110 * calc.sin(t * 3.14159) * 0.98
    tot.push((x, y))
  }
  curve(tot, stroke: st(ink, 2.4pt))

  // 物种 i：理想线（从 0 到 Psat_i，虚线上升）
  draw.line(P(78, 895), P(705, 305), stroke: st(ink, 2.0pt, dash: (14pt, 8pt)))
  // 物种 i：实际线（实线，轻微下凹）
  let si = ()
  for i in range(0, 40) {
    let t = i / 39
    let x = 78 + t * 627
    let y = 895 - 590 * t + 60 * calc.sin(t * 3.14159)
    si.push((x, y))
  }
  curve(si, stroke: st(ink, 2.4pt))

  // 另一物种：理想线（从 Psat 到 0，虚线下降）
  draw.line(P(78, 215), P(705, 895), stroke: st(ink, 2.0pt, dash: (14pt, 8pt)))
  // 另一物种：实际线
  let so = ()
  for i in range(0, 40) {
    let t = i / 39
    let x = 78 + t * 627
    let y = 215 + 680 * t + 55 * calc.sin(t * 3.14159)
    so.push((x, y))
  }
  curve(so, stroke: st(ink, 2.4pt))

  // ================= 曲线标签 =================
  txt(255, 200, [理想总压], size: 10pt)
  txt(275, 340, [实际总压], size: 10pt)
  txt(175, 700, [理想], size: 10pt, angle: -36deg)
  txt(200, 760, [组分 $i$], size: 10pt, angle: -30deg)
  txt(280, 815, [实际], size: 10pt, angle: -30deg)
  txt(490, 690, [其他组分], size: 10pt, angle: 37deg)
  txt(555, 735, [理想], size: 10pt, angle: 35deg)
  txt(485, 790, [实际], size: 10pt, angle: 32deg)

  // ================= Raoult 定律（顶部） =================
  txt(440, 45, [适用 Raoult 定律], size: 10pt)
  curve(((245, 55), (230, 70), (190, 180), (150, 245)), stroke: st(ink, 2.0pt))
  arr((155, 235), (140, 255), t: 1.6pt, scale: 0.6)
  curve(((600, 55), (610, 70), (640, 170), (650, 340)), stroke: st(ink, 2.0pt))
  arr((648, 325), (655, 350), t: 1.6pt, scale: 0.6)

  // ================= Henry 定律（底部） =================
  txt(420, 1105, [适用 Henry 定律], size: 10pt)
  curve(((200, 1095), (185, 1075), (160, 980), (110, 875)), stroke: st(ink, 2.0pt))
  arr((118, 890), (104, 868), t: 1.6pt, scale: 0.6)
  curve(((545, 1095), (555, 1075), (590, 985), (660, 860)), stroke: st(ink, 2.0pt))
  arr((656, 872), (665, 855), t: 1.6pt, scale: 0.6)
})
