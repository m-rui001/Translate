// ============================================================
// 图 29.4 —— (a) 佩戴头部显示器/跟踪器的人员与天花板悬挂的
//             多臂跟踪装置照片（黑白矢量示意）；
//             (b) 虚拟房间线框透视图：墙面上的方位字母 N / W / F、
//                 浮动平面与折线路径
// 原图：figures/fig_29_4.png（1526×1014 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1526
#let H = 1014
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(14, 26), anchor: "west", text(size: 15pt)[(a)])
  draw.content(P(790, 26), anchor: "west", text(size: 15pt)[(b)])

  // ================= (a) 黑白照片示意 =================
  draw.rect(P(10, 56), P(758, 1010), fill: rgb("#6a6a6a"), stroke: (paint: ink, thickness: 2pt))
  // 天花板网格（左上）
  draw.rect(P(12, 58), P(520, 430), fill: rgb("#9a9a9a"), stroke: none)
  for (k) in range(9) {
    draw.line(P(12, 70 + k * 48), P(520, 20 + k * 52), stroke: (paint: rgb("#666666"), thickness: 1.4pt))
    draw.line(P(30 + k * 62, 58), P(70 + k * 70, 430), stroke: (paint: rgb("#666666"), thickness: 1.4pt))
  }
  // 右侧墙面
  draw.line(P(520, 58), P(756, 420), P(756, 1008), P(520, 1008),
    fill: rgb("#808080"), stroke: none, close: true)
  for (k) in range(7) {
    draw.line(P(540 + k * 34, 130 + k * 40), P(756, 170 + k * 58), stroke: (paint: rgb("#6e6e6e"), thickness: 1pt))
  }
  // 天花板深色开口与斜向百叶
  draw.line(P(470, 58), P(756, 300), P(756, 430), P(540, 330), P(430, 110),
    fill: rgb("#2c2c2c"), stroke: none, close: true)
  for (k) in range(12) {
    let t = k / 11
    draw.line(P(470 + t * 80, 58 + t * 240), P(600 + t * 70, 190 + t * 230),
      stroke: (paint: rgb("#b8b8b8"), thickness: 3.2pt))
  }
  // 悬挂的多臂跟踪装置（中央枢纽 + 四条弯臂 + 竖管）
  draw.circle(P(360, 220), radius: 16 * u, fill: rgb("#cfcfcf"), stroke: rgb("#444444"))
  let arm(pts, w: 11pt) = {
    draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: rgb("#3a3a3a"), thickness: w + 4pt, join: "round"))
    draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: rgb("#c8c8c8"), thickness: w - 3pt, join: "round"))
  }
  arm(((360, 220), (250, 140), (150, 105), (128, 140), (138, 180)))
  arm(((360, 220), (470, 180), (600, 150), (660, 160), (655, 205)))
  arm(((360, 220), (270, 300), (170, 350), (130, 395)))
  arm(((360, 220), (430, 300), (470, 370), (520, 385)))
  // 竖管
  draw.rect(P(548, 200), P(572, 480), fill: rgb("#d0d0d0"), stroke: rgb("#444444"))
  draw.rect(P(530, 470), P(590, 510), radius: 6 * u, fill: rgb("#b8b8b8"), stroke: rgb("#444444"))
  // 中央白牌（小字）
  draw.rect(P(240, 288), P(300, 328), fill: rgb("#e8e8e8"), stroke: rgb("#444444"))
  for (k) in range(3) {
    draw.line(P(246, 298 + k * 8), P(290, 298 + k * 8), stroke: (paint: rgb("#555555"), thickness: 1pt))
  }
  // 左下方设备机柜
  draw.rect(P(108, 590), P(370, 1008), fill: rgb("#d8d8d8"), stroke: rgb("#333333"))
  for (k) in range(12) {
    draw.rect(P(120, 610 + k * 32), P(358, 634 + k * 32), fill: rgb("#ececec"), stroke: (paint: rgb("#555555"), thickness: 0.8pt))
    for (j) in range(6) {
      draw.line(P(132 + j * 36, 616 + k * 32), P(132 + j * 36, 628 + k * 32),
        stroke: (paint: rgb("#666666"), thickness: 1pt))
    }
  }
  draw.rect(P(370, 640), P(400, 1008), fill: rgb("#b8b8b8"), stroke: rgb("#333333"))
  // 人物（戴头显、朝左侧立）
  // 头与脸
  draw.circle(P(408, 588), radius: 46 * u, fill: rgb("#d8d8d8"), stroke: rgb("#333333"))
  draw.line(P(362, 588), P(372, 618), P(390, 632), P(420, 636),
    stroke: (paint: rgb("#333333"), thickness: 2pt))
  // 头戴显示器（白色横盒 + 绑带）
  draw.rect(P(352, 558), P(468, 612), radius: 8 * u, fill: rgb("#f2f2f2"), stroke: (paint: rgb("#222222"), thickness: 2pt))
  draw.rect(P(360, 566), P(404, 604), fill: rgb("#cccccc"), stroke: rgb("#444444"))
  draw.line(P(468, 574), P(498, 580), stroke: (paint: rgb("#222222"), thickness: 5pt))
  // 上衣（浅色）
  draw.line(P(330, 660), P(300, 720), P(292, 850), P(300, 905), P(420, 910), P(520, 890),
    P(548, 800), P(545, 700), P(500, 660), P(440, 640), P(390, 636), P(350, 648),
    fill: rgb("#e4e4e4"), stroke: (paint: rgb("#333333"), thickness: 2pt), close: true)
  // 衣领与背带
  draw.line(P(390, 640), P(400, 740), P(440, 740), P(450, 645), stroke: (paint: rgb("#555555"), thickness: 1.6pt))
  draw.line(P(360, 780), P(540, 760), stroke: (paint: rgb("#777777"), thickness: 1.6pt))
  // 裤子
  draw.line(P(300, 905), P(330, 1008), P(440, 1008), P(455, 920), P(520, 1008), P(560, 1008),
    P(540, 890), fill: rgb("#444444"), stroke: (paint: rgb("#222222"), thickness: 2pt), close: true)
  // 右侧深色窗/板
  draw.line(P(650, 700), P(756, 660), P(756, 800), P(660, 850),
    fill: rgb("#222222"), stroke: none, close: true)

  // ================= (b) 虚拟房间线框透视图 =================
  let lw = (paint: ink, thickness: 2.8pt, join: "round")
  let edge(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: lw)
  let A = (800, 332)
  let B = (1155, 298)
  let C = (1506, 322)
  let D = (1020, 392)
  let E = (880, 752)
  let F = (1052, 1000)
  let G = (1415, 782)
  edge(A, B)
  edge(B, C)
  edge(C, G)
  edge(G, F)
  edge(F, E)
  edge(E, A)
  edge(A, D)
  edge(D, C)
  edge(D, F)

  // 顶面小凸片
  draw.line(P(1022, 330), P(1050, 323), P(1095, 327), P(1090, 338), P(1030, 340),
    fill: ink, stroke: ink, close: true)

  // 左墙浮动平面与字母 W
  draw.line(P(852, 472), P(916, 448), P(916, 616), P(852, 642), fill: none, stroke: lw, close: true)
  draw.content(P(884, 545), anchor: "center", text(size: 36pt)[W])

  // 中央后墙平面与字母 N
  draw.line(P(952, 396), P(1046, 378), P(1046, 556), P(952, 582), fill: none, stroke: lw, close: true)
  draw.content(P(999, 475), anchor: "center", text(size: 38pt)[N])
  // 字母 F（靠下）
  draw.content(P(1024, 672), anchor: "center", text(size: 26pt, rotate(8deg, reflow: true)[F]))

  // 右侧若干平面
  draw.line(P(1240, 406), P(1348, 390), P(1352, 536), P(1240, 560), fill: none, stroke: lw, close: true)
  draw.line(P(1276, 430), P(1322, 422), stroke: lw)
  draw.line(P(1276, 452), P(1322, 444), stroke: lw)
  draw.line(P(1350, 386), P(1436, 370), P(1442, 520), P(1350, 542), fill: none, stroke: lw, close: true)

  // 右侧折线路径（含回折）
  draw.line(
    P(1190, 520), P(1282, 520), P(1282, 478), P(1322, 478), P(1322, 560),
    P(1150, 560), P(1150, 604), P(1300, 604), P(1300, 660), P(1200, 660),
    P(1200, 732), P(1284, 732), P(1284, 756), P(1220, 756),
    stroke: (paint: ink, thickness: 3.2pt, join: "round"),
  )
}, length: 1cm)
