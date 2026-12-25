// =====================================================================
// 图 12.1 —— 射线声学的几何描述：(a) 射线路径与波前法向 (b) 俯视图 (c) 射线管
// 原图：figures/fig_12.1.png（1006×549 px）
//   (a) 射线路径 A→B，标注坐标 x、z，波前法向 n 与倾角 χ，P 点
//   (b) Plan view：沿 x 的射线，坐标 x、y
//   (c) Ray tube：从 A 发出的一束射线到截面 B（B₁、B₂、B₃）
// 坐标沿用原图像素（左上原点，y 向下）；曲线用采样折线绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1006
#let H = 549
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 沿路径画三道短斜线（表示波前/标记）
#let ticks(x, y, ang: 55deg) = {
  for d in (-8, 0, 8) {
    let dx = d * calc.cos(ang)
    let dy = d * calc.sin(ang)
    // 垂直于路径方向的短线（屏幕坐标 y 向下）
    draw.line(P(x - 14 * calc.cos(ang + 90deg) + dx, y - 14 * calc.sin(ang + 90deg) + dy),
              P(x + 14 * calc.cos(ang + 90deg) + dx, y + 14 * calc.sin(ang + 90deg) + dy), stroke: 1.4pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) Ray path =================
  draw.content(P(26, 142), text(size: 12pt)[(a)], anchor: "west")
  draw.content(P(26, 172), text(size: 12pt)[射线路径], anchor: "west")

  // 坐标轴：x 向右（点划线）、z 向下
  draw.line(P(152, 40), P(360, 40), stroke: (paint: black, thickness: 1.1pt, dash: (8pt, 4pt, 2pt, 4pt)))
  draw.line(P(360, 40), P(485, 40), stroke: 1.1pt)
  draw.line(P(485, 40), P(470, 34), stroke: 1.1pt)
  draw.line(P(485, 40), P(470, 46), stroke: 1.1pt)
  draw.content(P(495, 40), text(size: 11pt)[x], anchor: "west")
  draw.line(P(152, 40), P(152, 320), stroke: 1.1pt)
  draw.line(P(152, 320), P(146, 306), stroke: 1.1pt)
  draw.line(P(152, 320), P(158, 306), stroke: 1.1pt)
  draw.content(P(143, 334), text(size: 11pt)[z], anchor: "center")
  // A 点
  draw.circle(P(152, 40), radius: 4 * u, fill: black, stroke: none)
  draw.content(P(140, 24), text(size: 11pt)[A], anchor: "center")
  ticks(152, 40, ang: 5deg)

  // 路径曲线 A→B（向右下弯曲）
  let path = ()
  for i in range(0, 121) {
    let t = i / 120
    let x = 152 + 480 * t
    let y = 40 + 285 * calc.pow(t, 1.35)
    path.push((x, y))
  }
  draw.line(..path.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  // B 点
  draw.circle(P(632, 325), radius: 4 * u, fill: black, stroke: none)
  draw.content(P(652, 335), text(size: 11pt)[B], anchor: "west")
  ticks(632, 325, ang: 55deg)
  ticks(370, 165, ang: 45deg)

  // 中间波前 P：两个虚线椭圆 + 法向线
  // 小椭圆（沿射线）
  draw.circle(P(295, 178), radius: 46 * u, fill: none, stroke: (paint: black, thickness: 1.1pt, dash: (4pt, 3pt)))
  draw.line(P(278, 150), P(315, 205), stroke: 1.5pt)
  draw.content(P(330, 170), text(size: 11pt)[P], anchor: "west")
  // 大椭圆（倾斜的波前法向示意）
  draw.circle(P(452, 145), radius: 88 * u, fill: none, stroke: (paint: black, thickness: 1.1pt, dash: (4pt, 3pt)))
  // 倾斜波前线（n 方向为箭头）
  draw.line(P(385, 80), P(520, 205), stroke: 1.4pt)
  draw.line(P(520, 205), P(504, 198), stroke: 1.3pt)
  draw.line(P(520, 205), P(510, 189), stroke: 1.3pt)
  draw.content(P(530, 220), text(size: 11pt)[n], anchor: "west")
  // 法向线与倾角 χ
  draw.line(P(385, 152), P(520, 130), stroke: 1.1pt)
  draw.content(P(448, 112), text(size: 11pt)[χ], anchor: "center")
  // 竖直参考线
  draw.line(P(385, 90), P(385, 170), stroke: 1.1pt)

  // ================= (b) Plan view =================
  draw.content(P(26, 438), text(size: 12pt)[(b)], anchor: "west")
  draw.content(P(26, 468), text(size: 12pt)[俯视图], anchor: "west")
  draw.circle(P(150, 455), radius: 4 * u, fill: black, stroke: none)
  draw.content(P(138, 438), text(size: 11pt)[A], anchor: "center")
  // y 轴向下
  draw.line(P(150, 455), P(150, 575), stroke: 1.1pt)
  draw.line(P(150, 575), P(144, 561), stroke: 1.1pt)
  draw.line(P(150, 575), P(156, 561), stroke: 1.1pt)
  draw.content(P(143, 592), text(size: 11pt)[y], anchor: "center")
  // x 轴（点划线 + 实线箭头）
  draw.line(P(154, 455), P(360, 455), stroke: (paint: black, thickness: 1.1pt, dash: (8pt, 4pt, 2pt, 4pt)))
  draw.line(P(360, 455), P(500, 455), stroke: 1.1pt)
  draw.line(P(500, 455), P(485, 449), stroke: 1.1pt)
  draw.line(P(500, 455), P(485, 461), stroke: 1.1pt)
  draw.content(P(510, 455), text(size: 11pt)[x], anchor: "west")
  // 沿 x 的三处标记与 B
  ticks(195, 455, ang: 0deg)
  ticks(340, 455, ang: 0deg)
  ticks(480, 455, ang: 0deg)
  draw.circle(P(520, 455), radius: 4 * u, fill: black, stroke: none)
  draw.content(P(540, 455), text(size: 11pt)[B], anchor: "west")
  draw.content(P(250, 435), text(size: 11pt)[x], anchor: "center")

  // ================= (c) Ray tube =================
  draw.content(P(660, 138), text(size: 12pt)[(c)], anchor: "west")
  draw.content(P(660, 172), text(size: 12pt)[射线管], anchor: "west")
  // A 点
  draw.circle(P(778, 42), radius: 4 * u, fill: black, stroke: none)
  draw.content(P(764, 26), text(size: 11pt)[A], anchor: "center")
  // 5 条从 A 出发的弯曲射线，汇聚/展开到截面 B
  let ends = ((925, 172), (922, 184), (918, 196), (914, 208), (910, 220))
  for (j, (ex, ey)) in ends.enumerate() {
    let pts = ()
    for i in range(0, 91) {
      let t = i / 90
      let x = 778 + (ex - 778) * t
      let y = 42 + (ey - 42) * calc.pow(t, 1.35)
      pts.push((x, y))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.5pt)
  }
  // 截面椭圆（焦散/波前截面）
  draw.circle(P(902, 196), radius: 28 * u, fill: none, stroke: 1.6pt)
  // 端点标注 B / B1 / B2 / B3（错开排布并加引线，避免重叠）
  draw.content(P(978, 150), text(size: 11pt)[B], anchor: "west")
  draw.content(P(978, 180), text(size: 11pt)[B#sub[1]], anchor: "west")
  draw.content(P(978, 212), text(size: 11pt)[B#sub[2]], anchor: "west")
  draw.content(P(978, 244), text(size: 11pt)[B#sub[3]], anchor: "west")
  for (yy, eyy) in ((180, 176), (212, 196), (244, 216)) {
    draw.line(P(946, eyy), P(972, yy), stroke: 0.8pt)
  }
  draw.circle(P(905, 180), radius: 3.2 * u, fill: black, stroke: none)
})
