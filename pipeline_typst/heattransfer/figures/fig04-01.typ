// =====================================================================
// 图 4.1 —— 三类边界条件（1st/2nd/3rd kind）的物理含义
// 原图：figures/fig04-01.png（2011×1132 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let Hpx = 1132
#let u = W / 2011
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 半无限体剖面：顶面线 + 斜线填充
#let halfbody(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 2pt)
  for i in range(14) {
    let x = x0 + i * 26
    draw.line(P(x, y + 4), P(x + 25, y + 85), stroke: 1.1pt)
  }
}

// 时间温度曲线族
#let curves(xs, ys, ybody, n: 5) = {
  // t=0 水平线
  draw.line(P(xs, ys), P(xs + 250, ys), stroke: 1.8pt)
  draw.content(P(xs + 20, ys - 18), text(size: fs(20))[$t = 0$], anchor: "west")
  // t1..t4 曲线
  for i in range(4) {
    let yy = ys + (i + 1) * (ybody - ys) * 0.18
    draw.line(..(P(xs, yy), P(xs + 80, yy + 20), P(xs + 160, ybody - 120 + i * 40), P(xs + 250, ybody)), curve: "catmull-rom", stroke: 1.6pt)
    draw.content(P(xs + 65 + i * 32, yy + 45), text(size: fs(18))[$t_#(i + 1)$], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(2011, 1132), fill: white, stroke: none)

  // ============ 左：第一类边界条件 ============
  let x0 = 380
  // 坐标轴 T（竖）、x（横）
  draw.line(P(x0, 900), P(x0, 160), stroke: 2pt)
  draw.line(P(x0, 900), P(x0 + 300, 900), stroke: 2pt)
  draw.line(P(x0, 160), P(x0 - 9, 182), stroke: 2pt)
  draw.line(P(x0, 160), P(x0 + 9, 182), stroke: 2pt)
  draw.content(P(x0 - 22, 150), text(size: fs(24))[$T$], anchor: "center")
  draw.content(P(x0 + 320, 900), text(size: fs(24))[$x$], anchor: "center")
  draw.content(P(x0 + 280, 178), text(size: fs(21))[$T_1$], anchor: "center")
  curves(x0, 250, 440)
  draw.content(P(x0 + 250, 430), text(size: fs(20))[$T_("body")$], anchor: "west")
  halfbody(x0, x0 + 130, 900)
  draw.content(P(x0 + 85, 1090), text(size: fs(22))[第一类边界条件], anchor: "center")

  // ============ 中：第二类边界条件 ============
  let x1 = 900
  draw.line(P(x1, 900), P(x1, 160), stroke: 2pt)
  draw.line(P(x1, 900), P(x1 + 300, 900), stroke: 2pt)
  draw.line(P(x1, 160), P(x1 - 9, 182), stroke: 2pt)
  draw.line(P(x1, 160), P(x1 + 9, 182), stroke: 2pt)
  draw.content(P(x1 - 22, 150), text(size: fs(24))[$T$], anchor: "center")
  draw.content(P(x1 + 320, 900), text(size: fs(24))[$x$], anchor: "center")
  draw.content(P(x1 + 280, 178), text(size: fs(21))[$T_1$], anchor: "center")
  draw.line(P(x1, 250), P(x1 + 250, 250), stroke: 1.8pt)
  draw.content(P(x1 + 20, 232), text(size: fs(20))[$t = 0$], anchor: "west")
  // 曲线族沿 x 方向更陡（第二类边界条件：给定热流）
  for i in range(4) {
    let yy = 285 + i * 42
    draw.line(..(P(x1, yy), P(x1 + 80, yy + 30), P(x1 + 180, 470 + i * 50), P(x1 + 300, 620 + i * 4)), curve: "catmull-rom", stroke: 1.6pt)
    draw.content(P(x1 + 110 + i * 25, yy + 50), text(size: fs(18))[$t_#(i + 1)$], anchor: "center")
  }
  // 斜率三角形 1 与 ∂T/∂x = -q/k
  draw.line(P(x1 + 220, 650), P(x1 + 220, 710), stroke: 1.4pt)
  draw.line(P(x1 + 220, 710), P(x1 + 280, 710), stroke: 1.4pt)
  draw.content(P(x1 + 250, 685), text(size: fs(20))[$1$], anchor: "center")
  draw.content(P(x1 + 300, 660), text(size: fs(18))[$(partial T) / (partial x) = - q \/ k$], anchor: "west")
  draw.content(P(x1 + 300, 700), text(size: fs(18))[$= "常数"$], anchor: "west")
  // 壁面处热流箭头
  for i in range(3) {
    draw.line(P(x1 - 30, 820 + i * 20), P(x1 + 20, 800 + i * 20), stroke: 1.8pt)
  }
  halfbody(x1, x1 + 130, 900)
  draw.content(P(x1 + 85, 1090), text(size: fs(22))[第二类边界条件], anchor: "center")

  // ============ 右：第三类边界条件 ============
  let x2 = 1430
  draw.line(P(x2, 900), P(x2, 160), stroke: 2pt)
  draw.line(P(x2, 900), P(x2 + 300, 900), stroke: 2pt)
  draw.line(P(x2, 160), P(x2 - 9, 182), stroke: 2pt)
  draw.line(P(x2, 160), P(x2 + 9, 182), stroke: 2pt)
  draw.content(P(x2 - 22, 150), text(size: fs(24))[$T$], anchor: "center")
  draw.content(P(x2 + 320, 900), text(size: fs(24))[$x$], anchor: "center")
  draw.content(P(x2 + 280, 178), text(size: fs(21))[$T_1$], anchor: "center")
  draw.line(P(x2, 250), P(x2 + 250, 250), stroke: 1.8pt)
  draw.content(P(x2 + 20, 232), text(size: fs(20))[$t = 0$], anchor: "west")
  // 曲线沿 x 收敛到远处 T∞
  for i in range(4) {
    let yy = 285 + i * 45
    draw.line(..(P(x2, yy), P(x2 + 70, yy + 35), P(x2 + 180, 500 + i * 40), P(x2 + 300, 780)), curve: "catmull-rom", stroke: 1.6pt)
    draw.content(P(x2 + 110 + i * 20, yy + 55), text(size: fs(18))[$t_#(i + 1)$], anchor: "center")
  }
  // 外部温度曲线（直线到达 T∞）
  draw.line(P(x2 + 260, 620), P(x2 + 360, 790), stroke: 1.4pt)
  // k/h 尺寸标注
  draw.line(P(x2 + 250, 840), P(x2 + 330, 840), stroke: 1.4pt)
  draw.line(P(x2 + 250, 840), P(x2 + 268, 832), stroke: 1.4pt)
  draw.line(P(x2 + 250, 840), P(x2 + 268, 848), stroke: 1.4pt)
  draw.line(P(x2 + 330, 840), P(x2 + 312, 832), stroke: 1.4pt)
  draw.line(P(x2 + 330, 840), P(x2 + 312, 848), stroke: 1.4pt)
  draw.line(P(x2 + 250, 800), P(x2 + 250, 865), stroke: 1.2pt)
  draw.line(P(x2 + 330, 800), P(x2 + 330, 865), stroke: 1.2pt)
  draw.content(P(x2 + 290, 790), text(size: fs(19))[$k/h$], anchor: "center")
  halfbody(x2, x2 + 130, 900)
  draw.content(P(x2 + 85, 1090), text(size: fs(22))[第三类边界条件], anchor: "center")

  // 底部公共 x 标签
  draw.content(P(x0 + 260, 900), text(size: fs(21))[$x$], anchor: "center")
  draw.content(P(x1 + 260, 900), text(size: fs(21))[$x$], anchor: "center")
  draw.content(P(x2 + 260, 900), text(size: fs(21))[$x$], anchor: "center")
})
