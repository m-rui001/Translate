// ============================================================
//  图 43-1（原 fig_43_card1.png） 四种输入设备在两天、不同区组中的
//  定位时间（秒）：鼠标、摇杆、步进键、文本键；空心圆为各区组均值，
//  实线为下降趋势。
//  原图 1224×717；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1224
#let H = 717
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let figpage(wcm, hpx, wpx, body) = {
  set page(width: wcm * 1cm, height: wcm * hpx / wpx * 1cm, margin: 0pt)
  set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn", size: 8pt)
  body
}

#figpage(wcm, H, W, context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ln(a, b, t: 1.0pt, col: ink, dash: none) = {
    if dash == none { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: t)) }
    else { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: t, dash: dash)) }
  }
  let txt(x, y, body, size: 10pt, anchor: "center", weight: "regular", angle: 0deg) = {
    let c = text(size: size, weight: weight, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  let dot(x, y, r: 4.2, fill: white, stroke: ink, t: 1.0pt) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: (paint: stroke, thickness: t))
  }

  // ---------- 面板边框 ----------
  let frame(x0, y0, x1, y1) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: ink, thickness: 1.2pt))
  }
  frame(65, 40, 612, 350)
  frame(612, 40, 1165, 350)
  frame(65, 355, 612, 670)
  frame(612, 355, 1165, 670)

  // ---------- 标题与轴标签 ----------
  txt(325, 22, [第 1 天], size: 11.0pt)
  txt(690, 22, [第 2 天], size: 11.0pt)
  txt(935, 22, [第 1 天], size: 11.0pt)
  txt(1180, 22, [第 2 天], size: 11.0pt)
  txt(35, 210, [定位时间（秒）], size: 10.8pt, angle: -90deg)
  txt(170, 104, [鼠标], size: 12.0pt)
  txt(705, 104, [摇杆], size: 12.0pt)
  txt(170, 420, [步进键], size: 12.0pt)
  txt(705, 420, [文本键], size: 12.0pt)
  txt(375, 714, [区组编号 N（每区组 20 次试验）], size: 10.2pt)
  txt(940, 714, [区组编号 N（每区组 20 次试验）], size: 10.2pt)

  // ---------- 刻度 ----------
  // 上排纵轴（10..2），下排纵轴（8..2）
  for (yy, lab) in ((50, [10]), (100, [8]), (148, [6]), (197, [4]), (246, [2])) {
    ln((65, yy), (73, yy), t: 1.0pt)
    txt(40, yy, lab, size: 9.6pt)
  }
  for (yy, lab) in ((395, [8]), (445, [6]), (495, [4]), (545, [2]), (625, [1])) {
    ln((65, yy), (73, yy), t: 1.0pt)
    txt(40, yy, lab, size: 9.6pt)
  }
  // 右侧面板无数字的短刻度
  for (yy, lab) in ((50, [10]), (100, [8]), (148, [6]), (197, [4]), (246, [2])) {
    ln((1157, yy), (1165, yy), t: 1.0pt)
  }
  for (yy, lab) in ((395, [8]), (445, [6]), (495, [4]), (545, [2]), (625, [1])) {
    ln((1157, yy), (1165, yy), t: 1.0pt)
  }
  // 底部横轴刻度（每 20 次试验一个区组，按 1..40 / 1..60 绘制）
  let xticks(x0, x1, n) = {
    for i in range(1, n + 1) {
      let xx = x0 + (i - 1) * (x1 - x0) / (n - 1)
      let big = i == 1 or i == n or i == 11 or i == 21 or i == 31 or i == 41 or i == 51
      let len = if big { 12 } else { 7 }
      ln((xx, 350), (xx, 350 - len), t: 0.9pt)
      ln((xx, 670), (xx, 670 - len), t: 0.9pt)
    }
  }
  xticks(65, 612, 40)
  xticks(612, 1165, 60)
  // 横轴数字
  txt(65, 688, [1], size: 9.4pt)
  txt(590, 688, [40], size: 9.4pt)
  txt(612, 688, [1], size: 9.4pt)
  txt(655, 688, [2], size: 9.4pt)
  txt(1045, 688, [40], size: 9.4pt)
  txt(1170, 688, [60], size: 9.4pt)
  // 上排横轴数字
  txt(65, 372, [1], size: 9.4pt)
  txt(590, 372, [40], size: 9.4pt)
  txt(612, 372, [1], size: 9.4pt)
  txt(655, 372, [2], size: 9.4pt)
  txt(1045, 372, [40], size: 9.4pt)
  txt(1170, 372, [60], size: 9.4pt)

  // ---------- 鼠标：左上 ----------
  let xs-l = (75, 92, 110, 128, 148, 168, 190, 212, 235, 258, 282, 305, 328, 352, 376, 400, 424, 448, 472, 496, 520, 545, 570, 595)
  let ys-mouse = (246, 232, 226, 250, 216, 224, 207, 222, 230, 242, 248, 250, 260, 232, 252, 275, 288, 268, 282, 270, 286, 262, 278, 268)
  let ys-joy = (255, 272, 270, 268, 262, 250, 264, 260, 252, 250, 262, 250, 248, 255, 260, 258, 270, 262, 258, 268, 272, 262, 258, 266)
  for (i, xx) in xs-l.enumerate() { dot(xx, ys-mouse.at(i)) }
  ln((65, 221), (612, 292), t: 1.4pt)
  // 摇杆：右上（x 按 1..60 映射）
  for (i, xx) in xs-l.enumerate() {
    let xr = 612 + (xx - 65) * (1165 - 612) / (612 - 65)
    dot(xr, ys-joy.at(i))
  }
  ln((612, 260), (1165, 330), t: 1.4pt)

  // ---------- 步进键：左下 ----------
  let ys-step = (472, 492, 480, 488, 470, 486, 492, 474, 490, 484, 478, 492, 488, 505, 470, 492, 510, 488, 494, 505, 490, 498, 502, 500)
  let ys-key = (486, 470, 492, 466, 480, 468, 474, 488, 458, 490, 470, 480, 476, 462, 488, 490, 470, 478, 492, 480, 474, 482, 488, 496)
  for (i, xx) in xs-l.enumerate() { dot(xx, ys-step.at(i)) }
  ln((65, 462), (612, 560), t: 1.4pt)
  // 文本键：右下
  for (i, xx) in xs-l.enumerate() {
    let xr = 612 + (xx - 65) * (1165 - 612) / (612 - 65)
    dot(xr, ys-key.at(i))
  }
  ln((612, 470), (1165, 576), t: 1.4pt)
}, length: 1cm))
