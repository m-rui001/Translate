// =====================================================================
// 图 9.15 -- 持续复制与复制体(Processive Replication: The Replisome)
// 原图:figures/fig_9.15.jpeg(897×710)
// 复制叉处聚合酶、解旋酶、引发酶等组成复制体;
// 滞后链模板 loops 回去,使两条链可同时合成。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 897
#let H = 710
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let bluec = rgb("#2a55d8")
#let orc = rgb("#d8a020")
#let greenc = rgb("#10a030")
#let mag = rgb("#a01090")
#let bpurp = rgb("#5a3a90")
#let brown = rgb("#8a4a20")
#let yel = rgb("#f0e040")

// 平滑曲线轨迹助手
#let curve(pts, col: black, w: 3pt) = {
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)),
      stroke: (paint: col, thickness: w, cap: "round", join: "round"))
  }
}

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部标题与复制体括注
  draw.content(P(448, 30), text(size: 25.11pt, weight: "bold")[连续性复制])
  draw.content(P(430, 92), text(size: 18.56pt, weight: "bold")[the #emph[复制体]])
  // 花括号形括注
  curve(((210, 120), (250, 140), (300, 145), (385, 150), (445, 165), (470, 130), (500, 165), (580, 152), (620, 145), (660, 140), (700, 120)), col: black, w: 3pt)

  // --- DNA 链与复制叉 ---
  // 上链:左侧水平 -> 向右下方弯 -> 右侧水平
  curve(((55, 212), (300, 212), (390, 214), (430, 220), (480, 240), (520, 260), (545, 262), (700, 262), (760, 262)), col: black, w: 3pt)
  // 下链:左侧水平(从叉口向左) -> 弯曲 -> 向右
  curve(((545, 290), (500, 290), (460, 300), (420, 320), (350, 340), (160, 345), (90, 420), (90, 520), (140, 590), (240, 630), (330, 635), (385, 610), (410, 540), (420, 450), (430, 380)), col: black, w: 3pt)
  // 右侧水平上链与下链(双链)
  draw.line(P(545, 258), P(845, 258), stroke: (paint: black, thickness: 2.5pt))
  draw.line(P(545, 288), P(845, 288), stroke: (paint: black, thickness: 2.5pt))

  // 领头链(紫色,沿上链内侧)
  draw.line(P(55, 228), P(430, 230), stroke: (paint: rgb("#b090e0"), thickness: 3pt))
  // 滞后链(紫色,从叉口向下至右下 5' 端)
  curve(((430, 380), (480, 410), (540, 445), (620, 505), (700, 575), (765, 645)), col: rgb("#b090e0"), w: 3pt)
  // 右侧黑色斜线(5' 模板末端)
  curve(((430, 380), (460, 450), (520, 520), (580, 585), (640, 645), (700, 690)), col: black, w: 2.5pt)

  // 端点标注 3' / 5'
  draw.content(P(35, 198), text(size: 13.1pt, weight: "bold")[3'])
  draw.content(P(785, 650), text(size: 13.1pt, weight: "bold")[5'])
  draw.circle(P(680, 640), radius: 2.5pt, fill: black, stroke: none)
  draw.circle(P(690, 650), radius: 2.5pt, fill: black, stroke: none)
  draw.circle(P(700, 660), radius: 2.5pt, fill: black, stroke: none)
  draw.circle(P(710, 672), radius: 2.5pt, fill: black, stroke: none)

  // --- 复制体蛋白组件 ---
  // 两个蓝色球(DNA 聚合酶 III)
  draw.circle(P(410, 212), radius: 34pt, fill: bluec, stroke: none)
  draw.circle(P(395, 325), radius: 30pt, fill: bluec, stroke: none)
  // 橙色矩形夹(滑动钳)
  draw.rect(P(360, 240), (92 * U, -48 * U), fill: orc, stroke: none)
  // 绿色三角形(解旋酶,朝右)
  draw.line(P(470, 245), P(510, 262), stroke: (paint: greenc, thickness: 2pt))
  draw.line(P(510, 262), P(470, 280), stroke: (paint: greenc, thickness: 2pt))
  draw.line(P(470, 245), P(470, 280), stroke: (paint: greenc, thickness: 2pt))
  // 黄色夹钳(引物酶?带缺口形状)
  draw.rect(P(270, 258), (82 * U, -30 * U), fill: yel, stroke: none)
  draw.line(P(350, 245), P(368, 258), stroke: (paint: yel, thickness: 5pt))
  draw.line(P(350, 272), P(368, 258), stroke: (paint: yel, thickness: 5pt))

  // 四个洋红色蛋白块(旋转)
  let mrect(cx, cy, w, h, ang) = {
    draw.rect(P(cx - w / 2, cy - h / 2), (w * U, -h * U), radius: 3pt, fill: mag, stroke: none)
  }
  mrect(172, 330, 34, 88, 0deg)
  mrect(228, 232, 28, 66, 0deg)
  mrect(338, 200, 24, 86, 0deg)
  mrect(320, 316, 22, 46, 0deg)

  // 棕色小三角
  draw.line(P(315, 365), P(345, 352), stroke: (paint: brown, thickness: 2pt))
  draw.line(P(345, 352), P(350, 390), stroke: (paint: brown, thickness: 2pt))
  draw.line(P(350, 390), P(315, 365), stroke: (paint: brown, thickness: 2pt))

  // 方向箭头与文字
  draw.line(P(545, 296), P(810, 296), stroke: (paint: black, thickness: 5pt),
    mark: (end: "stealth", scale: 0.9))
  draw.content(P(570, 345), anchor: "west", text(size: 18.56pt, weight: "bold")[方向])
  draw.content(P(570, 390), anchor: "west", text(size: 18.56pt, weight: "bold")[解旋])

  // 滞后链标注
  draw.content(P(160, 520), anchor: "west", text(size: 17.47pt, weight: "bold")[后随])
  draw.content(P(160, 565), anchor: "west", text(size: 17.47pt, weight: "bold")[链])
})
