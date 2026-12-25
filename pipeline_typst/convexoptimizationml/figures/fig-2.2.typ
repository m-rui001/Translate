// 图 2.2 等式约束优化的交替梯度下降（3D 拉格朗日曲面示意近似）
#set page(width: 12cm, height: 10.24cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 714
#let Hpx = 609
#let u = 12cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 三维坐标轴
  arr(35, 460, 35, 20, color: ink, thick: 1.0pt, scale: 0.28)
  arr(35, 460, 258, 582, color: ink, thick: 1.0pt, scale: 0.28)
  arr(258, 575, 675, 548, color: ink, thick: 1.0pt, scale: 0.28)
  lbl(585, 595, [$x$], size: 18pt)
  lbl(45, 540, [$nu$], size: 18pt)
  // 竖轴刻度值
  for (yy, val) in ((110, "60"), (180, "40"), (250, "20"), (320, "0"), (390, "-20")) {
    lbl(18, yy, [#val], size: 10pt)
    seg(30, yy, 40, yy, color: ink, thick: 0.8pt)
  }
  // x 轴刻度
  for (i, val) in ((-4, "-4"), (-3, "-3"), (-2, "-2"), (-1, "-1"), (0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4")) {
    let xx = 270 + i * 45
    let yy = 570 - i * 2.5
    seg(xx, yy, xx, yy - 7, color: ink, thick: 0.8pt)
    lbl(xx, yy + 16, [#val], size: 10pt)
  }
  // ν 轴刻度
  for (i, val) in ((0, "5"), (1, "0"), (2, "-5"), (3, "-10")) {
    let xx = 55 + i * 58
    let yy = 485 + i * 22
    seg(xx, yy, xx - 7, yy + 2, color: ink, thick: 0.8pt)
    lbl(xx - 16, yy + 8, [#val], size: 10pt)
  }

  // 3D 曲面：两片由深蓝向青绿的“翼”，组成中间凹谷
  // 左翼底面
  poly(((45, 432), (210, 228), (360, 345), (238, 420)), fill: rgb("#2a4b7c"), stroke-color: rgb("#223a5e"), thick: 0.7pt)
  // 左翼中/高区渐变
  poly(((45, 432), (130, 365), (210, 228), (275, 270), (300, 350), (238, 420)), fill: rgb("#3b6f88"), stroke-color: none)
  poly(((130, 365), (210, 228), (245, 235), (185, 360)), fill: rgb("#7f8f4f"), stroke-color: none)
  // 左翼脊线附近高亮
  poly(((170, 300), (210, 228), (240, 240), (205, 320)), fill: rgb("#b3a04a"), stroke-color: none)
  // 右翼底面
  poly(((360, 345), (470, 188), (625, 462), (500, 435)), fill: rgb("#25406d"), stroke-color: rgb("#1c3154"), thick: 0.7pt)
  // 右翼中高区
  poly(((360, 345), (440, 240), (470, 188), (545, 315), (500, 435)), fill: rgb("#2f6f6e"), stroke-color: none)
  poly(((440, 240), (470, 188), (505, 220), (475, 290)), fill: rgb("#4a8c5e"), stroke-color: none)
  poly(((455, 225), (470, 188), (492, 215), (475, 250)), fill: rgb("#9aa653"), stroke-color: none)

  // 曲面网格线（沿两翼方向的细线，模拟 3D 网格）
  for k in range(0, 9) {
    let t = k / 8
    // 左翼从左下边到脊线的斜线
    let x1 = 60 + t * 170
    let y1 = 428 - t * 130
    let x2 = 235 + t * 110
    let y2 = 420 - t * 190
    seg(x1, y1, x2, y2, color: rgb(255, 255, 255, 70), thick: 0.45pt)
    // 右翼网格
    let x3 = 370 + t * 120
    let y3 = 350 - t * 110
    let x4 = 500 + t * 118
    let y4 = 432 - t * 190
    seg(x3, y3, x4, y4, color: rgb(255, 255, 255, 70), thick: 0.45pt)
  }

  // 交替梯度下降轨迹（红点与红线）
  let traj = ((346, 350), (388, 342), (430, 326), (468, 315), (510, 306), (522, 308))
  let tp = ()
  for p in traj { tp.push(P(p.at(0), p.at(1))) }
  draw.line(..tp, stroke: (paint: red, thickness: 2.0pt))
  for p in traj {
    draw.circle(P(p.at(0), p.at(1)), radius: 6.5, fill: red, stroke: none)
  }
  lbl(575, 300, [$(x^((t)), nu^((t)))$], size: 15pt, fill: ink)

  // 曲面函数名
  lbl(330, 100, [$cal(L)(x, nu)$], size: 17pt)
})
