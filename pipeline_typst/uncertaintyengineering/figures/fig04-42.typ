// =====================================================================
// 图 4.42 —— 两个加工轴类零件的灰度照片及传感器层结构局部放大
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-42.png（997×375 px）
// (a) 左侧：带法兰与键槽的空心轴，圆形放大框内为白色传感器叠层示意；
// (b) 右侧：阶梯轴与法兰，两个圆形放大框内分别为层状敏感结构与箭头示意。
// 照片以灰阶渐变矢量近似，保留 (a)/(b) 标注与放大框布局。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 375 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-bg = rgb("#efefef")
#let c-d1 = rgb("#8a8a8a")
#let c-d2 = rgb("#6e6e6e")
#let c-d3 = rgb("#b4b4b4")
#let c-d4 = rgb("#d2d2d2")
#let c-line = rgb("#3a3a3a")

// 圆柱体：左端圆、轴线水平，从 x0 到 x1，中心 y，半径 r
#let cyl(x0, x1, y, r, c: c-d2, edge: c-line) = {
  draw.rect(P(x0, y - r), P(x1, y + r), fill: c, stroke: edge + 1.0pt)
  draw.circle(P(x0, y), radius: r * u, fill: c-d3, stroke: edge + 1.0pt)
  // 渐变高光带
  draw.rect(P(x0, y - r * 0.72), P(x1, y - r * 0.38), fill: rgb(255, 255, 255, 90), stroke: none)
  draw.rect(P(x0, y + r * 0.35), P(x1, y + r * 0.72), fill: rgb(0, 0, 0, 55), stroke: none)
}

// 圆形放大框与白色内嵌图（返回后由调用者补细节）
#let callout(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 1.2pt + c-line)
}

#canvas({
  draw.rect(P(0, 0), P(997, 375), fill: c-bg, stroke: none)

  // ===================== (a) 左侧空心轴 =====================
  // 轴身（中空锥形内孔以深色椭圆表示）
  cyl(35, 300, 185, 62, c: c-d1)
  draw.circle(P(35, 185), radius: 48 * u, fill: c-d2, stroke: 1.0pt + c-line)
  draw.circle(P(35, 185), radius: 34 * u, fill: rgb("#5e5e5e"), stroke: 0.8pt + c-line)
  // 键槽（矩形凹槽）
  draw.rect(P(55, 160), P(150, 208), fill: rgb("#7a7a7a"), stroke: 0.8pt + c-line)
  draw.rect(P(55, 160), P(150, 172), fill: rgb("#9a9a9a"), stroke: none)
  // 法兰与台阶
  cyl(284, 540, 190, 90, c: c-d4)
  draw.rect(P(310, 96), P(330, 286), fill: rgb("#e4e4e4"), stroke: 0.8pt + c-line)
  draw.rect(P(330, 112), P(430, 274), fill: rgb("#c8c8c8"), stroke: 0.8pt + c-line)
  draw.rect(P(430, 100), P(454, 276), fill: rgb("#e0e0e0"), stroke: 0.8pt + c-line)
  draw.rect(P(454, 84), P(528, 290), fill: rgb("#b8b8b8"), stroke: 0.8pt + c-line)
  // 小圆（表面点）
  draw.circle(P(205, 80), radius: 22 * u, fill: white, stroke: 1.0pt + c-line)
  draw.circle(P(205, 80), radius: 22 * u, fill: none, stroke: 1.6pt + rgb("#555555"))
  draw.line(P(220, 92), P(300, 150), stroke: 1.0pt + c-line)
  draw.line(P(220, 70), P(330, 130), stroke: 1.0pt + c-line)
  // 大放大框：层状传感器叠层
  callout(358, 200, 80)
  draw.rect(P(350, 148), P(380, 260), fill: rgb("#f4f4f4"), stroke: 0.9pt + c-line)
  draw.rect(P(356, 162), P(374, 198), fill: rgb("#e8e8e8"), stroke: 0.7pt + c-line)
  draw.rect(P(356, 208), P(374, 250), fill: rgb("#dcdcdc"), stroke: 0.7pt + c-line)
  draw.line(P(300, 178), P(350, 178), stroke: 0.8pt + rgb("#555555"))
  draw.line(P(300, 225), P(350, 225), stroke: 0.8pt + rgb("#555555"))
  // 小标志
  draw.line(P(548, 250), P(560, 250), P(560, 278), P(548, 278), close: true, stroke: 0.8pt + rgb("#888888"))
  draw.content(P(278, 340), text(size: 13pt)[(a)], anchor: "center")

  // ===================== (b) 右侧阶梯轴 =====================
  draw.rect(P(560, 0), P(997, 375), fill: rgb("#e6e6e6"), stroke: none)
  cyl(600, 790, 178, 62, c: c-d1)
  cyl(790, 850, 178, 66, c: c-d3)
  draw.rect(P(850, 70), P(965, 288), fill: rgb("#969696"), stroke: 1.0pt + c-line)
  draw.rect(P(850, 90), P(868, 282), fill: rgb("#b8b8b8"), stroke: 0.8pt + c-line)
  draw.rect(P(900, 62), P(940, 290), fill: rgb("#808080"), stroke: 0.8pt + c-line)
  draw.rect(P(945, 100), P(975, 292), fill: rgb("#a8a8a8"), stroke: 0.8pt + c-line)
  // 深色细线（原图上的手绘感导线）
  draw.line(..((708, 45), (700, 90), (706, 150), (712, 220), (708, 280)).map(p => P(p.at(0), p.at(1))), stroke: 2.4pt + rgb("#2e2e2e"))
  draw.line(..((660, 110), (720, 190), (780, 160)).map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-line)
  // 小圆
  draw.circle(P(620, 82), radius: 22 * u, fill: white, stroke: 1.0pt + c-line)
  draw.circle(P(745, 86), radius: 22 * u, fill: white, stroke: 1.0pt + c-line)
  draw.line(P(636, 90), P(720, 230), stroke: 1.0pt + c-line)
  draw.line(P(758, 100), P(760, 160), stroke: 1.0pt + c-line)
  draw.line(P(628, 66), P(820, 150), stroke: 1.0pt + c-line)
  // 大放大框（下）：层状条纹结构
  callout(782, 230, 78)
  draw.rect(P(756, 180), P(790, 284), fill: rgb("#f4f4f4"), stroke: 0.9pt + c-line)
  for k in range(7) {
    draw.line(P(756, 188 + k * 13), P(790, 188 + k * 13), stroke: 0.9pt + rgb("#555555"))
  }
  draw.line(P(790, 200), P(824, 220), stroke: 1.0pt + c-line)
  // 放大框（右）：带箭头/曲线示意
  callout(925, 170, 48)
  draw.rect(P(902, 118), P(950, 178), fill: white, stroke: 0.9pt + c-line)
  draw.line(..((906, 124), (918, 140), (908, 160), (922, 170)).map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + c-line)
  draw.line(..((940, 130), (928, 146), (946, 158), (932, 172)).map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + rgb("#666666"))
  // 底部圆环背景
  draw.circle(P(782, 330), radius: 60 * u, fill: rgb("#d0d0d0"), stroke: 1.0pt + c-line)
  draw.content(P(800, 340), text(size: 13pt)[(b)], anchor: "center")
  draw.circle(P(974, 280), radius: 9 * u, fill: white, stroke: 0.8pt + rgb("#777777"))
})
