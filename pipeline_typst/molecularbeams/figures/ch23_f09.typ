// 图 23.9：He 原子在 LiF 上的衍射强度随方位角 φ 的分布（原图德文坐标）及右上角衍射几何示意
// 原图 1460×825 px；曲线为实线（实心点）与虚线（空心点）两组测量，蓝色箭头标出肩峰位置。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1460
#let H = 825
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let blue = rgb("#2e4a9e")
#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 主坐标轴：x -30°…+30°，y 0…30
  let ox = 130
  let oy = 742
  let X(a) = ox + (a + 30) / 60 * 1290
  let Y(v) = oy - v / 32 * 700
  draw.line(P(ox, 30), P(ox, oy), stroke: 1.8pt + black)
  draw.line(P(ox, oy), P(1430, oy), stroke: 1.8pt + black)
  // y 轴刻度 10, 20, 30
  for v in (10, 20, 30) {
    draw.line(P(ox, Y(v)), P(ox + 18, Y(v)), stroke: 1.4pt + black)
    draw.content(P(ox - 44, Y(v) - 10), text(size: 13pt, font: "Times New Roman")[#v])
  }
  draw.content(P(36, 380), text(size: 15pt, font: "Times New Roman", rotate(-90deg, reflow: true)[强度（检流计偏转/cm）]))
  // x 轴刻度 -30,-20,-10,0,+10,+20,+30
  for a in range(-30, 31, step: 10) {
    draw.line(P(X(a), oy), P(X(a), oy - 14), stroke: 1.3pt + black)
    let lab = if a == -30 [−30°] else if a == -20 [−20°] else if a == -10 [−10°] else if a == 0 [0°] else if a == 10 [+10°] else if a == 20 [+20°] else [+30°]
    draw.content(P(X(a), oy + 34), text(size: 13pt, font: "Times New Roman")[#lab])
  }
  draw.content(P(1322, oy + 30), text(size: 16pt, font: "Times New Roman", style: "italic")[φ])

  // 两条测量曲线（实线与虚线），含 -20° 与 +20° 宽峰、0° 尖峰和外侧小肩
  let f1(a) = {
    let v = 1.2
    v += 8.9 * calc.exp(-calc.pow((a + 20.2) / 4.6, 2))
    v += 28.6 * calc.exp(-calc.pow((a + 0.1) / 1.35, 2))
    v += 10.4 * calc.exp(-calc.pow((a - 20.2) / 4.6, 2))
    v += 3.2 * calc.exp(-calc.pow((a + 27.4) / 2.2, 2))
    v += 3.0 * calc.exp(-calc.pow((a - 26.4) / 2.2, 2))
    v
  }
  let f2(a) = {
    let v = 1.0
    v += 8.3 * calc.exp(-calc.pow((a + 20.2) / 4.4, 2))
    v += 28.4 * calc.exp(-calc.pow((a + 0.1) / 1.3, 2))
    v += 8.9 * calc.exp(-calc.pow((a - 20.2) / 4.8, 2))
    v += 2.4 * calc.exp(-calc.pow((a + 27.4) / 2.2, 2))
    v += 2.4 * calc.exp(-calc.pow((a - 26.0) / 2.2, 2))
    v
  }
  let c1 = ()
  let c2 = ()
  for k in range(0, 361) {
    let a = -30 + k / 360 * 60
    c1.push(P(X(a), Y(f1(a))))
    c2.push(P(X(a), Y(f2(a))))
  }
  draw.line(..c2, stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  draw.line(..c1, stroke: 1.6pt + black)
  // 实心点与空心圈数据点
  for k in range(0, 70) {
    let a = -29.5 + k * 0.85
    draw.circle(P(X(a), Y(f1(a) + 0.15 * (rv(k) - 0.5))), radius: 4.2 * u, fill: black, stroke: none)
    draw.circle(P(X(a), Y(f2(a) + 0.15 * (rv(k + 70) - 0.5))), radius: 4.2 * u, fill: white, stroke: 1.1pt + black)
  }

  // 蓝色箭头（四处）
  let arrow(a, y0, y1) = {
    let xx = X(a)
    draw.line(P(xx, y1), P(xx, y0), stroke: 8pt + blue)
    draw.line(P(xx - 12, y0 - 22), P(xx, y0), stroke: 8pt + blue)
    draw.line(P(xx + 12, y0 - 22), P(xx, y0), stroke: 8pt + blue)
  }
  arrow(-27.2, 16.0, 23.5)
  arrow(-20.0, 17.0, 25.2)
  arrow(20.2, 16.6, 23.4)
  arrow(26.4, 10.5, 17.0)

  // ============ 右上角衍射几何示意 ============
  let gx = 860
  let gy = 160
  // 两条虚线（X、Y 轴）
  draw.line(P(gx - 240, gy + 66), P(gx + 230, gy - 78), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(gx + 6, gy - 118), P(gx + 40, gy + 148), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  // 入射箭头与标注 Einfallender Strahl
  draw.line(P(gx - 190, gy - 60), P(gx + 16, gy + 4), stroke: 1.6pt + black)
  draw.line(P(gx - 4, gy - 8), P(gx + 16, gy + 4), stroke: 1.6pt + black)
  draw.line(P(gx + 2, gy + 12), P(gx + 16, gy + 4), stroke: 1.6pt + black)
  draw.content(P(gx - 152, gy - 96), text(size: 10pt, font: "Times New Roman", style: "italic", rotate(18deg, reflow: true)[入射束]))
  // 晶体表面多边形（平行六面体）
  draw.line(P(gx + 8, gy - 8), P(gx - 52, gy - 60), P(gx + 30, gy + 40), P(gx + 74, gy + 92), P(gx - 20, gy + 20), close: false, stroke: 1.4pt + black)
  draw.line(P(gx - 52, gy - 60), P(gx + 104, gy - 30), P(gx + 28, gy + 96), P(gx + 74, gy + 92), stroke: 1.4pt + black)
  draw.line(P(gx + 8, gy - 8), P(gx + 190, gy - 42), P(gx + 160, gy + 8), P(gx - 20, gy + 20), stroke: 1.4pt + black)
  draw.line(P(gx + 104, gy - 30), P(gx + 262, gy - 58), P(gx + 204, gy + 20), P(gx + 28, gy + 96), stroke: 1.4pt + black)
  // 反射束扇形（Gestrefte Strahl?）
  for k in range(0, 6) {
    draw.line(P(gx + 28, gy + 10), P(gx + 250, gy - 50 + k * 9), stroke: 1.0pt + black)
  }
  draw.line(P(gx + 250, gy - 54), P(gx + 250, gy - 2), P(gx + 270, gy - 26), close: true, stroke: 1.4pt + black, fill: none)
  draw.line(P(gx + 262, gy - 58), P(gx + 270, gy - 26), stroke: 1.4pt + black)
  // 右侧虚线圆弧与晶体边缘
  draw.line(P(gx + 204, gy + 20), P(gx + 282, gy - 22), P(gx + 248, gy - 86), stroke: 1.4pt + black)
  draw.line(P(gx + 190, gy - 42), P(gx + 282, gy - 22), stroke: 1.4pt + black)
  draw.content(P(gx + 248, gy + 64), text(size: 11pt, font: "Times New Roman", style: "italic")[X])
  draw.content(P(gx + 24, gy - 116), text(size: 11pt, font: "Times New Roman", style: "italic")[Y])
  // 文字标注
  draw.content(P(gx + 180, gy - 150), text(size: 11pt, font: "Times New Roman", style: "italic")[反射束])
  draw.content(P(gx + 212, gy + 74), text(size: 10pt, font: "Times New Roman", style: "italic")[衍射束])
  draw.content(P(gx + 212, gy + 98), text(size: 10pt, font: "Times New Roman", style: "italic")[（旋转）])
  draw.content(P(gx + 236, gy + 122), text(size: 10pt, font: "Times New Roman", style: "italic")[(R=1)])
})
