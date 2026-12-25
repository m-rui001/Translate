// ============================================================
// 图 38.5 —— 教学智能体 Basil 观察教师构建“线 G / S / B”并预测下一步
// 的 12 个连续画面（a–l），以及 c 中 Basil 询问线端点的对话框
// 原图：figures/fig_38_5.png（1467×1031 px）；坐标系沿用原图像素（y 向下）
// 简笔线条示意重绘：房间矩形、带节点的线、星形 Basil 角色
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1467
#let H = 1031
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")
#let gray = rgb("#4a4a4a")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 10pt)

// 画面外框（318×257）
#let frame(ox, oy) = {
  draw.rect(P(ox, oy), P(ox + 318, oy + 257), fill: white, stroke: (paint: ink, thickness: 1.6pt))
}
// 房间矩形（相对坐标）
#let room(ox, oy, x, y, w: 74, h: 44) = {
  draw.rect(P(ox + x, oy + y), P(ox + x + w, oy + y + h), fill: white,
    stroke: (paint: gray, thickness: 2.6pt))
}
// 节点小方块（带交叉线）
#let node(ox, oy, x, y) = {
  draw.rect(P(ox + x - 5, oy + y - 5), P(ox + x + 5, oy + y + 5), fill: rgb("#c8c8c8"),
    stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(ox + x - 5, oy + y - 5), P(ox + x + 5, oy + y + 5), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(ox + x - 5, oy + y + 5), P(ox + x + 5, oy + y - 5), stroke: (paint: ink, thickness: 1.4pt))
}
// 粗线 + 指定节点
#let seg(ox, oy, pts, nodes: ()) = {
  draw.line(..pts.map(((x, y)) => P(ox + x, oy + y)),
    stroke: (paint: rgb("#333333"), thickness: 2.6pt, join: "round"))
  for (x, y) in nodes {
    node(ox, oy, x, y)
  }
}
// 星形角色 Basil（8 角星 + 棋盘填充 + 笑脸）
#let basil(ox, oy, cx, cy, r) = {
  let pts = ()
  for i in range(16) {
    let a = i / 16 * 360deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.62 }
    pts.push(P(ox + cx + rr * calc.cos(a), oy + cy + rr * calc.sin(a)))
  }
  draw.line(..pts, fill: rgb("#c8c8c8"), stroke: (paint: ink, thickness: 2.2pt), close: true)
  draw.circle(P(ox + cx, oy + cy), radius: r * 0.45 * u, fill: rgb("#b4b4b4"), stroke: (paint: ink, thickness: 1.8pt))
  draw.circle(P(ox + cx - r * 0.16, oy + cy - r * 0.08), radius: 2.6 * u, fill: ink)
  draw.circle(P(ox + cx + r * 0.16, oy + cy - r * 0.08), radius: 2.6 * u, fill: ink)
  draw.line(P(ox + cx - r * 0.16, oy + cy + r * 0.12), P(ox + cx, oy + cy + r * 0.22),
    P(ox + cx + r * 0.16, oy + cy + r * 0.12), stroke: (paint: ink, thickness: 1.8pt))
}
// 字母标签
#let lb(ox, oy, x, y, s) = {
  draw.content(P(ox + x, oy + y), anchor: "center", text(size: 9.5pt)[#s])
}
// 标准三个房间
#let rooms(ox, oy) = {
  room(ox, oy, 60, 30)
  room(ox, oy, 205, 95)
  room(ox, oy, 25, 155)
}
// 图注（画面下方）
#let cap(cx, y, s) = {
  draw.content(P(cx, y), anchor: "center", text(size: 8.2pt)[#s])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ a. before ============
  let ox = 12
  let oy = 43
  frame(ox, oy)
  rooms(ox, oy)
  cap(ox + 159, 335, [a. 之前])

  // ============ b. Teacher draws line G ============
  ox = 382
  oy = 43
  frame(ox, oy)
  rooms(ox, oy)
  seg(ox, oy, ((185, 235), (250, 48)), nodes: ((185, 235), (232, 118), (250, 48)))
  basil(ox, oy, 250, 52, 27)
  lb(ox, oy, 190, 165, [G])
  cap(ox + 159, 335, [b. 教师画线 G])

  // ============ d. Teacher draws S ============
  ox = 1122
  oy = 43
  frame(ox, oy)
  rooms(ox, oy)
  seg(ox, oy, ((252, 50), (142, 232)), nodes: ((252, 50), (238, 115), (142, 232)))
  seg(ox, oy, ((40, 232), (285, 238)), nodes: ((40, 232), (120, 234), (285, 238)))
  basil(ox, oy, 288, 240, 25)
  lb(ox, oy, 212, 82, [G])
  lb(ox, oy, 232, 190, [S])
  cap(ox + 159, 335, [d. 教师画 S])

  // ============ c. 询问对话框（覆盖 b 右侧与 c 面板） ============
  draw.rect(P(620, 18), P(1122, 288), fill: rgb("#9a9a9a"), stroke: none) // 阴影
  draw.rect(P(616, 14), P(1116, 282), fill: white, stroke: (paint: ink, thickness: 3pt))
  draw.content(P(640, 46), anchor: "west", text(size: 11pt)[Why did we end the line here?])
  basil(620, 0, 92, 118, 52)
  // 按钮
  let btn(x0, y0, x1, y1, l1, l2, strong: false) = {
    draw.rect(P(x0, y0), P(x1, y1), radius: 20 * u, fill: white,
      stroke: (paint: ink, thickness: if strong { 4pt } else { 2.4pt }))
    if l2 == "" {
      draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: 9.5pt)[#l1])
    } else {
      draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 - 13), anchor: "center", text(size: 9pt)[#l1])
      draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + 15), anchor: "center", text(size: 9pt)[#l2])
    }
  }
  btn(838, 68, 1086, 112, [总在这里], "")
  btn(838, 130, 1086, 182, [询问用户位置], "", strong: true)
  btn(630, 194, 838, 262, [哎呀！忘了], [进行构造。])
  btn(852, 194, 1086, 246, [总是这么远], [距起点])
  cap(918, 335, [c. Basil 询问 G 的端点])

  // ============ e. Teacher drags S up to B ============
  ox = 12
  oy = 388
  frame(ox, oy)
  rooms(ox, oy)
  // B 框（左上）
  seg(ox, oy, ((40, 190), (40, 100), (140, 100), (140, 190)), nodes: ((40, 190), (40, 100), (140, 100), (140, 190)))
  seg(ox, oy, ((248, 30), (150, 230)), nodes: ((248, 30), (232, 120), (150, 230)))
  seg(ox, oy, ((30, 192), (285, 196)), nodes: ((30, 192), (120, 194), (285, 196)))
  basil(ox, oy, 165, 210, 27)
  lb(ox, oy, 55, 118, [B])
  lb(ox, oy, 200, 170, [S])
  cap(ox + 159, 676, [e. 教师把 S 拖到 B])

  // ============ f. Teacher drags B to G ============
  ox = 382
  oy = 388
  frame(ox, oy)
  rooms(ox, oy)
  seg(ox, oy, ((75, 135), (75, 228)), nodes: ((75, 135), (75, 228)))
  seg(ox, oy, ((75, 135), (150, 190)), nodes: ((75, 135), (150, 190)))
  seg(ox, oy, ((60, 195), (185, 200)), nodes: ((60, 195), (185, 200)))
  seg(ox, oy, ((250, 30), (148, 242)), nodes: ((250, 30), (232, 120), (148, 242)))
  seg(ox, oy, ((30, 198), (285, 196)), nodes: ((30, 198), (185, 198), (285, 196)))
  basil(ox, oy, 78, 202, 27)
  lb(ox, oy, 76, 118, [B])
  lb(ox, oy, 200, 152, [G])
  cap(ox + 159, 676, [f. 教师把 B 拖到 G])

  // ============ g. Teacher repeats grasp S ============
  ox = 750
  oy = 388
  frame(ox, oy)
  rooms(ox, oy)
  seg(ox, oy, ((42, 192), (42, 100), (132, 100), (132, 190)), nodes: ((42, 192), (42, 100), (132, 100), (132, 190)))
  seg(ox, oy, ((250, 30), (150, 232)), nodes: ((250, 30), (232, 120), (150, 232)))
  seg(ox, oy, ((30, 194), (285, 194)), nodes: ((30, 194), (130, 194), (285, 194)))
  basil(ox, oy, 160, 236, 27)
  lb(ox, oy, 65, 120, [B])
  lb(ox, oy, 200, 158, [G])
  lb(ox, oy, 200, 182, [S])
  cap(ox + 159, 676, [g. 教师再次抓取 S])

  // ============ h. Basil predicts repeat of e ============
  ox = 1122
  oy = 388
  frame(ox, oy)
  rooms(ox, oy)
  // 右上 B 框
  seg(ox, oy, ((208, 96), (286, 96), (286, 138), (208, 138), (208, 96)),
    nodes: ((208, 96), (262, 96), (286, 138), (208, 138)))
  seg(ox, oy, ((255, 40), (195, 165)), nodes: ((255, 40), (240, 100), (195, 165)))
  seg(ox, oy, ((62, 122), (282, 112)), nodes: ((62, 122), (170, 118), (282, 112)))
  basil(ox, oy, 180, 158, 27)
  lb(ox, oy, 120, 116, [S])
  lb(ox, oy, 252, 76, [B])
  // 下方预测的第二条短斜线
  seg(ox, oy, ((172, 190), (160, 232)), nodes: ((172, 190), (160, 232)))
  cap(ox + 159, 676, [h. Basil 预测重复 e])

  // ============ i. Basil predicts step f ============
  ox = 12
  oy = 730
  frame(ox, oy)
  rooms(ox, oy)
  seg(ox, oy, ((60, 125), (60, 180), (140, 180), (140, 125), (60, 125)),
    nodes: ((60, 125), (60, 180), (140, 180), (140, 125)))
  seg(ox, oy, ((255, 32), (140, 244)), nodes: ((255, 32), (238, 120), (198, 232)))
  seg(ox, oy, ((30, 180), (285, 190)), nodes: ((30, 180), (100, 184), (285, 190)))
  basil(ox, oy, 95, 186, 27)
  lb(ox, oy, 48, 108, [B])
  lb(ox, oy, 212, 92, [G])
  cap(ox + 159, 1024, [i. Basil 预测步骤 f])

  // ============ j. Basil predicts steps e, f ============
  ox = 382
  oy = 730
  frame(ox, oy)
  rooms(ox, oy)
  seg(ox, oy, ((96, 78), (96, 132), (200, 132), (200, 78), (96, 78)),
    nodes: ((96, 78), (96, 132), (160, 132), (200, 78)))
  seg(ox, oy, ((255, 34), (150, 240)), nodes: ((255, 34), (240, 108), (150, 240)))
  seg(ox, oy, ((30, 184), (285, 186)), nodes: ((30, 184), (285, 186)))
  basil(ox, oy, 105, 128, 27)
  cap(ox + 159, 1024, [j. Basil 预测步骤 e、f])

  // ============ k. Basil cannot predict e ============
  ox = 750
  oy = 730
  frame(ox, oy)
  // 房间改为居中竖排的三间
  room(ox, oy, 62, 78, w: 74, h: 42)
  room(ox, oy, 48, 132, w: 74, h: 42)
  room(ox, oy, 46, 188, w: 74, h: 42)
  seg(ox, oy, ((20, 45), (298, 42)), nodes: ((20, 45), (160, 43), (298, 42)))
  basil(ox, oy, 158, 66, 27)
  seg(ox, oy, ((238, 84), (146, 248)), nodes: ((238, 84), (230, 140), (146, 248)))
  cap(ox + 159, 1024, [k. Basil 无法预测 e])

  // ============ l. Teacher removes S, G; done ============
  ox = 1122
  oy = 730
  frame(ox, oy)
  room(ox, oy, 95, 62, w: 74, h: 42)
  room(ox, oy, 95, 132, w: 74, h: 42)
  room(ox, oy, 95, 202, w: 74, h: 42)
  cap(ox + 159, 1024, [l. 教师移除 S、G；结束])
}, length: 1cm)
