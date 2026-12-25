// =====================================================================
// 图 12.x —— 可靠性：分析结果过近似程序语义（原图 ch12_soundness1.png，630×444 px）
// 左椭圆 (P(ConcreteState))^n 中的 {P} 经 α_c 映射到右椭圆 State^n 中的下点，
// 再由竖直线对应到 [[P]]；说明 α_c 与具体语义 cf 的过近似关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.5
#let PW = 630
#let PH = 444
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 4.6 * u, fill: black, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 左右两个椭圆区域 ----
  draw.circle(P(160, 165), radius: (80 * u, 145 * u), fill: white, stroke: 0.8pt)
  draw.circle(P(483, 165), radius: (80 * u, 145 * u), fill: white, stroke: 0.8pt)

  // ---- 区域标签 ----
  draw.content(P(160, 388), text(size: 15pt)[$(cal(P)(italic("ConcreteState")))^n$], anchor: "center")
  draw.content(P(495, 388), text(size: 15pt)[$italic("State")^n$], anchor: "center")

  // ---- 点与文字 ----
  dot(143, 241)
  draw.content(P(137, 212), text(size: 14pt)[${P}$], anchor: "center")

  dot(526, 216)   // 右椭圆下点（α_c 的像）
  dot(509, 122)   // 右椭圆上点 [[P]]
  draw.content(P(509, 92), text(size: 14pt)[$[[P]]$], anchor: "center")

  // ---- α_c：左点 → 右椭圆下点 ----
  draw.bezier(P(149, 241), P(520, 216),
    P(280, 198), P(400, 205),
    stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: 1.0))
  draw.content(P(330, 188), text(size: 14pt)[$alpha_c$], anchor: "center")

  // ---- 右椭圆内下点与上点之间的竖直对应（原图为细实线，无箭头）----
  draw.line(P(526, 216), P(509, 122), stroke: 0.8pt)
})
