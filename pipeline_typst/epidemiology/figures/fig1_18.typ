// 图 1.18 健康平等与健康公平（Equality / Equity）示意插画
// 上半幅“Equality”：每人获得同样的自行车/设施，但轮椅使用者与儿童仍难以前行；
// 下半幅“Equity”：按每人需要配置手摇车、成人大车、中等车与儿童车，人人可参与。
// 人物与自行车为矢量图形示意近似，保留原图布局、配色、标题与数量关系。
#import "@preview/cetz:0.5.3"
#set page(width: 14.000cm, height: 7.891cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let U = 14.0cm / 660
  let P(x, y) = (x * U, -y * U)
  let lw(px) = px * U
  let c-bg = rgb("#b9db8f")
  let c-ground = rgb("#7fb35a")
  let c-cream = rgb("#f2eee3")
  let c-judge = rgb("#4b2466")
  let c-body = rgb("#7b4b9e")
  let c-body-d = rgb("#5a3379")
  let c-helmet = rgb("#9fc4d8")
  let c-teal = rgb("#2e7d86")
  let c-gray = rgb("#aab4b4")
  let white = rgb("#ffffff")

  // 背景与地面色带
  rect(P(0, 0), P(660, 372), fill: c-bg, stroke: none)
  rect(P(0, 150), P(660, 186), fill: c-ground, stroke: none)
  rect(P(0, 326), P(660, 364), fill: c-ground, stroke: none)

  // 标题羊皮纸形标签
  let banner(y, label) = {
    let pts = ((0, y), (78, y), (88, y + 24), (78, y + 48), (0, y + 48)).map(p => P(p.at(0), p.at(1)))
    line(..pts, close: true, fill: c-cream, stroke: none)
    content(P(10, y + 24), anchor: "west", text(size: 14pt, weight: "bold", fill: c-judge, label))
  }
  banner(0, "平等")
  banner(188, "公平")

  // ---------- 通用部件 ----------
  let wheel(cx, cy, r) = {
    circle(P(cx, cy), radius: r * U, fill: white, stroke: none)
    circle(P(cx, cy), radius: (r - 3.5) * U, fill: c-bg, stroke: none)
  }
  let frame(pts, col, th) = {
    line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: lw(th)))
  }
  // 普通自行车：两轮 + 简化车架 + 车把/车座
  let bike(x, y, r, col, seat-h: 62, bar-h: 60) = {
    wheel(x, y, r)
    wheel(x + 2.35 * r, y, r)
    // 车架（后轮轴—座管—中轴—前轮轴/车把）
    frame(((x, y), (x + r * 0.72, y - seat-h), (x + r * 1.25, y), (x, y)), col, 2.8)
    frame(((x + r * 0.72, y - seat-h), (x + r * 1.55, y - bar-h + 8)), col, 2.8)
    frame(((x + r * 1.25, y), (x + r * 1.55, y - bar-h + 8)), col, 2.8)
    frame(((x + r * 1.55, y - bar-h + 8), (x + r * 1.72, y - bar-h + 2)), col, 3.2)
    // 车座
    line(P(x + r * 0.60, y - seat-h - 2), P(x + r * 0.88, y - seat-h - 5), stroke: (paint: col, thickness: lw(4.2)))
    // 中轴曲柄
    circle(P(x + r * 1.25, y), radius: 4.5 * U, fill: col, stroke: none)
  }
  // 坐姿人物：头、头盔、躯干、上肢/下肢
  let rider(headx, heady, torso, arm, leg, hair: false, torso-col: c-body) = {
    if hair {
      // 马尾
      line(P(headx - 6, heady + 2), P(headx - 20, heady + 10), P(headx - 28, heady + 4),
        stroke: (paint: rgb("#4f74a8"), thickness: lw(5.0)))
    }
    // 头盔
    line(P(headx - 11, heady - 6), P(headx, heady - 14), P(headx + 11, heady - 7),
      stroke: (paint: c-helmet, thickness: lw(6.0)))
    // 头
    circle(P(headx, heady), radius: 8.5 * U, fill: c-body, stroke: none)
    // 躯干
    line(..torso.map(p => P(p.at(0), p.at(1))), stroke: (paint: torso-col, thickness: lw(15)))
    // 上肢
    line(..arm.map(p => P(p.at(0), p.at(1))), stroke: (paint: torso-col, thickness: lw(6.5)))
    // 下肢
    line(..leg.map(p => P(p.at(0), p.at(1))), stroke: (paint: torso-col, thickness: lw(8.5)))
  }

  // ---------- 上幅：Equality ----------
  // 1) 空置的小自行车
  bike(12, 160, 26, c-teal)
  // 2) 轮椅使用者
  bike(120, 180, 24, c-teal)
  line(P(118, 180), P(148, 180), stroke: (paint: rgb("#6f7777"), thickness: lw(4)))
  line(P(145, 160), P(152, 180), stroke: (paint: rgb("#6f7777"), thickness: lw(3)))
  content(P(145, 186), anchor: "north", text(size: 10pt, weight: "bold", fill: c-body-d, "♿"))
  rider(128, 108, ((128, 116), (130, 145)), ((128, 122), (145, 132)), ((130, 145), (120, 165)), torso-col: c-body-d)
  // 3) 高个成人骑成人大车
  bike(198, 160, 29, c-teal, seat-h: 70, bar-h: 66)
  rider(242, 52, ((240, 62), (255, 102), (240, 132)), ((250, 82), (278, 98), (292, 96)), ((242, 128), (220, 150), (236, 164)))
  // 4) 中等身材女性骑成人大车
  bike(354, 160, 28, c-teal, seat-h: 66, bar-h: 64)
  rider(400, 58, ((397, 68), (405, 102), (392, 130)), ((402, 84), (428, 98), (441, 96)), ((392, 128), (374, 152), (390, 164)), hair: true)
  // 5) 儿童骑小自行车
  bike(500, 165, 22, c-teal, seat-h: 52, bar-h: 52)
  rider(545, 92, ((545, 102), (555, 126), (546, 146)), ((552, 112), (574, 120), (585, 118)), ((546, 145), (532, 160), (544, 168)))

  // ---------- 下幅：Equity ----------
  // 1) 手摇车（卧姿）
  wheel(38, 342, 27)
  wheel(92, 342, 27)
  frame(((38, 342), (64, 312), (115, 320), (92, 342)), c-teal, 3.0)
  frame(((64, 312), (72, 300)), c-teal, 3.0)
  rider(62, 300, ((60, 308), (92, 318)), ((86, 314), (112, 300)), ((100, 322), (128, 336), (112, 350)))

  // 2) 高个成人骑大号自行车
  bike(190, 336, 30, c-teal, seat-h: 78, bar-h: 74)
  rider(248, 232, ((246, 244), (260, 292), (244, 318)), ((256, 270), (290, 288), (304, 286)), ((244, 316), (214, 334), (232, 350)))

  // 3) 中等身材女性骑中号自行车
  bike(375, 338, 28, c-teal, seat-h: 68, bar-h: 66)
  rider(422, 242, ((420, 253), (430, 288), (418, 314)), ((426, 270), (454, 286), (468, 284)), ((418, 312), (398, 332), (414, 346)), hair: true)

  // 4) 儿童骑小号自行车
  bike(548, 346, 21, c-teal, seat-h: 44, bar-h: 44)
  rider(586, 282, ((586, 290), (592, 312), (585, 328)), ((590, 298), (608, 306), (618, 304)), ((585, 327), (574, 340), (584, 348)))

  // 右下角紫色翅膀标志（原图版权标识）
  for k in range(0, 4) {
    let dy = k * 3
    line(P(618, 202 + dy), P(628, 193 + dy), P(646, 187 + dy),
      stroke: (paint: rgb("#8a5aa8"), thickness: lw(1.4)))
  }
})
