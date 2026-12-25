// 图 10.4 共振腔恢复线测量电路：比较器、电感、频压转换、求和放大、表头与报警
#set page(width: 14cm, height: 9.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 665
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gray = luma(140)

// 接地符号
#let gnd(x, y) = {
  draw.line(P(x - 12, y), P(x + 12, y), stroke: 1.2pt + ink)
  draw.line(P(x - 8, y + 6), P(x + 8, y + 6), stroke: 1.2pt + ink)
  draw.line(P(x - 4, y + 12), P(x + 4, y + 12), stroke: 1.2pt + ink)
}
// 竖直锯齿电阻（上 x,y1 到下 x,y2）
#let resv(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y1 + 14), stroke: 1.2pt + ink)
  let n = 7
  let pts = ()
  for k in range(n + 1) {
    let yy = y1 + 14 + (y2 - y1 - 28) * k / n
    pts.push(P(x + (if calc.rem(k, 2) == 0 { -9 } else { 9 }), yy))
  }
  draw.line(..pts, stroke: 1.2pt + ink)
  draw.line(P(x, y2 - 14), P(x, y2), stroke: 1.2pt + ink)
}
// 水平锯齿电阻（左 x1 到右 x2）
#let resh(y, x1, x2) = {
  draw.line(P(x1, y), P(x1 + 14, y), stroke: 1.2pt + ink)
  let n = 7
  let pts = ()
  for k in range(n + 1) {
    let xx = x1 + 14 + (x2 - x1 - 28) * k / n
    pts.push(P(xx, y + (if calc.rem(k, 2) == 0 { -9 } else { 9 })))
  }
  draw.line(..pts, stroke: 1.2pt + ink)
  draw.line(P(x2 - 14, y), P(x2, y), stroke: 1.2pt + ink)
}
// 向右三角形（放大器/比较器）
#let tri(x, yc, hh, ww) = draw.line(..(P(x, yc - hh), P(x, yc + hh), P(x + ww, yc)), close: true, stroke: 1.6pt + ink)
// 圆形端子
#let dot(x, y) = draw.circle(P(x, y), radius: 4 * u, fill: white, stroke: 1.2pt + ink)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 顶部：恢复线与共振腔 =====
  draw.content(P(150, 14), anchor: "center", text(size: 10.5pt)[至恢复线])
  // 腔体外框（灰色厚壁），内部空腔
  draw.rect(P(78, 68), P(288, 240), fill: luma(200), stroke: 1.4pt + ink)
  draw.rect(P(112, 88), P(252, 212), fill: white, stroke: 1.4pt + ink)
  // 左右侧斜线阴影壁（示意腔壁）
  draw.rect(P(90, 96), P(108, 204), fill: luma(225), stroke: 0.9pt + ink)
  draw.rect(P(256, 96), P(274, 204), fill: luma(225), stroke: 0.9pt + ink)
  // 顶部短颈
  draw.rect(P(166, 55), P(202, 68), fill: luma(215), stroke: 1.2pt + ink)
  // 波浪线（上下腔壁内侧）
  let wav = ()
  for k in range(20) {
    let xx = 112 + k * 7
    wav.push(P(xx, 90 + (if calc.rem(k, 2) == 0 { 0 } else { 6 })))
  }
  draw.line(..wav, stroke: 1pt + ink)
  draw.content(P(300, 72), anchor: "west", text(size: 10.5pt)[谐振])
  draw.content(P(300, 98), anchor: "west", text(size: 10.5pt)[腔体])
  // 腔底电阻 R_T
  resh(252, 128, 228)
  draw.content(P(178, 278), anchor: "center", text(size: 10.5pt)[$R_T$])
  draw.line(P(128, 252), P(108, 252), stroke: 1.2pt + ink)
  draw.line(P(108, 252), P(108, 288), stroke: 1.2pt + ink)
  gnd(108, 290)
  draw.line(P(228, 252), P(242, 252), stroke: 1.2pt + ink)
  draw.line(P(242, 252), P(242, 288), stroke: 1.2pt + ink)
  // ===== 左比较器 =====
  tri(45, 385, 55, 230)
  draw.content(P(48, 370), anchor: "east", text(size: 11pt)[−])
  draw.content(P(48, 445), anchor: "east", text(size: 11pt)[+])
  draw.content(P(150, 468), anchor: "center", text(size: 10.5pt)[比较器])
  // 反相输入由腔左壁引出
  draw.line(P(78, 150), P(18, 150), stroke: 1.2pt + ink)
  draw.line(P(18, 150), P(18, 365), stroke: 1.2pt + ink)
  draw.line(P(18, 365), P(45, 365), stroke: 1.2pt + ink)
  // 同相输入接地
  draw.line(P(45, 445), P(15, 445), stroke: 1.2pt + ink)
  draw.line(P(15, 445), P(15, 480), stroke: 1.2pt + ink)
  gnd(15, 482)
  // 输出 → 电感 L → 节点
  draw.line(P(275, 385), P(295, 385), stroke: 1.2pt + ink)
  // 4 个线圈环
  for k in range(4) {
    let cx = 303 + k * 18
    let e = ()
    for j in range(21) {
      let a = j * 18deg
      e.push(P(cx + 9 * calc.cos(a), 385 + 13 * calc.sin(a)))
    }
    draw.line(..e, stroke: 1.2pt + ink)
  }
  draw.content(P(328, 422), anchor: "center", text(size: 10.5pt, style: "italic")[L])
  draw.line(P(375, 385), P(385, 385), stroke: 1.2pt + ink)
  // 腔右壁 → 节点（带跨线跳跃）
  draw.line(P(288, 150), P(330, 150), stroke: 1.2pt + ink)
  draw.line(P(330, 150), P(330, 291), stroke: 1.2pt + ink)
  // 跨线弧：跳过水平线 y=310
  let jump = ()
  for k in range(21) {
    let a = 180deg + k * 9deg
    jump.push(P(330 + 12 * calc.cos(a), 310 + 12 * calc.sin(a)))
  }
  draw.line(..jump, stroke: 1.2pt + ink)
  draw.line(P(330, 322), P(330, 385), stroke: 1.2pt + ink)
  // 节点与频压转换框
  dot(330, 385)
  draw.line(P(330, 385), P(330, 385), stroke: 1.2pt + ink)
  draw.line(P(375, 405), P(330, 405), stroke: 1.2pt + ink)
  dot(330, 405)
  draw.line(P(330, 385), P(330, 405), stroke: 1.2pt + ink)
  draw.rect(P(375, 370), P(548, 442), fill: white, stroke: 1.6pt + ink)
  draw.content(P(462, 395), anchor: "center", text(size: 10.5pt)[频率—])
  draw.content(P(462, 420), anchor: "center", text(size: 10.5pt)[电压转换])
  // ===== +V 供电电阻支路 =====
  dot(590, 55)
  draw.content(P(576, 55), anchor: "east", text(size: 10.5pt)[+V])
  draw.line(P(590, 55), P(590, 130), stroke: 1.2pt + ink)
  resv(590, 130, 245)
  draw.line(P(590, 245), P(590, 385), stroke: 1.2pt + ink)
  // 水平连线（跳过 x=330 竖线）→ 接到节点
  draw.line(P(342, 310), P(590, 310), stroke: 1.2pt + ink)
  dot(590, 310)
  draw.line(P(590, 310), P(590, 385), stroke: 1.2pt + ink)
  // ===== 求和放大器 =====
  tri(620, 400, 62, 125)
  draw.content(P(688, 372), anchor: "center", text(size: 10.5pt)[求和])
  draw.content(P(688, 398), anchor: "center", text(size: 10.5pt)[放大器])
  // 频压框输出 → 求和放大器上输入
  draw.line(P(548, 405), P(560, 405), stroke: 1.2pt + ink)
  draw.line(P(560, 405), P(560, 385), stroke: 1.2pt + ink)
  draw.line(P(560, 385), P(590, 385), stroke: 1.2pt + ink)
  // 下输入：Offset 电位器（+V 经电阻到地，滑动端接输入）
  dot(438, 555)
  draw.content(P(424, 555), anchor: "east", text(size: 10.5pt)[+V])
  draw.line(P(438, 555), P(468, 555), stroke: 1.2pt + ink)
  resh(555, 468, 610)
  draw.line(P(610, 555), P(680, 555), stroke: 1.2pt + ink)
  draw.line(P(680, 555), P(680, 580), stroke: 1.2pt + ink)
  gnd(680, 582)
  // 滑动端箭头向上接放大器下输入
  draw.line(P(570, 540), P(570, 470), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(570, 470), P(570, 455), stroke: 1.2pt + ink)
  draw.line(P(570, 455), P(620, 455), stroke: 1.2pt + ink)
  draw.content(P(612, 520), anchor: "west", text(size: 9.5pt)[偏置])
  // ===== 表头与第二比较器 =====
  draw.line(P(745, 400), P(790, 400), stroke: 1.2pt + ink)
  dot(775, 400)
  draw.line(P(775, 400), P(775, 300), stroke: 1.2pt + ink)
  // 表头圆盘
  draw.circle(P(775, 255), radius: 35 * u, fill: white, stroke: 1.6pt + ink)
  for k in range(7) {
    let a = 210deg + k * 20deg
    draw.line(P(775 + 22 * calc.cos(a), 255 - 22 * calc.sin(a)), P(775 + 28 * calc.cos(a), 255 - 28 * calc.sin(a)), stroke: 0.9pt + ink)
  }
  draw.line(P(775, 275), P(778, 235), stroke: 1.2pt + ink)
  draw.content(P(775, 190), anchor: "center", text(size: 10.5pt)[表头])
  // 第二比较器
  tri(800, 400, 62, 125)
  draw.content(P(862, 478), anchor: "center", text(size: 10.5pt)[比较器])
  // 输出 → 报警器
  draw.line(P(925, 400), P(940, 400), stroke: 1.2pt + ink)
  draw.line(P(940, 400), P(940, 290), stroke: 1.2pt + ink)
  draw.rect(P(918, 255), P(962, 290), fill: white, stroke: 1.4pt + ink)
  draw.circle(P(932, 225), radius: 30 * u, fill: none, stroke: 1.4pt + ink)
  draw.line(P(932, 255), P(932, 290), stroke: 1.4pt + ink)
  draw.line(P(962, 255), P(962, 225), stroke: 1.4pt + ink)
  draw.line(P(932, 225), P(962, 235), stroke: 1.4pt + ink)
  draw.content(P(935, 172), anchor: "center", text(size: 10.5pt)[报警])
})
