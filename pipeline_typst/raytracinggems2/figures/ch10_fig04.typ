// ============================================================
// 图 10-3：光线锥在介质界面的折射/全内反射与光线微分示意
// 上方大图：较密介质(蓝)到较疏介质，灰/黑光线锥中的中心光线折射为
// 红色箭头，四条内光线全反射形成黄色部分，其余折射为红色体积。
// 中部为斜体图注；下方两幅小图解释未知折射方向与微分锥。
// 坐标沿用原图 849×1046 像素。
// ============================================================
#set page(width: 849pt, height: 1046pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(140, 200, 235)
#let red = rgb(225, 90, 90)
#let yellow = rgb(250, 245, 190)
#let green = rgb(170, 205, 60)
#let darkgreen = rgb(110, 160, 20)

// 箭头线
#let ray(a, b, col, th: 1pt, mark: "stealth") = draw.line(a, b, stroke: th + col, mark: (end: mark, scale: 0.55, fill: col))

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 1046), fill: white, stroke: none)

  // ================= 上方大图 =================
  // 蓝介质区域（y=240..400）
  draw.rect(P(138, 240), P(712, 398), fill: blue, stroke: none)
  draw.line(P(138, 240), P(712, 240), stroke: 2pt + rgb(20, 40, 60))
  // 红色折射体积（从 (340,240) 发散到右下）
  draw.line(..(P(340, 240), P(426, 398), P(712, 350), P(712, 305), P(380, 240)), close: true, fill: red, stroke: none)
  // 红色内部射线
  for i in range(5) {
    let t = i / 4
    let ex = 430 + t * 270
    let ey = 398 - t * 92
    draw.line(P(340, 240), P(ex, ey), stroke: 1pt + rgb(180, 40, 40))
  }
  // 红色主折射光线（箭头）
  ray(P(340, 240), P(660, 356), rgb(190, 30, 30), th: 1.6pt)
  // 黄色全反射体积
  draw.line(..(P(374, 240), P(542, 78), P(600, 78), P(600, 50), P(395, 240)), close: true, fill: yellow, stroke: none)
  // 黄色内部射线
  for i in range(4) {
    let t = i / 3
    draw.line(P(358 + t * 20, 240), P(532 + t * 62, 78), stroke: 0.8pt + rgb(180, 165, 70))
  }
  ray(P(374, 240), P(588, 74), rgb(190, 175, 60), th: 1.4pt)
  // 绿色法线
  ray(P(350, 240), P(350, 32), darkgreen, th: 1.6pt)
  // 灰色入射光线锥
  draw.line(..(P(262, 80), P(340, 240), P(356, 240), P(282, 80)), close: true, fill: rgb(225, 225, 225), stroke: none)
  for i in range(5) {
    let t = i / 4
    draw.line(P(262 + t * 20, 80), P(340 + t * 16, 240), stroke: 0.8pt + rgb(100, 100, 100))
  }
  ray(P(274, 92), P(348, 240), rgb(40, 40, 40), th: 1.4pt)
  // 图下深绿粗线
  draw.line(P(14, 420), P(836, 420), stroke: 4pt + rgb(0, 71, 49))

  // ================= 图注 =================
  draw.content(P(18, 444), anchor: "north-west",
    text(size: 16.5pt, style: "italic")[
      #text(weight: "bold")[图 10-3。] A ray cone (in gray) is transported via a surface interface from a thicker medium to a thinner one. The central ray of the ray cone is refracted into the red arrow. Note, however, that if the ray cone is seen as a set of internal rays, four of these will be totally internally reflected, which forms the yellow part. The rest are refracted into the red volume.
    ])

  // ================= 下方左图 =================
  // 蓝介质
  draw.rect(P(142, 808), P(432, 962), fill: blue, stroke: none)
  draw.line(P(142, 808), P(432, 808), stroke: 1.5pt + rgb(20, 40, 60))
  // 灰色入射锥
  draw.line(..(P(88, 702), P(246, 808), P(255, 808), P(108, 702)), close: true, fill: rgb(225, 225, 225), stroke: none)
  ray(P(88, 702), P(250, 808), rgb(40, 40, 40), th: 1.4pt)
  // 灰色辅助线与标记
  draw.line(P(72, 716), P(180, 760), stroke: 1.2pt + rgb(150, 150, 150))
  draw.line(P(76, 690), P(84, 700), stroke: 1.2pt + rgb(150, 150, 150))
  draw.line(P(100, 706), P(112, 696), stroke: 1.2pt + rgb(150, 150, 150))
  draw.content(P(70, 680), anchor: "center", text(size: 13pt, style: "italic")[$O$])
  draw.content(P(98, 678), anchor: "center", text(size: 13pt, style: "italic")[$w$])
  draw.content(P(138, 736), anchor: "center", text(size: 13pt, style: "italic")[$α$])
  draw.content(P(198, 772), anchor: "center", text(size: 13pt, style: "italic")[$d$])
  // 绿色法线锥
  draw.line(..(P(250, 808), P(246, 694), P(262, 694), P(270, 808)), close: true, fill: rgb(225, 235, 170), stroke: none)
  ray(P(260, 808), P(254, 688), darkgreen, th: 1.6pt)
  draw.content(P(264, 686), anchor: "center", text(size: 13pt, weight: "bold")[n])
  draw.content(P(252, 746), anchor: "center", text(size: 13pt, style: "italic")[$β$])
  // 虚线圆弧与问号
  draw.bezier(P(168, 816), P(300, 816), P(172, 842), P(292, 842), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
  draw.content(P(262, 862), anchor: "center", text(size: 34pt, weight: "bold")[?])

  // ================= 下方右图 =================
  draw.rect(P(500, 808), P(788, 962), fill: blue, stroke: none)
  draw.line(P(500, 808), P(788, 808), stroke: 1.5pt + rgb(20, 40, 60))
  // 入射灰锥
  draw.line(..(P(435, 704), P(612, 808), P(620, 808), P(455, 704)), close: true, fill: rgb(225, 225, 225), stroke: none)
  ray(P(435, 704), P(615, 808), rgb(40, 40, 40), th: 1.4pt)
  // 三个绿色法线锥
  for k in range(3) {
    let bx = 574 + k * 44
    draw.line(..(P(bx - 8, 808), P(bx - 10, 704), P(bx + 12, 692), P(bx + 14, 808)), close: true, fill: rgb(225, 235, 170), stroke: none)
    ray(P(bx + 2, 808), P(bx, 690), darkgreen, th: 1.5pt)
  }
  // 红色折射体积 + 内部射线
  draw.line(..(P(612, 808), P(696, 962), P(788, 900), P(700, 808)), close: true, fill: red, stroke: none)
  for i in range(3) {
    let t = i / 2
    draw.line(P(616 + t * 6, 808), P(700 + t * 70, 962), stroke: 1pt + rgb(180, 40, 40))
  }
  ray(P(615, 808), P(760, 930), rgb(190, 30, 30), th: 1.5pt)
  // 虚线圆弧
  draw.bezier(P(540, 816), P(660, 816), P(544, 842), P(656, 842), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
  // 竖直虚线
  draw.line(P(610, 692), P(610, 808), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
  draw.line(P(682, 692), P(682, 808), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))

  draw.line(P(14, 1018), P(836, 1018), stroke: 4pt + rgb(0, 71, 49))
})
