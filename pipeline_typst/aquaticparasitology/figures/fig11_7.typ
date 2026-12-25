// 图 11.7 温度升高对尾蚴排放与尾蚴寿命的影响
// 左（a）：两种温度情景下螺（中间宿主）释放尾蚴的示意——上排为 Current temperature（蓝色尾蚴），
//   下排为 Post-warming（红色尾蚴）；虚线楔形表示释放到水中的尾蚴群，右侧带叉号的为死亡尾蚴。
// 右（b）：上图为尾蚴排放量（Cercarial output, No./snail/day）随温度的单峰曲线；
//   下图为尾蚴寿命（Cercarial lifespan, hours）随温度下降的生存曲线。
// 曲线坐标逐点取自原图像素；蓝色 = Current temperature，红色 = Post-warming。
#set page(width: 12.5cm, height: 12.26cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1226
#let u = 12.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, weight: "bold", anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, weight: weight, fill: black, rotate(ang, reflow: true, body)), anchor: anchor,
)

// 配色
#let teal = rgb(26, 183, 176)
#let cyan = rgb(192, 227, 233)
#let redc = rgb(225, 105, 104)
#let bluec = rgb(67, 102, 142)
#let dark = rgb(22, 18, 19)

#context canvas({
  draw.rect((0pt, 0pt), (12.5cm, -12.26cm), fill: white, stroke: none)

  // ---------- 通用：坐标旋转（绕 body 中心） ----------
  let rot(px, py, ang) = {
    let a = ang * 1deg
    (px * calc.cos(a) - py * calc.sin(a), px * calc.sin(a) + py * calc.cos(a))
  }

  // ---------- 尾蚴（ceraria）：水滴状体 + 分叉尾 ----------
  // (bx,by) = 体部中心；ang：尾朝向角（0 向下，90 向右，-90 向左）
  let cercaria(bx, by, ang: 0, fill: cyan) = {
    let tf(px, py) = {
      let (rx, ry) = rot(px, py, ang)
      P(bx + rx, by + ry)
    }
    // 体部轮廓（水滴形，长 58、宽 28，以体中心为原点）
    let body = ((0, -32), (5, -29), (9, -22), (10, -12), (10, -1), (9, 8), (7, 16),
      (4, 22), (1, 27), (0, 28), (-1, 27), (-4, 22), (-7, 16), (-9, 8), (-10, -1),
      (-10, -12), (-9, -22), (-5, -29))
    let bp = body.map(q => tf(q.at(0), q.at(1)))
    draw.line(..bp, close: true, fill: fill, stroke: (paint: dark, thickness: 0.9pt))
    // 尾干与分叉
    draw.line(tf(0, 28), tf(0, 45), stroke: (paint: dark, thickness: 1.5pt))
    draw.line(tf(0, 45), tf(-22, 71), stroke: (paint: dark, thickness: 0.9pt))
    draw.line(tf(0, 45), tf(22, 71), stroke: (paint: dark, thickness: 0.9pt))
  }

  // ---------- 跨页重复：螺 + 虚线楔形（上下两排，dy=540） ----------
  let snail_shell(dy) = {
    // 白色螺壳（黑色粗描边）：顶点在左，体螺层在右，底缘位于 y≈520
    let sh = ((100, 520), (58, 510), (28, 492), (10, 470), (2, 448), (4, 430), (16, 416),
      (40, 406), (75, 397), (115, 386), (150, 383), (185, 391), (214, 411), (235, 438),
      (241, 462), (236, 485), (218, 505), (190, 516), (150, 520), (118, 520))
    draw.catmull(..sh.map(p => P(p.at(0), p.at(1) + dy)), close: true, fill: white,
      stroke: (paint: black, thickness: 1.8pt))
    // 壳内黑色螺线（左侧螺旋纹）
    draw.bezier(P(42, 414 + dy), P(12, 428 + dy), P(6, 450 + dy), P(22, 463 + dy),
      stroke: (paint: black, thickness: 1.6pt))
    draw.bezier(P(22, 463 + dy), P(38, 473 + dy), P(48, 486 + dy), P(62, 498 + dy),
      stroke: (paint: black, thickness: 1.6pt))
    draw.bezier(P(82, 404 + dy), P(104, 414 + dy), P(106, 432 + dy), P(92, 444 + dy),
      stroke: (paint: black, thickness: 1.4pt))
    // 壳面浅青色高光弧
    draw.bezier(P(108, 410 + dy), P(84, 428 + dy), P(76, 462 + dy), P(96, 492 + dy),
      stroke: (paint: cyan, thickness: 2pt))
    draw.bezier(P(60, 425 + dy), P(42, 436 + dy), P(36, 450 + dy), P(38, 462 + dy),
      stroke: (paint: cyan, thickness: 2pt))
  }
  let snail_body(dy) = {
    // 青绿色软体：足部向左尖出，右侧为头部
    let bd = ((14, 531), (14, 521), (36, 514), (72, 510), (150, 508), (230, 507), (270, 498),
      (305, 480), (324, 458), (332, 438), (328, 421), (314, 412), (298, 407), (283, 412),
      (266, 423), (256, 440), (252, 470), (242, 500), (215, 518), (170, 527), (100, 531), (50, 533))
    draw.catmull(..bd.map(p => P(p.at(0), p.at(1) + dy)), close: true, fill: teal,
      stroke: (paint: black, thickness: 1.8pt))
  }
  let snail(dy) = {
    snail_body(dy)
    // 两根触角（黑边 + 青色内芯）
    draw.line(P(299, 347 + dy), P(296, 406 + dy), stroke: (paint: black, thickness: 2.4pt))
    draw.line(P(299, 349 + dy), P(296, 404 + dy), stroke: (paint: teal, thickness: 1.4pt))
    draw.line(P(350, 366 + dy), P(325, 410 + dy), stroke: (paint: black, thickness: 2.4pt))
    draw.line(P(349, 368 + dy), P(326, 408 + dy), stroke: (paint: teal, thickness: 1.4pt))
    snail_shell(dy)
  }
  // 虚线楔形（左侧长边 + 下侧斜边两条粗虚线）
  let wedge(dy) = {
    let st = (paint: dark, thickness: 1.7pt, dash: (array: (16pt, 12pt), phase: 0pt))
    draw.line(P(215, 55 + dy), P(122, 320 + dy), stroke: st)
    draw.line(P(205, 345 + dy), P(455, 255 + dy), stroke: st)
  }

  // ============ 面板 a：上排（Current temperature） ============
  T(29, 26, [a], size: 10pt)
  wedge(0)
  for c in ((400, 124), (317, 141), (251, 141), (359, 186), (266, 227)) {
    cercaria(c.at(0), c.at(1), ang: 0, fill: cyan)
  }
  snail(0)
  // 死亡尾蚴（两条）与叉号
  cercaria(486, 361, ang: 90, fill: cyan)
  cercaria(548, 401, ang: -90, fill: cyan)
  draw.line(P(442, 338), P(578, 448), stroke: (paint: dark, thickness: 2.4pt))
  draw.line(P(452, 455), P(568, 335), stroke: (paint: dark, thickness: 2.4pt))

  // ============ 面板 a：下排（Post-warming，dy=540） ============
  wedge(540)
  for c in ((291, 624), (359, 644), (402, 667), (250, 683), (319, 692), (454, 698),
            (213, 720), (365, 734), (416, 745), (260, 766), (318, 774)) {
    cercaria(c.at(0), c.at(1), ang: 0, fill: redc)
  }
  snail(540)
  // 死亡尾蚴（四条）与叉号
  cercaria(410, 968, ang: 90, fill: redc)
  cercaria(560, 970, ang: 90, fill: redc)
  cercaria(450, 1005, ang: 90, fill: redc)
  cercaria(590, 1010, ang: 90, fill: redc)
  draw.line(P(435, 945), P(640, 1040), stroke: (paint: dark, thickness: 2.4pt))
  draw.line(P(465, 1050), P(605, 940), stroke: (paint: dark, thickness: 2.4pt))

  // 图例（左下）：色块 + 文字
  draw.rect(P(180, 1108), P(218, 1146), fill: bluec, stroke: none)
  T(241, 1135, [当前温度], size: 9.5pt, anchor: "west")
  draw.rect(P(180, 1181), P(218, 1219), fill: redc, stroke: none)
  T(241, 1203, [升温后], size: 9.5pt, anchor: "west")

  // ============ 面板 b：曲线图 ============
  T(695, 26, [b], size: 10pt)
  let ax = (paint: black, thickness: 1.8pt)
  // 上图坐标轴
  draw.line(P(740, 55), P(740, 556), stroke: ax)
  draw.line(P(740, 556), P(1234, 556), stroke: ax)
  // 下图坐标轴
  draw.line(P(740, 640), P(740, 1138), stroke: ax)
  draw.line(P(740, 1138), P(1234, 1138), stroke: ax)

  let curve-col(c) = (paint: c, thickness: 2pt)
  // 上图：尾蚴排放量单峰曲线（蓝色峰偏左，红色峰偏右）
  let top-blue = ((782, 556), (790, 548), (800, 534), (810, 514), (820, 488), (830, 456), (840, 417),
    (850, 370), (860, 313), (870, 263), (880, 227), (890, 202), (900, 186), (910, 178), (920, 179),
    (930, 189), (940, 206), (950, 234), (960, 272), (970, 325), (980, 380), (990, 425), (1000, 463),
    (1010, 494), (1020, 518), (1030, 537), (1040, 550), (1050, 556))
  let top-red = ((922, 556), (930, 550), (940, 536), (950, 517), (960, 492), (970, 461), (980, 422),
    (990, 377), (1000, 321), (1010, 269), (1020, 232), (1030, 205), (1040, 188), (1050, 179),
    (1060, 178), (1070, 187), (1080, 204), (1090, 229), (1100, 266), (1110, 317), (1120, 373),
    (1130, 419), (1140, 458), (1150, 490), (1160, 515), (1170, 535), (1180, 549), (1188, 556))
  draw.catmull(..top-blue.map(p => P(p.at(0), p.at(1))), stroke: curve-col(bluec))
  draw.catmull(..top-red.map(p => P(p.at(0), p.at(1))), stroke: curve-col(redc))

  // 下图：尾蚴寿命随温度下降（蓝线先降，红线后降）
  let bot-blue = ((742, 810), (760, 812), (780, 815), (800, 822), (820, 833), (840, 848), (860, 870),
    (880, 906), (900, 978), (920, 1037), (940, 1071), (960, 1091), (980, 1104), (1000, 1114),
    (1020, 1122), (1040, 1129), (1060, 1136), (1075, 1139))
  let bot-red = ((742, 810), (760, 810), (780, 810), (800, 811), (820, 813), (840, 815), (860, 817),
    (880, 821), (900, 826), (920, 834), (940, 848), (960, 869), (980, 905), (1000, 970), (1020, 1034),
    (1040, 1068), (1060, 1088), (1080, 1103), (1100, 1115), (1120, 1124), (1140, 1131), (1160, 1137), (1170, 1139))
  draw.catmull(..bot-blue.map(p => P(p.at(0), p.at(1))), stroke: curve-col(bluec))
  draw.catmull(..bot-red.map(p => P(p.at(0), p.at(1))), stroke: curve-col(redc))

  // 轴标题
  T(700, 305, [尾蚴排放量（个/螺/天）], size: 8pt, ang: -90deg)
  T(700, 890, [尾蚴寿命（小时）], size: 8pt, ang: -90deg)
  T(997, 603, [温度], size: 7.5pt)
  T(997, 1186, [温度], size: 7.5pt)
})
