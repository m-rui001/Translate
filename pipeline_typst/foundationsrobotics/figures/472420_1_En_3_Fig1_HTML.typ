// ---------------------------------------------------------------------
// 图 3.1  双钻模型（Design Council, 2019）
// 原图：472420_1_En_3_Fig1_HTML.png（1063×958）
// 结构：灰色圆背景（Engagement / Leadership）、左右 Challenge/Outcome、
//       红色双钻路径（Discover-Define-Develop-Deliver）、中央 Principles/Methods 菱形
// ---------------------------------------------------------------------
#import "_kit.typ": *

#let W = 1063
#let H = 958
#let bg = rgb("#d2d2d2")
#let red = rgb("#dd1f2b")
#let blue = rgb("#27a8e0")
#let dgray = rgb("#4b4b4b")
#let lgray = rgb("#9a9a9a")

#fig(W, H, wcm: 13, h => {
  let (P, rect, circle, ln, arr, pl, curve, txt, lines) = (h.P, h.rect, h.circle, h.ln, h.arr, h.pl, h.curve, h.txt, h.lines)

  // ---- 灰色大圆背景与标题 ----
  circle(530, 500, 482, fill: bg)
  txt(530, 52, [参与], size: 19pt, fill: lgray, weight: "bold")
  lines(530, 88, ("连接各点并建立关系", "在不同公民、利益相关者和伙伴之间。"),
    size: 7pt, fill: dgray, anchor: "center")
  txt(530, 916, [领导力], size: 19pt, fill: lgray, weight: "bold")
  lines(530, 850, ("创造有利于创新的条件，", "包括文化变革、技能和思维方式。"),
    size: 7pt, fill: dgray, anchor: "center")

  // ---- 左右白色圆（Challenge / Outcome） ----
  circle(48, 470, 68, fill: white)
  circle(972, 470, 68, fill: white)
  circle(48, 470, 52, stroke: st(red, 2pt))
  circle(972, 470, 52, stroke: st(red, 2pt))
  txt(48, 470, [挑战], size: 5.2pt, weight: "bold")
  txt(972, 470, [成果], size: 5.2pt, weight: "bold")

  // ---- 双钻红色路径 ----
  // 左钻：左(140,470) 上(335,300) 中(522,470) 下(335,640)
  // 右钻：中(522,470) 上(710,300) 右(900,470) 下(710,640)
  let lw = 12pt
  // 左钻轮廓
  pl(((140, 470), (335, 300), (522, 470), (335, 640)), stroke: st(red, lw), close: true)
  // 右钻轮廓
  pl(((522, 470), (710, 300), (900, 470), (710, 640)), stroke: st(red, lw), close: true)
  // 中心白色小圆节点
  circle(522, 470, 10, fill: white)

  // 红色阶段箭头（沿各边中点）
  let arrow((a, b)) = {
    let (x0, y0) = a
    let (x1, y1) = b
    let mx = (x0 + x1) / 2
    let my = (y0 + y1) / 2
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    arr((mx - ux * 22, my - uy * 22), (mx + ux * 22, my + uy * 22), col: red, t: 7pt, scale: 0.45)
  }
  arrow(((140, 470), (335, 300)))
  arrow(((335, 300), (522, 470)))
  arrow(((522, 470), (335, 640)))
  arrow(((335, 640), (140, 470)))
  arrow(((522, 470), (710, 300)))
  arrow(((710, 300), (900, 470)))
  arrow(((900, 470), (710, 640)))
  arrow(((710, 640), (522, 470)))

  // 阶段名称（沿对角线旋转）
  txt(268, 522, [发现], size: 10pt, weight: "bold", angle: 48deg)
  txt(415, 522, [定义], size: 10pt, weight: "bold", angle: -48deg)
  txt(628, 522, [开发], size: 10pt, weight: "bold", angle: 48deg)
  txt(792, 522, [交付], size: 10pt, weight: "bold", angle: -48deg)

  // 钻石内竖虚线（阶段分界）
  for x in (335, 522, 710) {
    ln((x, 360), (x, 580), stroke: st(lgray, 0.6pt, dash: "dashed"))
  }

  // ---- 蓝色虚线反馈弧 ----
  let dashblue = st(blue, 1.6pt, dash: "dashed")
  let arcpts = ((218, 285), (270, 250), (330, 248))
  curve(((152, 440), (155, 360), (185, 300), (245, 262), (310, 248)), stroke: dashblue, mark: (start: "stealth", scale: 0.35, fill: blue))
  curve(((500, 520), (490, 490), (480, 465)), stroke: dashblue, mark: (end: "stealth", scale: 0.35, fill: blue))
  curve(((740, 410), (700, 395), (660, 420), (648, 465)), stroke: dashblue, mark: (end: "stealth", scale: 0.35, fill: blue))
  curve(((195, 545), (230, 620), (300, 680), (380, 705), (460, 712)), stroke: dashblue, mark: (start: "stealth", scale: 0.35, fill: blue))
  curve(((640, 712), (720, 705), (790, 675), (840, 620), (860, 575)), stroke: dashblue, mark: (end: "stealth", scale: 0.35, fill: blue))

  // ---- 中央上下白色菱形 ----
  // 上：Design Principles
  pl(((520, 132), (655, 300), (520, 470), (392, 300)), fill: white, stroke: st(rgb("#bdbdbd"), 0.8pt), close: true)
  txt(520, 205, [设计], size: 9.5pt, weight: "bold", fill: dgray)
  txt(520, 230, [原则], size: 9.5pt, weight: "bold", fill: dgray)
  ln((450, 248), (590, 248), stroke: st(dgray, 0.8pt))
  lines(520, 256, ("1. 以人为本", "2. 清晰沟通（直观且包容）", "3. 协作与共创", "4. 反复迭代"),
    size: 4.5pt, fill: dgray, anchor: "center")
  // 下：Methods Bank
  pl(((520, 548), (650, 700), (520, 820), (395, 700)), fill: white, stroke: st(rgb("#bdbdbd"), 0.8pt), close: true)
  txt(520, 620, [方法], size: 9.5pt, weight: "bold", fill: dgray)
  txt(520, 645, [资料库], size: 9.5pt, weight: "bold", fill: dgray)
  ln((450, 662), (590, 662), stroke: st(dgray, 0.8pt))
  txt(520, 682, [探索、塑造、构建], size: 6.5pt, fill: dgray)
})
