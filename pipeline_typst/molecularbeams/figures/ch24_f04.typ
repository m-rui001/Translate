// 图 24.4：三幅三维 CAD 结构示意（(a) 爆炸分解图，(b) 开槽转子/圆盘组件，(c) 双线圈电机/执行器）
// 原图 1460×442 px；以等轴测多边形和椭圆重绘灰色金属件，无文字标注（仅 (a)(b)(c)）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1460
#let H = 442
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let c1 = rgb("#d2d4da")   // 亮面
#let c2 = rgb("#aeb1bd")   // 中面
#let c3 = rgb("#8d909e")   // 暗面
#let c4 = rgb("#6d7082")   // 深面
#let dark = rgb("#3c3f52")
#let copper = rgb("#7a3a32")

// 画一个等轴测长方体：(x,y) 为前面左上角，w,h 为前面宽高，d 为进深（向右上）
#let box3(x, y, w, h, dx, dy, front: c1, top: c2, side: c3) = {
  // 前面
  draw.line(P(x, y), P(x + w, y), P(x + w, y + h), P(x, y + h), close: true, fill: front, stroke: c3 + 0.6pt)
  // 顶面
  draw.line(P(x, y), P(x + w, y), P(x + w + dx, y - dy), P(x + dx, y - dy), close: true, fill: top, stroke: c3 + 0.6pt)
  // 右侧面
  draw.line(P(x + w, y), P(x + w + dx, y - dy), P(x + w + dx, y + h - dy), P(x + w, y + h), close: true, fill: side, stroke: c3 + 0.6pt)
}

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 爆炸分解图 ============
  // 左侧大板（带 4 个沉头孔）
  box3(20, 206, 26, 170, 34, 22, front: c1, top: c2, side: c3)
  draw.line(P(56, 232), P(100, 208), P(100, 378), P(56, 404), close: true, fill: c1, stroke: c3 + 0.6pt)
  for (hx, hy) in ((38, 238), (82, 218), (38, 350), (82, 330)) {
    draw.circle(P(hx, hy), radius: 15 * u, fill: rgb("#eef0f2"), stroke: c2 + 1pt)
    draw.circle(P(hx + 2, hy + 2), radius: 9 * u, fill: c2, stroke: none)
  }
  // 中部黑色块（磁体/垫块）
  box3(142, 218, 110, 46, 48, 28, front: rgb("#5a5d6e"), top: rgb("#74778a"), side: rgb("#43465a"))
  // 蓝紫色斜板
  draw.line(P(116, 292), P(226, 288), P(292, 250), P(182, 254), close: true, fill: rgb("#c6cce8"), stroke: c3 + 0.8pt)
  draw.line(P(116, 292), P(226, 288), P(226, 302), P(116, 306), close: true, fill: rgb("#a8b0d4"), stroke: c3 + 0.8pt)
  draw.line(P(226, 288), P(292, 250), P(292, 264), P(226, 302), close: true, fill: c3, stroke: c3 + 0.6pt)
  // 下方阶梯板
  box3(116, 330, 140, 26, 42, 24)
  box3(160, 360, 96, 22, 40, 22)
  // 上部阶梯块
  box3(136, 118, 120, 56, 46, 28)
  box3(206, 62, 82, 56, 40, 24)
  // 顶部小方块上的圆孔
  for (hx, hy) in ((232, 80), (260, 72), (232, 100)) {
    draw.circle(P(hx, hy), radius: 6 * u, fill: rgb("#b0b3bf"), stroke: c3 + 0.8pt)
  }
  // 右侧竖板
  box3(344, 164, 32, 160, 38, 24)
  draw.line(P(380, 190), P(416, 166), P(416, 326), P(380, 350), close: true, fill: c2, stroke: c3 + 0.6pt)
  for (hx, hy) in ((392, 208), (392, 262), (392, 316)) {
    draw.circle(P(hx, hy), radius: 7 * u, fill: c1, stroke: c3 + 0.8pt)
  }
  // 中间圆柱（沿 x 方向的轴）
  ell(P(298, 248), 26 * u, 26 * u, fill: c2, stroke: c3 + 0.8pt)
  draw.line(P(298, 222), P(330, 214), stroke: 52pt + c3)
  ell(P(330, 240), 18 * u, 26 * u, fill: c4, stroke: c3 + 0.8pt)
  draw.line(P(314, 232), P(360, 222), stroke: 22pt + rgb("#b8bcc8"))
  draw.content(P(4, 30), text(size: 15pt, weight: "bold")[(a)])

  // ============ (b) 开槽转子/圆盘组件 ============
  let bx = 800
  let by = 240
  // 中央深色圆盘（带径向开槽）
  draw.circle(P(bx, by), radius: 112 * u, fill: c4, stroke: dark + 1pt)
  draw.circle(P(bx + 14, by - 6), radius: 86 * u, fill: rgb("#9a9c8c"), stroke: dark + 1pt)
  // 径向槽线
  for k in range(0, 48) {
    let a = k / 48 * 2 * calc.pi
    draw.line(P(bx + 14 + 14 * calc.cos(a), by - 6 + 14 * calc.sin(a)),
              P(bx + 14 + 84 * calc.cos(a), by - 6 + 84 * calc.sin(a)), stroke: 0.6pt + rgb("#4a4c42"))
  }
  // 中央小圆
  draw.circle(P(bx + 14, by - 6), radius: 16 * u, fill: rgb("#4a4c42"), stroke: none)
  // 左侧大圆盘
  ell(P(646, 248), 86 * u, 108 * u, fill: rgb("#6c6f80"), stroke: dark + 1pt)
  ell(P(632, 252), 50 * u, 64 * u, fill: rgb("#7b7e90"), stroke: dark + 0.8pt)
  // 右侧大圆盘
  ell(P(972, 200), 74 * u, 94 * u, fill: rgb("#6c6f80"), stroke: dark + 1pt)
  // 上下弧形磁轭
  draw.line(P(736, 74), P(832, 46), P(948, 72), P(964, 110), P(920, 130), P(846, 108), P(756, 128), P(720, 102), close: true, fill: rgb("#6c6f80"), stroke: dark + 1pt)
  draw.line(P(760, 380), P(850, 398), P(940, 372), P(980, 340), P(950, 314), P(864, 344), P(772, 332), P(730, 352), close: true, fill: rgb("#6c6f80"), stroke: dark + 1pt)
  // 左侧小圆突出
  draw.circle(P(656, 250), radius: 26 * u, fill: rgb("#7b7e90"), stroke: dark + 0.8pt)
  draw.content(P(540, 30), text(size: 15pt, weight: "bold")[(b)])

  // ============ (c) 双线圈执行器 ============
  // 底座
  draw.line(P(1020, 346), P(1270, 326), P(1388, 362), P(1388, 410), P(1130, 428), P(1020, 392), close: true, fill: c2, stroke: c3 + 1pt)
  draw.line(P(1020, 346), P(1020, 392), P(1130, 428), P(1130, 380), close: true, fill: c3, stroke: c3 + 0.8pt)
  draw.line(P(1130, 428), P(1388, 410), P(1388, 362), P(1130, 380), close: true, fill: c1, stroke: c3 + 0.8pt)
  // 两个竖直圆环（线圈）
  for (cx, yy, sc) in ((1106, 186, 1.0), (1298, 192, 1.0)) {
    // 外环
    ell(P(cx, yy), 96 * u, 122 * u, fill: c1, stroke: c3 + 1pt)
    ell(P(cx + 16, yy - 4), 66 * u, 90 * u, fill: white, stroke: c3 + 1pt)
    // 铜线绕组（深红棕色环带）
    ell(P(cx + 4, yy + 2), 86 * u, 110 * u, stroke: 12pt + copper, fill: none)
    ell(P(cx + 10, yy - 2), 72 * u, 96 * u, stroke: 9pt + copper, fill: none)
    // 中心孔阴影
    ell(P(cx + 18, yy - 4), 58 * u, 80 * u, stroke: c2 + 6pt, fill: none)
  }
  // 线圈之间的黑色支撑板
  draw.line(P(1198, 220), P(1220, 216), P(1222, 360), P(1200, 364), close: true, fill: dark, stroke: none)
  // 顶部/底部连接块
  draw.line(P(1120, 318), P(1260, 306), P(1300, 320), P(1160, 334), close: true, fill: c3, stroke: c3 + 0.8pt)
  draw.line(P(1300, 352), P(1390, 340), P(1414, 356), P(1388, 372), close: true, fill: c2, stroke: c3 + 0.8pt)
  draw.content(P(980, 30), text(size: 15pt, weight: "bold")[(c)])
})
