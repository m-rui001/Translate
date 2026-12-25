// ============================================================
// 练习题图(p261 第 1 题)-- 难度指数与移动时间(ms)的散点图与回归直线
// 大量灰色小散点呈右上方扩散的云状分布(聚集区约在难度 3.5-5.5、
// 时间 600-1300 ms),绿色回归线自左下向右上升,线上有若干绿色均值点。
// 原图:figures/fig_ex_p261_1.png(994×835 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 994
#let H = 835
#let wcm = 12
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 11pt)

// 坐标区: x 0..9.4 对应 px 130..1000? 边框约 (125,18)-(995,660)
#let bx0 = 124
#let bx1 = 988
#let by0 = 18
#let by1 = 664
// 数据坐标 -> 像素
#let X(v) = bx0 + v / 9.4 * (bx1 - bx0)
#let Y(v) = by1 - 10 - v / 5000 * (by1 - by0 - 28)

// 确定性伪随机数(sin 哈希),避免随机导致每次编译不同
#let rnd(i) = {
  calc.rem(calc.abs(calc.sin(i * 12.9898 + 78.233) * 43758.5453), 1.0)
}
// 生成一个点集的坐标数组: 中心 (cx, cy), 散布 (sx, sy), 数量 n, 序号偏移 off
#let cloud(off, cx, cy, sx, sy, n) = {
  range(0, n).map(i => {
    let s = off + i * 3
    let a = rnd(s) - 0.5
    let b = rnd(s + 7919) - 0.5
    let c = rnd(s + 15485) - 0.5
    let x = cx + (a + b) * sx + c * 0.6
    let y = cy + (a - b) * sy * 0.6 + c * 0.4
    (x, y)
  }).filter(((x, y)) => x > 0.1 and x < 9.3 and y > 30 and y < 4900)
}
// 绘制点集
#let draw-cloud(off, cx, cy, sx, sy, n) = {
  for (x, y) in cloud(off, cx, cy, sx, sy, n) {
    draw.circle(P(X(x), Y(y)), radius: 2.1 * u, fill: rgb("#5a5a5a"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ---------- 散点云 ----------
  // 主体聚集区(下方,难度 4-5.5,时间 600-1300)
  draw-cloud(3, 4.7, 850, 1.4, 600, 4600)
  draw-cloud(9000, 3.8, 620, 1.5, 480, 2800)
  draw-cloud(18000, 5.2, 1050, 1.1, 650, 2400)
  // 中等扩散
  draw-cloud(27000, 4.6, 1300, 1.9, 950, 2000)
  draw-cloud(36000, 2.6, 900, 1.8, 1100, 1400)
  // 低难度散点
  draw-cloud(45000, 1.2, 600, 1.2, 480, 700)
  // 高难度散点
  draw-cloud(54000, 7.2, 1800, 1.6, 1300, 750)
  draw-cloud(63000, 8.3, 2400, 1.0, 1500, 350)
  // 上方较稀疏的扩散点
  draw-cloud(72000, 4.8, 2200, 2.4, 1600, 950)
  draw-cloud(81000, 2.6, 2400, 1.8, 1700, 450)
  // 少数高值离群点
  for i in range(0, 90) {
    let x = 0.3 + rnd(i * 17 + 5) * 9.0
    let y = 2400 + rnd(i * 17 + 9) * 2500
    if y < 4900 {
      draw.circle(P(X(x), Y(y)), radius: 2.1 * u, fill: rgb("#6e6e6e"), stroke: none)
    }
  }
  // y=0 附近的水平短划(基线散点)
  for i in range(0, 16) {
    draw.line(P(0.3 + i * 0.06, 0.35), P(0.35 + i * 0.06, 0.35),
      stroke: (paint: rgb("#666666"), thickness: 0.7pt))
  }
  // ---------- 回归直线与均值点 ----------
  let green = rgb("#5aa58e")
  draw.line(P(X(0), Y(620)), P(X(9.4), Y(2110)),
    stroke: (paint: green, thickness: 2.6pt))
  let pts = ((0.7, 720), (1.35, 830), (2.3, 980), (3.15, 1120), (3.72, 1205),
             (4.16, 1270), (4.55, 1320), (4.88, 1370), (5.2, 1430), (5.42, 1485),
             (6.65, 1780))
  for (dp, mv) in pts {
    draw.circle(P(X(dp), Y(mv)), radius: 9.5 * u, fill: green, stroke: none)
  }
  // ---------- 边框与刻度 ----------
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: (paint: ink, thickness: 1.2pt))
  // x 轴刻度 0..9
  for i in range(0, 10) {
    let x = X(i)
    draw.line(P(x, by1), P(x, by1 - 5), stroke: (paint: ink, thickness: 1pt))
    draw.content(P(x, by1 + 16), anchor: "north", text(size: 10.5pt)[#i])
  }
  // y 轴刻度 0..5000
  for i in range(0, 6) {
    let y = Y(i * 1000)
    draw.line(P(bx0, y), P(bx0 + 5, y), stroke: (paint: ink, thickness: 1pt))
    draw.content(P(bx0 - 10, y), anchor: "east",
      text(size: 9.5pt, rotate(90deg, reflow: true)[#(i * 1000)]))
  }
  // 轴标题
  draw.content(P((bx0 + bx1) / 2, 748), anchor: "center", text(size: 12.5pt)[Index of Difficulty])
  draw.content(P(26, (by0 + by1) / 2), anchor: "center",
    text(size: 12.5pt, rotate(90deg, reflow: true)[Mouvement Time (ms)]))
}, length: 1cm)
