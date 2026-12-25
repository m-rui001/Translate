// =====================================================================
// 图 9.x —— IFDS 路径边规则的数据流示意（原图 ch9_ifds.png，870×579 px）
// 左侧调用者区域包含 v0、v'、v 三个程序点（数据流事实 d1、d2、d5），
// 右侧被调用者区域包含 w、w'（事实 d3、d4）。
// 路径边用虚线表示，跨函数调用/返回的边用实线表示并标 f。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let PW = 870
#let PH = 579
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 5 * u, fill: black, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 左右两个大圆角区域（原图左右边缘略被裁切）----
  draw.rect(P(0, 0), P(300, 560), fill: white, stroke: 1.3pt)
  draw.rect(P(620, 0), P(870, 560), radius: 48 * u * 1cm, fill: white, stroke: 1.3pt)

  // ---- 左侧三个程序点 ----
  draw.rect(P(55, 20), P(160, 72), fill: white, stroke: 1.4pt)
  draw.content(P(108, 46), text(size: 15pt)[$v_0$], anchor: "center")
  dot(117, 82)
  draw.content(P(130, 100), text(size: 12pt)[$d_1$], anchor: "center")

  draw.rect(P(55, 235), P(160, 287), fill: white, stroke: 1.4pt)
  draw.content(P(100, 261), text(size: 15pt)[$v'$], anchor: "center")
  dot(117, 297)
  draw.content(P(130, 315), text(size: 12pt)[$d_2$], anchor: "center")

  draw.rect(P(55, 400), P(160, 452), fill: white, stroke: 1.4pt)
  draw.content(P(108, 426), text(size: 15pt)[$v$], anchor: "center")
  dot(117, 462)
  draw.content(P(130, 480), text(size: 12pt)[$d_5$], anchor: "center")

  // ---- 右侧被调用者两个程序点 ----
  draw.rect(P(770, 15), P(870, 67), fill: white, stroke: 1.4pt)
  draw.content(P(821, 41), text(size: 15pt)[$w$], anchor: "center")
  dot(835, 77)
  draw.content(P(850, 95), text(size: 12pt)[$d_3$], anchor: "center")

  draw.rect(P(765, 450), P(865, 502), fill: white, stroke: 1.4pt)
  draw.content(P(812, 476), text(size: 15pt)[$w'$], anchor: "center")
  dot(815, 512)
  draw.content(P(830, 530), text(size: 12pt)[$d_4$], anchor: "center")

  // ---- 左侧虚线路径边 ----
  // 粗虚线：v → v0
  draw.bezier(P(111, 459), P(115, 85),
    P(20, 380), P(20, 150),
    stroke: (thickness: 2.4pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.7))
  // 细虚线：v' → v0
  draw.bezier(P(112, 294), P(118, 85),
    P(55, 260), P(55, 130),
    stroke: (thickness: 1.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.5))

  // ---- 跨函数实线边：v' → w；v → w' ----
  draw.bezier(P(123, 297), P(829, 77),
    P(420, 190), P(650, 105),
    stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 1.6))
  draw.bezier(P(123, 462), P(809, 512),
    P(360, 510), P(600, 515),
    stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 1.6))

  // ---- 右侧虚线路径边：w → w' ----
  draw.bezier(P(840, 82), P(820, 508),
    P(985, 200), P(985, 430),
    stroke: (thickness: 1.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.5))

  // 被调用者名称 f
  draw.content(P(660, 35), text(size: 15pt, style: "italic")[f], anchor: "center")
})
