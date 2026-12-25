// ============================================================
//  图：α 运动神经元（FoN_OER_34-2_Alpha-Motor-Neurons，1281x~430）
//  脊髓横切面：背根（含神经节）、腹根与脊神经；前角灰质内的
//  α 运动神经元发出传出纤维经腹根离开。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 430 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 430), fill: white, stroke: none)

  let oc = 2.4pt + black
  // 脊髓轮廓（灰）
  draw.circle(P(560, 200), radius: (220 * u, 150 * u), fill: rgb("#d8d8d8"), stroke: oc)
  // 灰质蝴蝶（浅蓝）
  draw.bezier(P(440, 60), P(560, 120), P(480, 80), P(520, 100), stroke: 2pt + black)
  draw.bezier(P(560, 120), P(680, 60), P(600, 100), P(640, 80), stroke: 2pt + black)
  draw.bezier(P(680, 60), P(700, 160), P(700, 100), P(702, 130), stroke: 2pt + black)
  draw.bezier(P(700, 160), P(620, 175), P(675, 160), P(650, 170), stroke: 2pt + black)
  draw.bezier(P(620, 175), P(620, 200), P(612, 188), P(616, 196), stroke: 2pt + black)
  draw.bezier(P(620, 200), P(700, 290), P(660, 230), P(690, 265), stroke: 2pt + black)
  draw.bezier(P(700, 290), P(640, 340), P(685, 315), P(665, 335), stroke: 2pt + black)
  draw.bezier(P(640, 340), P(560, 350), P(610, 350), P(585, 352), stroke: 2pt + black)
  draw.bezier(P(560, 350), P(480, 340), P(520, 352), P(500, 345), stroke: 2pt + black)
  draw.bezier(P(480, 340), P(420, 290), P(450, 320), P(430, 302), stroke: 2pt + black)
  draw.bezier(P(420, 290), P(500, 200), P(440, 250), P(475, 215), stroke: 2pt + black)
  draw.bezier(P(500, 200), P(500, 175), P(488, 190), P(495, 182), stroke: 2pt + black)
  draw.bezier(P(500, 175), P(420, 160), P(480, 170), P(450, 160), stroke: 2pt + black)
  draw.bezier(P(420, 160), P(440, 60), P(415, 110), P(425, 85), stroke: 2pt + black)
  // 灰填充
  draw.circle(P(560, 215), radius: (70 * u, 85 * u), fill: rgb("#7fb0dc"), stroke: none)
  draw.circle(P(560, 130), radius: (45 * u, 40 * u), fill: rgb("#7fb0dc"), stroke: none)

  // 背根（上）、腹根（下）
  draw.bezier(P(360, 55), P(470, 80), P(410, 60), P(445, 72), stroke: 2pt + black)
  draw.bezier(P(660, 55), P(760, 80), P(710, 60), P(740, 72), stroke: 2pt + black)
  draw.bezier(P(390, 200), P(460, 230), P(420, 212), P(445, 222), stroke: 2pt + black)
  draw.bezier(P(680, 235), P(760, 220), P(720, 230), P(745, 224), stroke: 2pt + black)
  // 背根神经节
  draw.circle(P(390, 63), radius: 0.09, fill: rgb("#d8d8d8"), stroke: 2pt + black)
  draw.circle(P(710, 63), radius: 0.09, fill: rgb("#d8d8d8"), stroke: 2pt + black)

  // α 运动神经元（橙色星）与传出纤维（左侧）
  draw.circle(P(430, 250), radius: 0.12, fill: rgb("#e8a030"), stroke: 1.6pt + black)
  for k in range(5) {
    let a = k * 72deg
    draw.line(P(430, 250), P(430 + calc.cos(a) * 28, 250 + calc.sin(a) * 28), stroke: 1.6pt + black)
  }
  draw.bezier(P(420, 255), P(350, 300), P(390, 280), P(360, 296), stroke: 2pt + black)
  draw.bezier(P(350, 300), P(280, 300), P(310, 310), P(290, 305), stroke: 2pt + black)
  draw.line(P(170, 150), P(290, 150), stroke: 2.4pt + black)
  T(P(150, 60), [传出纤维], size: 13pt, anchor: "end")
  draw.line(P(155, 80), P(155, 148), stroke: 2pt + black)

  // 标签
  T(P(390, 415), [α 运动神经元], size: 13pt)
  draw.line(P(390, 400), P(425, 265), stroke: 1.8pt + black)
  T(P(780, 50), [背根], size: 13pt, anchor: "start")
  T(P(780, 150), [脊神经], size: 13pt, anchor: "start")
  T(P(780, 215), [腹根], size: 13pt, anchor: "start")
  T(P(600, 360), [腹角], size: 13pt, anchor: "start")
  T(P(600, 300), [腹索], size: 13pt, anchor: "start")
})
