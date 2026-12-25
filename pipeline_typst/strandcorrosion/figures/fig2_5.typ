// =====================================================================
// 图 2.5 —— 电子显微镜扫描结果：a R0；b R32；c S32；d R52。
// 原图：figures/img/fig2_5.png（1552×617 px）
// 画面：上方横排四幅 SEM 断口显微照片（带蓝色边框的放大插图、
// 红色椭圆与“微裂纹”标注）。
// 说明：SEM 显微照片以灰度纤维束断面、暗孔与裂纹线条示意近似；
// 原图下方英文图题与正文已由中文图题与译文承载，图内不再重复。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1552
#let H = 376
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 单幅 SEM 灰度断口示意
// (x0,y0)-(x1,y1)；seed 控制纹理；dark 整体亮度（0 亮 – 1 暗）
#let sem-panel(x0, y0, x1, y1, seed, dark: 0.0, crack: none, ellipse: none) = {
  let w = x1 - x0
  let h = y1 - y0
  // 底灰
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(int(170 - dark * 190)), stroke: none)
  // 纤维/层状组织：大量深浅短条带
  for i in range(0, 150) {
    let rx = x0 + 12 + calc.rem(i * 47 + seed * 19, int(w - 60))
    let ry = y0 + 8 + calc.rem(i * 23 + seed * 31, int(h - 22))
    let ln = 8 + calc.rem(i * 13 + seed, 26)
    let ang = calc.rem(i * 17 + seed * 5, 50) - 25
    let xx2 = rx + ln * calc.cos(ang * 1deg)
    let yy2 = ry + ln * calc.sin(ang * 1deg)
    let g = if calc.even(i) { luma(int(70 - dark * 60)) } else { luma(int(215 - dark * 110)) }
    draw.line(P(rx, ry), P(xx2, yy2), stroke: (0.6 + calc.rem(i, 3) * 0.3) * 1pt + g.transparentize(40%))
  }
  // 暗色微孔
  for i in range(0, 40) {
    let rx = x0 + 8 + calc.rem(i * 61 + seed * 11, int(w - 16))
    let ry = y0 + 8 + calc.rem(i * 37 + seed * 7, int(h - 16))
    draw.circle(P(rx, ry), radius: (1.2 + calc.rem(i * 5, 3) * 0.8) * u, fill: luma(int(30 - dark * 10)).transparentize(30%), stroke: none)
  }
  // 断口台阶亮带
  for i in range(0, 4) {
    let yy = y0 + h * (0.22 + i * 0.18)
    draw.line(P(x0 + 12, yy + 6), P(x1 - 18, yy - 6), stroke: 1.0pt + luma(int(235 - dark * 90)).transparentize(45%))
  }
  // 裂纹（黑色曲折线）
  if crack != none {
    draw.line(..crack.map(((x, y)) => P(x, y)), stroke: 1.6pt + luma(15))
  }
  // 红色椭圆标注
  if ellipse != none {
    let (cx, cy, rx, ry, rot) = ellipse
    // 用旋转矩形近似椭圆轮廓（原图为细长倾斜红线圈）
    let pts = ()
    for i in range(0, 40) {
      let a = i / 40 * 360deg
      let ex = rx * calc.cos(a)
      let ey = ry * calc.sin(a)
      let c = calc.cos(rot * 1deg)
      let s = calc.sin(rot * 1deg)
      pts.push((cx + ex * c - ey * s, cy + ex * s + ey * c))
    }
    draw.line(..pts.map(((x, y)) => P(x, y)), close: true, stroke: 1.5pt + rgb("#d01c1c"))
  }
  // 照片边框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.4pt + luma(110))
}

// 蓝色边框的放大插图
#let inset(x0, y0, x1, y1, seed, dark: 0.2, label: none) = {
  let w = x1 - x0
  let h = y1 - y0
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(int(150 - dark * 50)), stroke: 1.3pt + rgb("#2a4fd0"))
  for i in range(0, 40) {
    let rx = x0 + 6 + calc.rem(i * 31 + seed * 7, int(w - 22))
    let ry = y0 + 6 + calc.rem(i * 19 + seed * 3, int(h - 14))
    draw.line(P(rx, ry), P(rx + 8, ry + 2), stroke: 0.7pt + (if calc.even(i) { luma(210) } else { luma(60) }).transparentize(35%))
  }
  if label != none {
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(font: "Times New Roman", size: 4.4pt, fill: rgb("#f2f2f2"))[#label])
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 四幅 SEM 主图 =================
  // a R0：断面较平整，右上有放大插图（含拉伸方向标注）
  sem-panel(28, 8, 400, 330, 1, dark: 0.30)
  inset(292, 36, 396, 142, 2, dark: 0.15)
  // 插图中的拉伸方向箭头与文字
  draw.content(P(344, 118), anchor: "center", text(font: ("Arial", "Noto Sans SC"), size: 3.6pt, fill: white)[拉伸方向])
  draw.line(P(320, 88), P(304, 88), stroke: 0.8pt + rgb("#ffde3a"), mark: (end: "stealth", scale: 0.45, fill: rgb("#ffde3a")))
  draw.line(P(368, 88), P(384, 88), stroke: 0.8pt + rgb("#ffde3a"), mark: (end: "stealth", scale: 0.45, fill: rgb("#ffde3a")))
  draw.rect(P(330, 76), P(358, 100), stroke: 0.6pt + rgb("#ffde3a"))

  // b R32：微裂纹与红色椭圆标注
  sem-panel(403, 8, 762, 330, 2, dark: 0.62, crack: ((520, 130), (540, 160), (556, 175), (580, 210), (596, 228)), ellipse: (520, 128, 12, 34, -20))
  inset(650, 36, 754, 142, 3, dark: 0.3)
  // 红字“Micro-crack”与指向箭线
  draw.line(P(512, 142), P(520, 236), stroke: 1.0pt + rgb("#d01c1c"), mark: (end: "stealth", scale: 0.4, fill: rgb("#d01c1c")))
  draw.content(P(520, 252), anchor: "west", text(font: ("Times New Roman", "Noto Sans SC"), size: 8.2pt, weight: "bold", fill: rgb("#c01414"))[微裂纹])

  // c S32：红色椭圆标注局部腐蚀区
  sem-panel(766, 8, 1146, 330, 3, dark: 0.48, ellipse: (990, 226, 34, 18, 20))
  inset(1034, 36, 1138, 142, 4, dark: 0.25)

  // d R52：红色椭圆标注
  sem-panel(1148, 8, 1524, 330, 4, dark: 0.58, ellipse: (1300, 214, 32, 20, 5))
  inset(1418, 36, 1522, 142, 5, dark: 0.2)

  // 子图编号（居中置于各主图下方）
  for (x, s) in ((214, [a]), (582, [b]), (956, [c]), (1336, [d])) {
    draw.content(P(x, 352), anchor: "center", text(font: "Times New Roman", size: 9pt, fill: rgb("#1c1c1c"))[(#s)])
  }

})
