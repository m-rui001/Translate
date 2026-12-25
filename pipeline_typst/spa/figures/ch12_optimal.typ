// =====================================================================
// 图 12.x —— 最优抽象 af = α∘cf∘γ 的示意（原图 ch12_optimal.png，576×324 px）
// 左椭圆 (P(ConcreteState))^n 中上下两点由 cf 连接；
// 右椭圆 State^n 中上下两点由 af 连接；
// 上点之间为 α_c，下点之间为 γ_c。原图椭圆上缘略被裁切，这里按可见轮廓重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.5
#let PW = 576
#let PH = 324
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 4.6 * u, fill: black, stroke: none)
#let arrow(a, b, c1, c2) = draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)),
  stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: 1.0))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 左右椭圆（中心 y≈100，ry≈118；上缘接近画布顶边）----
  draw.circle(P(160, 100), radius: (86 * u, 118 * u), fill: white, stroke: 0.8pt)
  draw.circle(P(487, 100), radius: (78 * u, 118 * u), fill: white, stroke: 0.8pt)

  // ---- 区域标签 ----
  draw.content(P(160, 282), text(size: 15pt)[$(cal(P)(italic("ConcreteState")))^n$], anchor: "center")
  draw.content(P(487, 282), text(size: 15pt)[$italic("State")^n$], anchor: "center")

  // ---- 四个点 ----
  dot(128, 33)    // 左上：α_c 起点
  dot(162, 127)   // 左下：γ_c 终点 / cf 起点
  dot(459, 50)    // 右上：α_c 终点 / af 终点
  dot(510, 152)   // 右下：γ_c 起点 / af 起点

  // ---- cf：左下 → 左上 ----
  arrow((160, 122), (130, 39), (139, 90), (130, 62))
  draw.content(P(108, 84), text(size: 14pt)[$italic("cf")$], anchor: "center")

  // ---- α_c：左上 → 右上 ----
  arrow((134, 34), (453, 49), (240, 92), (360, 93))
  draw.content(P(307, 98), text(size: 14pt)[$alpha_c$], anchor: "center")

  // ---- γ_c：右下 → 左下 ----
  arrow((504, 152), (169, 130), (390, 185), (270, 180))
  draw.content(P(330, 203), text(size: 14pt)[$gamma_c$], anchor: "center")

  // ---- af：右下 → 右上 ----
  arrow((507, 146), (462, 56), (493, 110), (480, 80))
  draw.content(P(528, 86), text(size: 14pt)[$italic("af")$], anchor: "center")
})
