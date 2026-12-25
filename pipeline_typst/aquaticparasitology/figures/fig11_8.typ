// 图 11.8 过度捕捞前后寄生虫平均卵大小与每窝卵数的关系
// 左（a）：寄生虫（单殖吸虫）成体及两条卵串示意——蓝色卵串较短（Pre-overexploitation，
//   宿主密度高），红色卵串较长（Post-overexploitation，宿主密度低）；每条卵串由约 10 / 25 个卵节组成。
// 右（b）：平均卵大小（Average egg size）随每窝卵数（No. eggs / clutch）增加而下降的曲线；
//   蓝线（高宿主密度）起点更靠左、下降较缓；红线（低宿主密度）起点靠右、下降更陡后趋平。
// 曲线由原图逐点量取（x,y 像素坐标），轴位置与文字按原图还原。
#set page(width: 12.5cm, height: 7.33cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 733
#let u = 12.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, weight: "bold", anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, weight: weight, fill: black, rotate(ang, reflow: true, body)), anchor: anchor,
)

// 配色
#let gray = rgb(209, 210, 212)
#let cyan = rgb(192, 227, 233)
#let redc = rgb(225, 105, 104)
#let bluec = rgb(67, 102, 142)
#let dark = rgb(24, 22, 24)

#context canvas({
  draw.rect((0pt, 0pt), (12.5cm, -7.33cm), fill: white, stroke: none)

  // ================= 面板 a =================
  T(14, 24, [a], size: 10pt)

  // 卵串胶囊：中心 (cx, cy)、半宽 rx、半高 ry、分节数 n、填充色
  let capsule(cx, cy, rx, ry, n, fill) = {
    // 底色椭圆
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: none)
    // 横向分节线（按椭圆轮廓收窄）
    for i in range(1, n) {
      let yy = cy - ry + i * (2 * ry / n)
      let t = (yy - cy) / ry
      let hw = calc.sqrt(calc.max(0, 1 - t * t)) * rx
      if hw > 2 {
        draw.line(P(cx - hw + 2, yy), P(cx + hw - 2, yy), stroke: (paint: dark, thickness: 0.75pt))
      }
    }
    // 外轮廓
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), stroke: (paint: dark, thickness: 1pt))
  }

  // 寄生虫虫体轮廓（以左图虫体中心 x=120 为基准；右图整体平移 dx=288）
  let body_pts = ((120, 13), (140, 14), (160, 18), (175, 28), (185, 42), (191, 60), (194, 82),
    (195, 105), (193, 126), (188, 142), (180, 153), (168, 158), (162, 164), (168, 170), (173, 178),
    (171, 187), (162, 193), (151, 196), (158, 201), (170, 212), (177, 227), (177, 245), (172, 262),
    (161, 273), (146, 279), (120, 281), (94, 279), (79, 273), (68, 262), (63, 245), (63, 227),
    (70, 212), (82, 201), (89, 196), (78, 193), (69, 187), (67, 178), (72, 170), (78, 164),
    (72, 158), (60, 153), (52, 142), (47, 126), (45, 105), (46, 82), (49, 60), (55, 42),
    (65, 28), (80, 18), (100, 14))
  let worm(dx) = {
    // 虫体（灰色，黑粗边）
    draw.catmull(..body_pts.map(p => P(p.at(0) + dx, p.at(1))), close: true, fill: gray,
      stroke: (paint: dark, thickness: 1.4pt))
    // 顶部左右锚钩（三叉小钩）
    let hook(hx, dir) = {
      draw.line(P(hx, 34 + 0), P(hx + dir * 12, 39), stroke: (paint: dark, thickness: 0.9pt))
      for (dy, len) in ((0, 14), (7, 12), (14, 12)) {
        draw.line(P(hx + dir * 12, 39), P(hx + dir * (12 + len), 30 + dy - 2), stroke: (paint: dark, thickness: 0.9pt))
      }
    }
    hook(70 + dx, -1)
    hook(170 + dx, 1)
  }

  // --- 左：Pre-overexploitation（蓝色卵串，每条 10 节） ---
  capsule(86, 342, 22, 70, 10, cyan)
  capsule(154, 338, 22, 74, 10, cyan)
  worm(0)
  // --- 右：Post-overexploitation（红色卵串，每条 25 节） ---
  capsule(382, 379, 15, 108, 25, redc)
  capsule(434, 379, 15, 108, 25, redc)
  worm(288)

  // 图例（左下）
  draw.rect(P(8, 522), P(50, 564), fill: bluec, stroke: none)
  T(75, 539, [过度开发前], size: 10.5pt, weight: "regular", anchor: "west")
  T(75, 591, [（宿主密度高）], size: 10.5pt, weight: "regular", anchor: "west")
  draw.rect(P(8, 641), P(50, 683), fill: redc, stroke: none)
  T(75, 658, [过度开发后], size: 10.5pt, weight: "regular", anchor: "west")
  T(75, 710, [（宿主密度低）], size: 10.5pt, weight: "regular", anchor: "west")

  // ================= 面板 b =================
  T(552, 24, [b], size: 10pt)
  let ax = (paint: dark, thickness: 1.6pt)
  draw.line(P(592, 75), P(592, 673), stroke: ax)
  draw.line(P(592, 673), P(1246, 673), stroke: ax)

  // 曲线（原图采样点）
  let blue-curve = ((644, 122), (655, 155), (660, 170), (675, 212), (690, 247), (705, 279), (720, 303),
    (750, 339), (780, 362), (810, 378), (840, 392), (870, 402), (900, 411), (930, 418), (960, 425),
    (990, 432), (1020, 437), (1050, 442), (1078, 448))
  let red-curve = ((778, 231), (790, 270), (810, 327), (840, 393), (870, 434), (900, 461), (930, 481),
    (960, 496), (990, 508), (1020, 517), (1050, 525), (1080, 532), (1110, 539), (1140, 545),
    (1170, 550), (1200, 554), (1213, 557))
  draw.catmull(..blue-curve.map(p => P(p.at(0), p.at(1))), stroke: (paint: bluec, thickness: 2pt))
  draw.catmull(..red-curve.map(p => P(p.at(0), p.at(1))), stroke: (paint: redc, thickness: 2pt))

  // 轴标题
  T(556, 344, [平均卵大小], size: 9.5pt, ang: -90deg)
  T(900, 712, [每窝卵数], size: 8.5pt)
})
