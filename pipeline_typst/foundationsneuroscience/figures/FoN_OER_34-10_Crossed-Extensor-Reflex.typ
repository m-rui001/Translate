// ============================================================
//  图：交叉伸肌反射（FoN_OER_34-10_Crossed-Extensor-Reflex，1281x~700）
//  伤害性刺激一侧足 → Aδ 传入 → 脊髓对侧：伸肌收缩、屈肌舒张，
//  支撑身体；同侧屈肌收缩、伸肌舒张；右侧为神经元符号图例。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 星形细胞（S=灰蓝、F=橙、R=红、黑=抑制、绿=兴奋）近似用彩色小圆 + 符号
#let cellstar(x, y, kind) = {
  let (col, lab) = {
    if kind == "S" { (rgb("#4aa8c0"), [S]) }
    else if kind == "E" { (rgb("#e8a030"), [E]) }
    else if kind == "F" { (rgb("#e05030"), [F]) }
    else if kind == "I" { (rgb("#222222"), [−]) }
    else { (rgb("#4a9a6a"), [+]) }
  }
  draw.circle(P(x, y), radius: 0.12, fill: col, stroke: 1.4pt + black)
  T(P(x, y), lab, size: 8pt, fill: if kind == "I" { white } else { black })
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 脊髓横切面 ----------
  draw.circle(P(450, 170), radius: (220 * u, 160 * u), fill: rgb("#d8d8d8"), stroke: 2.4pt + black)
  // 灰质蝴蝶（浅蓝灰）
  draw.bezier(P(380, 40), P(450, 90), P(400, 60), P(430, 80), stroke: 2pt + black)
  draw.bezier(P(450, 90), P(520, 40), P(470, 80), P(500, 60), stroke: 2pt + black)
  draw.bezier(P(520, 40), P(530, 130), P(535, 80), P(532, 105), stroke: 2pt + black)
  draw.bezier(P(530, 130), P(500, 140), P(520, 130), P(510, 135), stroke: 2pt + black)
  draw.bezier(P(500, 140), P(500, 160), P(495, 150), P(498, 155), stroke: 2pt + black)
  draw.bezier(P(500, 160), P(540, 200), P(520, 170), P(535, 185), stroke: 2pt + black)
  draw.bezier(P(540, 200), P(510, 280), P(535, 230), P(525, 260), stroke: 2pt + black)
  draw.bezier(P(510, 280), P(450, 300), P(490, 295), P(470, 300), stroke: 2pt + black)
  draw.bezier(P(450, 300), P(390, 280), P(430, 300), P(410, 295), stroke: 2pt + black)
  draw.bezier(P(390, 280), P(360, 200), P(370, 250), P(365, 225), stroke: 2pt + black)
  draw.bezier(P(360, 200), P(400, 160), P(370, 180), P(385, 165), stroke: 2pt + black)
  draw.bezier(P(400, 160), P(400, 140), P(385, 150), P(392, 145), stroke: 2pt + black)
  draw.bezier(P(400, 140), P(370, 130), P(390, 135), P(380, 130), stroke: 2pt + black)
  draw.bezier(P(370, 130), P(380, 40), P(365, 90), P(370, 65), stroke: 2pt + black)
  // 灰质填充近似（浅蓝）
  draw.circle(P(450, 190), radius: (70 * u, 90 * u), fill: rgb("#a8c0d0"), stroke: none)
  draw.circle(P(450, 110), radius: (40 * u, 40 * u), fill: rgb("#a8c0d0"), stroke: none)
  // 背根与腹根
  draw.bezier(P(260, 40), P(350, 60), P(300, 45), P(330, 55), stroke: 2pt + black)
  draw.bezier(P(560, 40), P(640, 60), P(590, 45), P(620, 55), stroke: 2pt + black)
  draw.bezier(P(280, 140), P(360, 170), P(310, 155), P(340, 165), stroke: 2pt + black)
  draw.bezier(P(540, 160), P(620, 140), P(575, 155), P(600, 148), stroke: 2pt + black)
  // 背根神经节（小圆）
  draw.circle(P(300, 48), radius: 0.09, fill: rgb("#d8d8d8"), stroke: 2pt + black)
  draw.circle(P(600, 48), radius: 0.09, fill: rgb("#d8d8d8"), stroke: 2pt + black)

  // 神经元（符号）
  cellstar(360, 220, "E")
  cellstar(390, 235, "F")
  cellstar(420, 160, "E")
  cellstar(400, 190, "I")
  cellstar(500, 160, "E")
  cellstar(470, 210, "I")
  cellstar(530, 230, "F")
  cellstar(560, 220, "E")
  cellstar(480, 240, "E")
  cellstar(440, 140, "S")
  // 传出纤维（左侧，黑线）
  draw.bezier(P(360, 230), P(260, 160), P(320, 200), P(280, 175), stroke: 2pt + black)
  draw.line(P(150, 120), P(300, 120), stroke: 2pt + black)

  // ---------- 双腿 ----------
  // 左侧腿（屈曲）
  draw.bezier(P(390, 330), P(420, 400), P(400, 360), P(415, 385), stroke: 2.4pt + black)
  draw.bezier(P(420, 400), P(480, 440), P(450, 425), P(470, 440), stroke: 2.4pt + black)
  draw.bezier(P(480, 440), P(500, 520), P(490, 470), P(495, 500), stroke: 2.4pt + black)
  draw.bezier(P(500, 520), P(480, 590), P(495, 550), P(488, 580), stroke: 2.4pt + black)
  draw.bezier(P(480, 590), P(450, 590), P(465, 595), P(455, 595), stroke: 2.4pt + black)
  // 右侧腿（伸直支撑）
  draw.bezier(P(520, 330), P(540, 420), P(525, 370), P(535, 400), stroke: 2.4pt + black)
  draw.bezier(P(540, 420), P(560, 520), P(550, 470), P(555, 500), stroke: 2.4pt + black)
  draw.bezier(P(560, 520), P(580, 600), P(570, 560), P(578, 590), stroke: 2.4pt + black)
  draw.bezier(P(580, 600), P(610, 610), P(595, 612), P(605, 612), stroke: 2.4pt + black)
  // 肌肉（条纹柱）
  let muscle(x, y) = {
    draw.line(P(x, y), P(x + 10, y + 100), stroke: 16pt + rgb("#d8a878"))
    draw.line(P(x, y), P(x + 10, y + 100), stroke: 2pt + black)
    for k in range(6) {
      draw.line(P(x - 8, y + 8 + k * 15), P(x + 12, y + 4 + k * 15), stroke: 1pt + black)
    }
  }
  muscle(440, 350)
  muscle(450, 360)
  muscle(540, 350)
  muscle(550, 360)
  // 伤害性感受器（左足红块 + 黄色星）
  draw.rect(P(360, 610), P(410, 635), fill: rgb("#c0302a"), stroke: 1.4pt + black)
  cellstar(385, 595, "S")
  // 传入线（左侧绕行）
  draw.bezier(P(385, 585), P(300, 520), P(350, 560), P(320, 540), stroke: 2pt + black)
  draw.bezier(P(300, 520), P(150, 300), P(220, 420), P(180, 360), stroke: 2pt + black)
  draw.bezier(P(150, 300), P(300, 250), P(220, 280), P(270, 260), stroke: 2pt + black)
  draw.bezier(P(300, 250), P(360, 200), P(330, 230), P(345, 210), stroke: 2pt + black)

  // ---------- 标签 ----------
  T(P(220, 100), [Aδ 初级], size: 13pt, anchor: "end")
  T(P(220, 128), [传入轴突], size: 13pt, anchor: "end")
  draw.line(P(225, 110), P(310, 110), stroke: 1.8pt + black)
  T(P(120, 70), [传出纤维], size: 13pt)
  draw.line(P(120, 95), P(120, 118), stroke: 1.8pt + black)
  T(P(380, 390), [伸肌], size: 13pt, anchor: "end")
  T(P(380, 420), [舒张], size: 13pt, fill: rgb("#c0302a"), anchor: "end")
  T(P(380, 520), [屈肌], size: 13pt, anchor: "end")
  T(P(380, 550), [收缩], size: 13pt, fill: rgb("#c0302a"), anchor: "end")
  T(P(650, 390), [伸肌], size: 13pt, anchor: "start")
  T(P(650, 420), [收缩], size: 13pt, fill: rgb("#c0302a"), anchor: "start")
  T(P(650, 520), [屈肌], size: 13pt, anchor: "start")
  T(P(650, 550), [舒张], size: 13pt, fill: rgb("#c0302a"), anchor: "start")
  T(P(640, 30), [背根], size: 13pt, anchor: "start")
  T(P(640, 120), [脊神经], size: 13pt, anchor: "start")
  T(P(640, 190), [腹根], size: 13pt, anchor: "start")
  T(P(560, 270), [腹角], size: 13pt, anchor: "start")
  T(P(560, 300), [腹索], size: 13pt, anchor: "start")

  // ---------- 图例 ----------
  cellstar(800, 60, "S")
  T(P(840, 60), [伤害感受器（痛觉）受体细胞], size: 13pt, anchor: "start")
  cellstar(800, 130, "E")
  T(P(840, 130), [伸肌 α 运动神经元], size: 13pt, anchor: "start")
  cellstar(800, 200, "F")
  T(P(840, 200), [屈肌 α 运动神经元], size: 13pt, anchor: "start")
  cellstar(800, 270, "I")
  T(P(840, 270), [抑制性中间神经元], size: 13pt, anchor: "start")
  cellstar(800, 340, "X")
  T(P(840, 340), [兴奋性中间神经元], size: 13pt, anchor: "start")
})
