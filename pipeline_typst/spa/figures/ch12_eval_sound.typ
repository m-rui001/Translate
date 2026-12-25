// =====================================================================
// 图 12.x —— 表达式求值可靠性关系示意（原图 ch12_eval_sound.png，792×618 px）
// 四个椭圆/圆角区域：P(ConcreteState)、State、P(Z)、Sign，
// 箭头表示 α_b、ceval、eval、α_a 四个映射，展示抽象求值与具体求值的交换关系。
// 说明：原图中的椭圆、点、曲线箭头均按像素位置重绘；文字标签保留数学记号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let PW = 792
#let PH = 618
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 实心点（抽象/具体元素）
#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 4.6 * u, fill: black, stroke: none)

// 椭圆区域
#let oval(cx, cy, rx, ry) = draw.circle(P(cx, cy), radius: (rx * u, ry * u),
  fill: white, stroke: 0.8pt)

// 细曲线箭头
#let arrow(p0, p1, c1, c2, scale: 1.0) = draw.bezier(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)),
  P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)),
  stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: scale))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 四个区域（椭圆）----
  oval(210, 105, 58, 104)     // 左上：P(ConcreteState)
  oval(545, 105, 58, 104)     // 右上：State
  oval(291, 434, 56, 118)     // 左下：P(Z)
  oval(634, 434, 56, 118)     // 右下：Sign

  // ---- 区域标签（位于各椭圆正下方，与原图一致）----
  draw.content(P(210, 240), text(size: 14pt)[$(cal(P)(italic("ConcreteState")))$], anchor: "center")
  draw.content(P(545, 240), text(size: 14pt)[$italic("State")$], anchor: "center")
  draw.content(P(291, 586), text(size: 14pt)[$(cal(P)(ZZ))$], anchor: "center")
  draw.content(P(634, 586), text(size: 14pt)[$italic("Sign")$], anchor: "center")

  // ---- 区域内的点 ----
  dot(197, 88)    // P(ConcreteState) 内的点
  dot(562, 105)   // State 内的点
  dot(273, 471)   // P(Z) 内的点
  dot(656, 437)   // Sign 内的上方点
  dot(622, 488)   // Sign 内的下方点

  // ---- 抽象映射 α_b：P(ConcreteState) → State ----
  arrow((202, 85), (557, 103), (330, 55), (440, 68))
  draw.content(P(367, 56), text(size: 14pt)[$alpha_b$], anchor: "center")

  // ---- 具体求值 ceval：P(ConcreteState) → P(Z) ----
  arrow((190, 93), (268, 466), (55, 250), (65, 380))
  draw.content(P(54, 350), text(size: 14pt)[$"ceval"$], anchor: "center")

  // ---- 抽象求值 eval：State → Sign ----
  arrow((568, 108), (661, 433), (715, 230), (720, 350))
  draw.content(P(742, 240), text(size: 14pt)[$"eval"$], anchor: "center")

  // ---- 抽象映射 α_a：P(Z) → Sign ----
  arrow((278, 472), (618, 488), (400, 515), (510, 520))
  draw.content(P(430, 470), text(size: 14pt)[$alpha_a$], anchor: "center")

  // ---- Sign 内两点之间的次序箭头（由上方点指向下方点）----
  draw.line(P(654, 441), P(624, 484), stroke: 0.9pt,
    mark: (end: "stealth", fill: black, scale: 1.0))

  // 白色填充的椭圆边框最后重描一次，避免曲线穿越边框时显得杂乱
  oval(210, 105, 58, 104)
  oval(545, 105, 58, 104)
  oval(291, 434, 56, 118)
  oval(634, 434, 56, 118)
})
