// =====================================================================
// 图 12.x —— 可靠性：分析结果的具体化过近似程序语义（原图 ch12_soundness2.png，630×450 px）
// 右椭圆 State^n 中的 [[P]] 经 γ_c 映射到左椭圆 (P(ConcreteState))^n 的上点；
// 左椭圆内上点与下点 {P} 用细实线相连（表示具体化集合包含原具体状态）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.5
#let PW = 630
#let PH = 450
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 4.6 * u, fill: black, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 左右两个椭圆区域 ----
  draw.circle(P(160, 192), radius: (80 * u, 145 * u), fill: white, stroke: 0.8pt)
  draw.circle(P(483, 192), radius: (80 * u, 145 * u), fill: white, stroke: 0.8pt)

  // ---- 区域标签 ----
  draw.content(P(160, 414), text(size: 15pt)[$(cal(P)(italic("ConcreteState")))^n$], anchor: "center")
  draw.content(P(495, 414), text(size: 15pt)[$italic("State")^n$], anchor: "center")

  // ---- 点与文字 ----
  dot(509, 130)
  draw.content(P(509, 160), text(size: 14pt)[$[[P]]$], anchor: "center")

  dot(160, 146)   // 左椭圆上点（γ_c 的像）
  dot(143, 249)   // 左椭圆下点 {P}
  draw.content(P(143, 280), text(size: 14pt)[${P}$], anchor: "center")

  // ---- γ_c：右点 → 左椭圆上点 ----
  draw.bezier(P(503, 130), P(167, 146),
    P(410, 88), P(250, 96),
    stroke: 0.9pt, mark: (end: "stealth", fill: black, scale: 1.0))
  draw.content(P(315, 70), text(size: 14pt)[$gamma_c$], anchor: "center")

  // ---- 左椭圆内上点与下点之间的细实线（无箭头）----
  draw.line(P(160, 146), P(143, 249), stroke: 0.8pt)
})
