// =====================================================================
// 图 7.5 —— 原始埃兰滚印印痕（MDP 26S, 4773 / 4783 / 4802）
// 原图：figures/fig_7.5.jpg（1041×405）
// 三组滚印展开印痕：兽形/人形与原始埃兰符号并置，右侧为圆柱滚印
// 端面；每组下方标注 MDP 26S 编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 405
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#d8d8d8")
#let thin = (paint: ink, thickness: 0.7pt)
#let lw = (paint: ink, thickness: 1.3pt)

// 原始埃兰数字符号（短竖/三角/圆点组合）
#let signs(x, y, seed: 1) = {
  let st = seed
  for i in range(7) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let k = calc.rem(st, 5)
    let dx = i * 17 + calc.rem(st, 5)
    if k == 0 { draw.line(P(x + dx, y), P(x + dx, y - 22), stroke: (paint: ink, thickness: 1.2pt)) }
    else if k == 1 { draw.line(P(x + dx, y), P(x + dx + 7, y - 12), P(x + dx + 3, y - 22), stroke: (paint: ink, thickness: 1.0pt)) }
    else if k == 2 { draw.circle(P(x + dx, y - 10), radius: 4 * u, fill: ink, stroke: none) }
    else if k == 3 { draw.line(P(x + dx, y), P(x + dx + 10, y - 10), stroke: (paint: ink, thickness: 1.0pt)); draw.line(P(x + dx + 10, y), P(x + dx, y - 10), stroke: (paint: ink, thickness: 1.0pt)) }
    else { draw.line(P(x + dx, y), P(x + dx + 6, y - 8), P(x + dx - 4, y - 14), P(x + dx + 4, y - 22), stroke: (paint: ink, thickness: 1.0pt)) }
  }
  // 三角形/楔形
  draw.line(P(x + 8, y + 22), P(x + 16, y + 8), P(x + 24, y + 22), close: true, fill: ink, stroke: none)
}
// 兽形线描（有翼/有角四足兽）
#let beast(x, y, flip: false, s: 1) = {
  // 以 (x,y) 为躯干中心，s 为缩放
  let X(dx) = x + dx * s * (if flip { -1 } else { 1 })
  let Y(dy) = y + dy * s
  draw.line(P(X(-45), Y(0)), P(X(-25), Y(-14)), P(X(10), Y(-16)), P(X(32), Y(-8)), P(X(44), Y(-18)), P(X(52), Y(-16)), P(X(48), Y(-4)), P(X(38), Y(6)), P(X(20), Y(16)), P(X(-10), Y(18)), P(X(-30), Y(12)), P(X(-44), Y(18)), P(X(-48), Y(8)), close: true, stroke: (paint: ink, thickness: 1.2pt), fill: white)
  // 腿
  draw.line(P(X(-30), Y(12)), P(X(-36), Y(36)), P(X(-28), Y(40)), stroke: lw)
  draw.line(P(X(10), Y(16)), P(X(18), Y(40)), P(X(26), Y(38)), stroke: lw)
  draw.line(P(X(-8), Y(18)), P(X(-12), Y(42)), stroke: lw)
  draw.line(P(X(32), Y(8)), P(X(38), Y(30)), stroke: lw)
  // 翼/角
  draw.line(P(X(-12), Y(-14)), P(X(-30), Y(-38)), P(X(-6), Y(-30)), P(X(16), Y(-36)), P(X(8), Y(-16)), stroke: lw)
  draw.line(P(X(-6), Y(-14)), P(X(-18), Y(-28)), stroke: thin)
  // 眼与尾
  draw.circle(P(X(40), Y(-10)), radius: 2.2 * u, fill: ink, stroke: none)
  draw.line(P(X(-45), Y(0)), P(X(-62), Y(-12)), P(X(-66), Y(-4)), stroke: lw)
}
// 滚印端面（圆柱）
#let cylinder(x, y) = {
  draw.line(P(x, y), P(x + 20, y - 4), P(x + 22, y + 160), P(x + 2, y + 164), close: true, stroke: lw, fill: gray)
  draw.circle(P(x + 11, y + 80), radius: 3 * u, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排左：MDP 26S, 4773 =================
  // 左侧印痕（两段拼接）
  draw.line(P(14, 22), P(140, 18), P(230, 24), P(236, 150), P(150, 160), P(40, 154), P(12, 140), close: true, stroke: lw, fill: rgb("#fafafa"))
  beast(90, 80, flip: false, s: 1.1)
  beast(180, 96, flip: true, s: 0.9)
  // 右侧符号印痕
  draw.line(P(250, 24), P(360, 16), P(474, 22), P(480, 128), P(400, 142), P(320, 136), P(246, 140), close: true, stroke: lw, fill: rgb("#fafafa"))
  signs(270, 96, seed: 5); signs(350, 60, seed: 9); signs(390, 122, seed: 13)
  // 端面
  cylinder(490, 24)
  draw.content(P(360, 172), text(size: 8.0pt)[MDP 26S, 4773], anchor: "center")

  // ================= 上排右：MDP 26S, 4783 =================
  // 左边兽形段
  draw.line(P(540, 18), P(680, 14), P(776, 22), P(784, 120), P(700, 136), P(600, 132), P(544, 136), close: true, stroke: lw, fill: rgb("#fafafa"))
  beast(620, 68, flip: false, s: 1.0); beast(700, 90, flip: true, s: 0.9)
  // 符号段
  draw.line(P(792, 22), P(880, 14), P(966, 20), P(972, 128), P(900, 142), P(840, 136), P(790, 138), close: true, stroke: lw, fill: rgb("#fafafa"))
  signs(800, 96, seed: 21); signs(850, 54, seed: 27); signs(900, 118, seed: 31)
  cylinder(978, 22)
  draw.content(P(870, 172), text(size: 8.0pt)[MDP 26S, 4783], anchor: "center")

  // ================= 下排：MDP 26S, 4802 =================
  // 左段：破裂印痕
  draw.line(P(270, 220), P(400, 206), P(470, 214), P(478, 300), P(410, 326), P(330, 318), P(268, 330), close: true, stroke: lw, fill: rgb("#fafafa"))
  beast(330, 260, flip: false, s: 0.9); beast(408, 278, flip: true, s: 0.85)
  // 裂缝
  draw.line(P(372, 218), P(388, 252), P(374, 282), P(392, 316), stroke: (paint: ink, thickness: 1.0pt))
  // 中段符号
  draw.line(P(486, 214), P(596, 206), P(690, 214), P(700, 300), P(620, 314), P(540, 310), P(484, 318), close: true, stroke: lw, fill: rgb("#fafafa"))
  signs(500, 266, seed: 35); signs(560, 240, seed: 39); signs(600, 286, seed: 41)
  cylinder(704, 212)
  draw.content(P(620, 344), text(size: 8.0pt)[MDP 26S, 4802], anchor: "center")
  // 修补灰斑
  draw.line(P(486, 250), P(505, 246), P(512, 270), P(495, 282), close: true, fill: rgb("#9e9e9e"), stroke: thin)
})