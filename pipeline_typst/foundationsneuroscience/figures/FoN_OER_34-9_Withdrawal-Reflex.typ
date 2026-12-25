// ============================================================
//  图：回撤反射（FoN_OER_34-9_Withdrawal-Reflex，1281x~650）
//  伤害性刺激 → Aδ 传入 → 脊髓兴奋性中间神经元 → 屈肌 α 运动神经元
//  （收缩）+ 抑制性中间神经元 → 伸肌 α 运动神经元（舒张），肢体回撤。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let cellstar(x, y, kind) = {
  let (col, lab) = {
    if kind == "S" { (rgb("#4aa8c0"), [S]) }
    else if kind == "E" { (rgb("#e8a030"), [E]) }
    else if kind == "F" { (rgb("#e05030"), [F]) }
    else if kind == "I" { (rgb("#222222"), [−]) }
    else { (rgb("#4a9a6a"), [+]) }
  }
  draw.circle(P(x, y), radius: 0.11, fill: col, stroke: 1.4pt + black)
  T(P(x, y), lab, size: 7pt, fill: if kind == "I" { white } else { black })
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // 脊髓
  draw.circle(P(500, 220), radius: (200 * u, 160 * u), fill: rgb("#d8d8d8"), stroke: 2.4pt + black)
  draw.circle(P(500, 140), radius: (50 * u, 40 * u), fill: rgb("#b8b8b8"), stroke: 1.6pt + black)
  draw.circle(P(500, 300), radius: (55 * u, 45 * u), fill: rgb("#b8b8b8"), stroke: 1.6pt + black)
  draw.line(P(500, 90), P(500, 170), stroke: 2pt + black)
  draw.line(P(500, 270), P(500, 350), stroke: 2pt + black)

  // 神经元
  cellstar(390, 55, "S")
  cellstar(455, 245, "X")
  cellstar(435, 280, "I")
  cellstar(470, 315, "F")
  cellstar(450, 290, "E")
  // 传入纤维
  draw.bezier(P(390, 65), P(385, 220), P(388, 120), P(385, 180), stroke: 2.2pt + black)
  draw.bezier(P(385, 220), P(450, 242), P(410, 235), P(438, 240), stroke: 2.2pt + black)
  draw.bezier(P(385, 220), P(430, 275), P(405, 250), P(422, 268), stroke: 2.2pt + black)
  // 中间神经元连接
  draw.bezier(P(455, 258), P(468, 300), P(458, 275), P(465, 292), stroke: 2pt + black)
  draw.bezier(P(435, 292), P(445, 280), P(438, 290), P(443, 284), stroke: 1.8pt + black)
  // 传出纤维
  draw.bezier(P(470, 328), P(440, 430), P(460, 380), P(445, 415), stroke: 2pt + black)
  draw.bezier(P(450, 302), P(420, 430), P(438, 370), P(425, 410), stroke: 2pt + black)

  // 腿（回撤屈曲）
  draw.bezier(P(360, 460), P(420, 510), P(380, 480), P(410, 500), stroke: 2.4pt + black)
  draw.bezier(P(420, 510), P(520, 560), P(470, 545), P(505, 560), stroke: 2.4pt + black)
  draw.bezier(P(520, 560), P(560, 620), P(540, 590), P(555, 610), stroke: 2.4pt + black)
  draw.bezier(P(560, 620), P(610, 630), P(585, 635), P(600, 635), stroke: 2.4pt + black)
  // 肌肉（条纹）
  for i in range(3) {
    draw.line(P(410, 420 + i * 16), P(450, 480 + i * 16), stroke: 5pt + rgb("#d8a878"))
    draw.line(P(410, 420 + i * 16), P(450, 480 + i * 16), stroke: 1pt + black)
  }
  // 足底伤害性刺激（红色块 + 黄色星）
  draw.rect(P(520, 650), P(580, 675), fill: rgb("#c0302a"), stroke: 1.4pt + black)
  draw.circle(P(545, 635), radius: 0.08, fill: rgb("#f0d040"), stroke: 1.2pt + black)
  for k in range(6) {
    let a = k * 60deg
    draw.line(P(545, 635), P(545 + calc.cos(a) * 18, 635 + calc.sin(a) * 18), stroke: 1.4pt + black)
  }
  // 传入绕行线
  draw.bezier(P(545, 625), P(300, 600), P(450, 640), P(340, 620), stroke: 2pt + black)
  draw.bezier(P(300, 600), P(230, 350), P(270, 500), P(240, 430), stroke: 2pt + black)
  draw.bezier(P(230, 350), P(300, 130), P(240, 240), P(270, 170), stroke: 2pt + black)
  draw.bezier(P(300, 130), P(378, 80), P(340, 110), P(365, 90), stroke: 2pt + black)

  // 标签
  T(P(150, 115), [Aδ 初级], size: 13pt, anchor: "end")
  T(P(150, 143), [传入轴突], size: 13pt, anchor: "end")
  draw.line(P(155, 125), P(260, 150), stroke: 1.8pt + black)
  T(P(300, 430), [伸肌], size: 13pt, anchor: "end")
  T(P(300, 460), [舒张], size: 13pt, fill: rgb("#c0302a"), anchor: "end")
  T(P(300, 520), [屈肌], size: 13pt, anchor: "end")
  T(P(300, 550), [收缩], size: 13pt, fill: rgb("#c0302a"), anchor: "end")

  // 图例
  cellstar(680, 80, "S")
  T(P(720, 90), [伤害感受器（痛觉）受体细胞], size: 13pt, anchor: "start")
  cellstar(680, 150, "E")
  T(P(720, 160), [伸肌 α 运动神经元], size: 13pt, anchor: "start")
  cellstar(680, 220, "F")
  T(P(720, 230), [屈肌 α 运动神经元], size: 13pt, anchor: "start")
  cellstar(680, 290, "I")
  T(P(720, 300), [抑制性中间神经元], size: 13pt, anchor: "start")
  cellstar(680, 360, "X")
  T(P(720, 370), [兴奋性中间神经元], size: 13pt, anchor: "start")
})
