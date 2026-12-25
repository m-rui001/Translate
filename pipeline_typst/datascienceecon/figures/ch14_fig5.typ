// 图 14.5 所有权网络：蝶形结构（IN-Tendrils / OUT-Tendrils / LSCC / Tubes）
// 原图 1200×619；按原图几何重绘各色区域、节点与有向箭头。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1200
#let H = 619
#let wcm = 14.6
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(10)
#let bluef = rgb("#8faadc")
#let greenf = rgb("#2ca02c")
#let tealf = rgb("#4ec9c9")
#let pinkf = rgb("#e066c8")
#let goldf = rgb("#d9a520")
#let redf = rgb("#ea6a5a")
#let nodef = rgb("#dcdcdc")
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 12pt, lang: "en")
// 节点
#let node(x, y, r: 13) = { draw.circle(P(x, y), radius: r * u * 1cm, fill: nodef, stroke: 1.4pt + ink) }
// 箭头
#let arw(a, b, w: 1.8pt) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let L = 11
  let bx = b.at(0) - ux * L
  let by = b.at(1) - uy * L
  draw.line(P(a.at(0), a.at(1)), P(bx, by), stroke: w + ink)
  let px = -uy * 5
  let py = ux * 5
  draw.line(P(bx + px, by + py), P(b.at(0), b.at(1)), P(bx - px, by - py), stroke: w + ink, fill: ink, close: true)
}
#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)
  // 下方蓝色半环（Tubes）：圆心 (610,300)，外半径 310、内半径 140，下半个环
  let cx = 610
  let cy = 290
  let outer = range(0, 61).map(i => {
    let a = calc.pi * i / 60
    (cx - 310 * calc.cos(a), cy + 285 * calc.sin(a))
  })
  let inner = range(0, 61).map(i => {
    let a = calc.pi * i / 60
    (cx - 155 * calc.cos(a), cy + 145 * calc.sin(a))
  })
  let ring = outer + inner.rev()
  draw.line(..ring.map(p => P(p.at(0), p.at(1))), close: true, fill: bluef, stroke: 2pt + ink)
  // 左侧绿色 IN 楔形
  draw.line(P(45, 148), P(398, 186), P(398, 205), P(45, 220), close: true, fill: greenf, stroke: 1.8pt + ink)
  // 右侧青色 OUT 楔形
  draw.line(P(456, 172), P(1118, 114), P(1118, 224), P(482, 190), close: true, fill: tealf, stroke: 1.8pt + ink)
  // 粉红 IN-Tendrils 斜条
  draw.line(P(172, 165), P(340, 32), P(385, 45), P(222, 188), close: true, fill: pinkf, stroke: 1.8pt + ink)
  // 金色 OUT-Tendrils 斜条
  draw.line(P(585, 52), P(610, 28), P(745, 124), P(722, 140), close: true, fill: goldf, stroke: 1.8pt + ink)
  // 顶部白色小菱形
  draw.line(P(385, 45), P(490, 18), P(610, 15), P(722, 44), P(610, 30), P(490, 30), close: true, fill: white, stroke: 1.4pt + ink)
  // 红色 LSCC 圆
  draw.circle(P(438, 170), radius: 45 * u * 1cm, fill: redf, stroke: 1.8pt + ink)

  // 绿色 IN 区域节点与箭头
  node(85, 182); node(160, 172); node(240, 176); node(315, 183)
  arw((80, 182), (145, 172)); arw((167, 172), (228, 177)); arw((247, 177), (302, 183))
  // IN-Tendrils 节点
  node(272, 122); node(332, 68)
  arw((265, 130), (325, 78)); arw((330, 78), (345, 70))
  // 顶部菱形节点
  node(500, 32); node(560, 36)
  arw((592, 34), (516, 32))
  // 金色 OUT-Tendrils 节点
  node(665, 78); node(688, 108)
  arw((665, 84), (682, 102)); arw((665, 90), (690, 115))
  // 青色 OUT 区域节点与箭头
  node(650, 175); node(760, 165); node(865, 160); node(980, 152); node(1055, 140); node(1072, 180); node(1030, 175)
  arw((652, 174), (748, 166)); arw((762, 165), (852, 161)); arw((868, 160), (968, 153)); arw((990, 152), (1043, 142))
  arw((1055, 148), (1068, 172)); arw((1068, 180), (1040, 176))
  // LSCC 内四个节点与循环箭头
  node(408, 168, r: 11); node(468, 168, r: 11); node(438, 190, r: 11); node(438, 146, r: 11)
  arw((418, 162), (428, 151)); arw((452, 146), (462, 158)); arw((470, 178), (448, 190)); arw((426, 192), (412, 177))
  // 蓝色半环内节点（左右两串）
  node(190, 278); node(170, 345); node(225, 398); node(300, 450); node(368, 462); node(450, 480); node(565, 480); node(650, 455); node(672, 415); node(738, 340)
  arw((195, 285), (174, 338)); arw((175, 352), (218, 392)); arw((232, 405), (292, 446)); arw((308, 455), (358, 462))
  arw((378, 464), (442, 478)); arw((458, 481), (555, 480)); arw((574, 478), (642, 458)); arw((655, 448), (668, 422)); arw((678, 408), (733, 348))
  node(338, 498); arw((295, 455), (333, 490))
  node(560, 372); node(590, 415); arw((558, 376), (585, 410)); arw((590, 412), (652, 452))
  // 标签
  draw.content(P(120, 34), text(size: 17pt, weight: "bold")[入向卷须], anchor: "west")
  draw.content(P(628, 62), text(size: 17pt, weight: "bold")[出向卷须], anchor: "west")
  draw.content(P(438, 122), text(size: 16pt, weight: "bold")[LSCC], anchor: "center")
  draw.content(P(10, 185), text(size: 18pt, weight: "bold")[IN], anchor: "west")
  draw.content(P(1132, 172), text(size: 16pt, weight: "bold")[OUT], anchor: "west")
  draw.content(P(48, 500), text(size: 17pt, weight: "bold")[管状分量], anchor: "west")
})
