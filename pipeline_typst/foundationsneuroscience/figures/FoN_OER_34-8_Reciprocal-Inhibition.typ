// ============================================================
//  图：交互抑制（FoN_OER_34-8_Reciprocal-Inhibition，1281x~650）
//  牵张反射中，肌梭传入在兴奋伸肌 α 运动神经元的同时，经抑制性
//  中间神经元抑制屈肌 α 运动神经元，使屈肌舒张。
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
    else { (rgb("#222222"), [−]) }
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
  cellstar(400, 60, "S")
  cellstar(470, 290, "E")
  cellstar(445, 250, "I")
  cellstar(460, 310, "F")
  // 连接
  draw.bezier(P(400, 70), P(390, 200), P(395, 120), P(392, 170), stroke: 2.2pt + black)
  draw.bezier(P(390, 200), P(465, 285), P(420, 240), P(450, 275), stroke: 2.2pt + black)
  draw.bezier(P(390, 200), P(445, 245), P(415, 225), P(438, 240), stroke: 2.2pt + black)
  // 抑制性突触（抑制中间神经元 -> 屈肌运动神经元）
  draw.circle(P(452, 265), radius: 0.045, fill: black, stroke: none)
  draw.bezier(P(445, 258), P(460, 300), P(452, 275), P(458, 292), stroke: 2pt + black)
  // 传出纤维
  draw.bezier(P(470, 305), P(430, 380), P(455, 335), P(440, 365), stroke: 2pt + black)
  draw.bezier(P(460, 322), P(440, 390), P(450, 350), P(445, 375), stroke: 2pt + black)

  // 腿
  draw.bezier(P(360, 450), P(420, 500), P(380, 470), P(410, 490), stroke: 2.4pt + black)
  draw.bezier(P(420, 500), P(500, 560), P(460, 540), P(490, 560), stroke: 2.4pt + black)
  draw.bezier(P(500, 560), P(560, 600), P(530, 585), P(550, 600), stroke: 2.4pt + black)
  draw.bezier(P(560, 600), P(620, 600), P(590, 610), P(610, 610), stroke: 2.4pt + black)
  // 肌腱
  for i in range(3) {
    draw.line(P(380, 410 + i * 16), P(450, 470 + i * 16), stroke: 5pt + rgb("#d8a878"))
    draw.line(P(380, 410 + i * 16), P(450, 470 + i * 16), stroke: 1pt + black)
  }
  draw.circle(P(370, 400), radius: 0.08, fill: rgb("#f0d040"), stroke: 1.2pt + black)
  for k in range(6) {
    let a = k * 60deg
    draw.line(P(370, 400), P(370 + calc.cos(a) * 18, 400 + calc.sin(a) * 18), stroke: 1.4pt + black)
  }
  draw.line(P(250, 390), P(330, 380), stroke: 4pt + black)
  draw.line(P(330, 380), P(350, 400), stroke: 4pt + black)
  draw.bezier(P(240, 560), P(330, 600), P(270, 590), P(300, 600), stroke: 2pt + black)
  ARR(P(240, 560), P(232, 545), stroke: 2pt + black, scale: 0.4)

  // 标签
  T(P(250, 110), [I 类初级], size: 13pt, anchor: "end")
  T(P(250, 138), [传入轴突], size: 13pt, anchor: "end")
  draw.line(P(255, 120), P(385, 130), stroke: 1.8pt + black)
  T(P(200, 390), [收缩], size: 13pt, fill: rgb("#c0302a"), anchor: "end")
  T(P(250, 390), [伸肌], size: 13pt, anchor: "end")
  T(P(520, 470), [屈肌], size: 13pt, anchor: "start")
  T(P(590, 470), [舒张], size: 13pt, fill: rgb("#c0302a"), anchor: "start")
  T(P(230, 630), [腿部运动], size: 13pt, anchor: "end")

  // 图例
  cellstar(720, 100, "S")
  T(P(760, 110), [肌梭感觉细胞], size: 13pt, anchor: "start")
  cellstar(720, 180, "E")
  T(P(760, 190), [伸肌 α 运动神经元], size: 13pt, anchor: "start")
  cellstar(720, 260, "F")
  T(P(760, 270), [屈肌 α 运动神经元], size: 13pt, anchor: "start")
  cellstar(720, 340, "I")
  T(P(760, 350), [抑制性中间神经元], size: 13pt, anchor: "start")
})
