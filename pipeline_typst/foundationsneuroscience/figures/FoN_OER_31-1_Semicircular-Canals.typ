// ============================================================
//  图：半规管（FoN_OER_31-1_Semicircular-Canal，1281x~450）
//  内耳前庭系统：三个半规管（前半规管/上、后半规管、水平/外半规管）、
//  壶腹、椭圆囊/球囊与耳蜗。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  let fill = rgb("#f4d0c8")
  let oc = 2.4pt + black
  // ---------- 耳蜗（右侧螺旋） ----------
  draw.circle(P(900, 230), radius: 110 * u, fill: fill, stroke: oc)
  for i in range(4) {
    draw.arc(P(900, 230), start: 0deg, stop: 340deg, radius: (86 - i * 22) * u, stroke: 1.8pt + black)
  }
  // 前庭（耳蜗左侧连接部）
  draw.bezier(P(700, 300), P(760, 240), P(720, 270), P(740, 250), stroke: oc)
  draw.bezier(P(760, 240), P(800, 230), P(780, 230), P(790, 228), stroke: oc)
  // ---------- 前半规管（上方大环） ----------
  draw.bezier(P(650, 330), P(600, 160), P(640, 240), P(610, 190), stroke: oc)
  draw.bezier(P(600, 160), P(740, 120), P(660, 125), P(700, 115), stroke: oc)
  draw.bezier(P(740, 120), P(790, 260), P(780, 180), P(790, 220), stroke: oc)
  // 后半规管（下方环）
  draw.bezier(P(620, 380), P(600, 470), P(605, 420), P(595, 450), stroke: oc)
  draw.bezier(P(600, 470), P(740, 480), P(670, 490), P(710, 485), stroke: oc)
  draw.bezier(P(740, 480), P(760, 360), P(760, 430), P(765, 395), stroke: oc)
  // 水平半规管（左侧环）
  draw.bezier(P(600, 360), P(520, 380), P(560, 370), P(535, 380), stroke: oc)
  draw.bezier(P(520, 380), P(540, 300), P(500, 350), P(520, 320), stroke: oc)
  draw.bezier(P(540, 300), P(640, 280), P(580, 290), P(610, 285), stroke: oc)
  // 壶腹（三个小膨大）
  for (x, y) in ((655, 320), (625, 380), (585, 340)) {
    draw.circle(P(x, y), radius: (22 * u, 16 * u), fill: fill, stroke: oc)
  }
  // 填充颜色（大致）
  // 标签与箭头
  T(P(420, 70), [前], size: 13pt, anchor: "end")
  T(P(420, 98), [(上)], size: 13pt, anchor: "end")
  ARR(P(430, 85), P(590, 120), stroke: 1.8pt + black, scale: 0.45)
  T(P(420, 190), [后], size: 13pt, anchor: "end")
  ARR(P(430, 195), P(600, 230), stroke: 1.8pt + black, scale: 0.45)
  T(P(420, 315), [水平], size: 13pt, anchor: "end")
  T(P(420, 343), [(外侧)], size: 13pt, anchor: "end")
  ARR(P(430, 325), P(520, 330), stroke: 1.8pt + black, scale: 0.45)
  // 半规管括号
  draw.line(P(500, 40), P(480, 40), P(480, 360), P(500, 360), stroke: 2pt + black)
  T(P(420, 200), [半规], size: 13pt, anchor: "end")
  T(P(420, 228), [管], size: 13pt, anchor: "end")
  // 壶腹引线
  T(P(720, 430), [壶腹], size: 13pt)
  draw.line(P(700, 420), P(645, 345), stroke: 1.8pt + black)
  draw.line(P(700, 420), P(620, 395), stroke: 1.8pt + black)
  // 耳蜗引线
  T(P(920, 420), [耳蜗], size: 13pt)
  draw.line(P(920, 400), P(920, 350), stroke: 1.8pt + black)
})
