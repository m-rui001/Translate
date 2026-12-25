// =====================================================================
// 图 18.1 —— 从初次评估到随访的放射治疗照护流程
// 原图：fig18.1.png（1246×1156 px）
// 浅蓝圆环上顺时针排布 13 个步骤框，中心为设备与软件调试及质量保证框；
// 顶部圆环有顺时针箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1246
#let PH = 1156
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-ring = rgb("#d6dceb")
#let c-border = rgb("#3f6fa8")

// 圆角步骤框
#let sbox(x1, y1, x2, y2, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), radius: 14 * u, fill: white, stroke: (paint: c-border, thickness: 2.2pt))
  let cy = (y1 + y2) / 2
  let y0 = cy - (lines.len() - 1) * 13
  for (i, ln) in lines.enumerate() {
    draw.content(P((x1 + x2) / 2, y0 + i * 26), text(size: 9.4pt)[#ln], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 浅蓝色圆环 ----------
  draw.circle(P(623, 585), radius: 525 * u, stroke: (paint: c-ring, thickness: 42 * u), fill: none)
  // 圆环顶部顺时针箭头（位于 Toxicities monitoring 与 Patient evaluation 之间）
  draw.line(P(438, 35), P(486, 14), P(490, 60), fill: c-ring, stroke: none, close: true)

  // ---------- 中心框 ----------
  sbox(482, 485, 802, 640, ("Equipment and software", "commissioning", "and Quality Assurance"))

  // ---------- 外围 13 个步骤框（顺时针） ----------
  sbox(515, 10, 726, 112, ("Patient", "evaluation"))
  sbox(755, 65, 962, 180, ("Decision to", "+/- RT"))
  sbox(940, 232, 1150, 340, ("Dose and", "Volumes", "Prescription"))
  sbox(1022, 462, 1238, 572, ("Positioning and", "Immobilization"))
  sbox(1002, 712, 1210, 815, ("RT simulation", "imaging"))
  sbox(856, 905, 1068, 1012, ("Delineation of", "Target Volumes"))
  sbox(635, 1025, 852, 1125, ("Delineation of", "Organs at Risk"))
  sbox(395, 1025, 605, 1125, ("Planning",))
  sbox(177, 905, 390, 1015, ("Treatment plan", "approve"))
  sbox(36, 704, 248, 808, ("Patient setup",))
  sbox(10, 463, 218, 572, ("Treatment", "delivery", "or replanning"))
  sbox(96, 232, 306, 342, ("Treatment", "monitoring"))
  sbox(282, 70, 490, 180, ("Toxicities", "monitoring"))
})
