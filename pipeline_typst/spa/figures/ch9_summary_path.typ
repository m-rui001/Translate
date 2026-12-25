// =====================================================================
// 图 9.x —— 穿过被调用函数的过程间有效路径摘要（原图 ch9_summary_path.png，1140×582 px）
// 左侧为调用者 main 的 CFG（entry、v'、v），右侧为被调用者 f 的 CFG（entry_f、w）。
// 粗虚线 [[v]]_1 表示整条有效路径的摘要；细虚线/实线表示各段路径边与调用/返回边。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17.0
#let PW = 1140
#let PH = 582
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 5 * u, fill: black, stroke: none)
#let dashed-oval(cx, cy, rx, ry) = draw.circle(P(cx, cy), radius: (rx * u, ry * u),
  fill: white, stroke: (thickness: 1.2pt, dash: "dashed"))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 左右两个虚线椭圆 ----
  dashed-oval(220, 285, 175, 260)
  dashed-oval(912, 278, 182, 258)

  // ---- 左侧调用者程序点 ----
  draw.rect(P(180, 20), P(290, 68), fill: white, stroke: 1.4pt)
  draw.content(P(235, 44), text(size: 15pt, style: "italic")[entry], anchor: "center")
  dot(233, 78)
  draw.content(P(252, 92), text(size: 12pt)[$s$], anchor: "center")

  draw.rect(P(180, 245), P(290, 293), fill: white, stroke: 1.4pt)
  draw.content(P(235, 269), text(size: 15pt)[$v'$], anchor: "center")
  dot(235, 303)

  draw.rect(P(180, 395), P(290, 443), fill: white, stroke: 1.4pt)
  draw.content(P(235, 419), text(size: 15pt)[$v$], anchor: "center")
  dot(235, 453)

  // ---- 右侧被调用者程序点 ----
  draw.rect(P(860, 25), P(970, 73), fill: white, stroke: 1.4pt)
  draw.content(P(915, 49), text(size: 14pt)[$"entry"_f$], anchor: "center")
  dot(910, 83)

  draw.rect(P(855, 455), P(968, 503), fill: white, stroke: 1.4pt)
  draw.content(P(911, 479), text(size: 15pt)[$w$], anchor: "center")
  dot(912, 513)

  // ---- 粗虚线摘要：v → s ----
  draw.bezier(P(229, 448), P(228, 84),
    P(120, 360), P(120, 170),
    stroke: (thickness: 2.4pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.7))
  draw.content(P(118, 352), text(size: 13pt)[$[[v]]_1$], anchor: "center")

  // ---- 细虚线：s → v' ----
  draw.bezier(P(228, 84), P(230, 298),
    P(100, 150), P(100, 250),
    stroke: (thickness: 1.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.5))
  draw.content(P(222, 160), text(size: 13pt)[$[[v']]_1$], anchor: "center")

  // ---- 实线：v' → v ----
  draw.bezier(P(231, 303), P(229, 448),
    P(160, 330), P(160, 420),
    stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 1.6))

  // ---- 细虚线：v' → entry_f ----
  draw.bezier(P(240, 303), P(905, 86),
    P(500, 230), P(700, 120),
    stroke: (thickness: 1.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.5))
  draw.content(P(620, 295), text(size: 12pt)[$t_(X_1,...,X_n = E_1,...,E_n)$], anchor: "center")

  // ---- 细虚线：entry_f → w ----
  draw.bezier(P(916, 85), P(918, 508),
    P(1030, 220), P(1030, 400),
    stroke: (thickness: 1.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.5))
  draw.content(P(1008, 312), text(size: 13pt)[$[[w]]_1$], anchor: "center")

  // ---- 细虚线：v → w ----
  draw.bezier(P(240, 453), P(907, 510),
    P(500, 545), P(700, 530),
    stroke: (thickness: 1.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.5))
  draw.content(P(580, 548), text(size: 12pt)[$t_(X="result")$], anchor: "center")

  // 函数名 f
  draw.content(P(805, 50), text(size: 15pt, style: "italic")[f], anchor: "center")
})
