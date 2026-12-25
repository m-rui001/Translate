// =====================================================================
// 图 12.2 —— 几种镁/铝合金的挤压速度–温度加工窗口图
// 原图:figures/fig_12_2.png(578×557)
// 纵轴为对数刻度挤压速度(1～100 m/min),横轴为温度(250～650 ℃);
// 左右两组斜线为不同合金的开裂/起皮/成形极限边界,虚线为 M1 临界线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 578
#let H = 557
#let wcm = 11.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

// 区间水平双向箭头（带文字）
#let span-arrow(xa, xb, y, col: black, th: 1.0pt, head: 8, wing: 3.2) = {
  draw.line(P(xa, y), P(xb, y), stroke: col + th)
  ln(((xa, y), (xa + head, y - wing), (xa + head, y + wing)), fill: col, stroke: none)
  ln(((xb, y), (xb - head, y - wing), (xb - head, y + wing)), fill: col, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 88
  let x1 = 546
  let y0 = 22
  let y1 = 480
  let X(T) = x0 + (T - 250) / 400 * (x1 - x0)
  let Y(v) = y1 - calc.log(v, base: 10) / 2 * (y1 - y0)

  // 坐标框
  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.6pt)
  // 温度刻度
  for (T, lab) in ((250, "250"), (350, "350"), (450, "450"), (550, "550"), (650, "650")) {
    let xx = X(T)
    draw.line(P(xx, y1), P(xx, y1 - 9), stroke: black + 1.3pt)
    draw.line(P(xx, y0), P(xx, y0 + 9), stroke: black + 1.3pt)
    txt(xx, y1 + 22, lab, size: 7.2pt)
  }
  // 速度对数刻度
  for (v, lab) in ((1, "1"), (10, "10"), (100, "100")) {
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + 9, yy), stroke: black + 1.3pt)
    draw.line(P(x1, yy), P(x1 - 9, yy), stroke: black + 1.3pt)
    txt(x0 - 9, yy, lab, size: 7.2pt, anchor: "east")
  }
  // 次刻度（2..9）
  for d in range(2, 10) {
    for dec in (1, 10) {
      let yy = Y(d * dec)
      draw.line(P(x0, yy), P(x0 + 5, yy), stroke: black + 0.9pt)
      draw.line(P(x1, yy), P(x1 - 5, yy), stroke: black + 0.9pt)
    }
  }
  txt((x0 + x1) / 2, y1 + 48, [温度（°C）], size: 7.7pt, weight: "bold")
  txt(30, (y0 + y1) / 2, [挤压速度（m/min）], size: 7.7pt, weight: "bold", rot: -90deg)

  // ---------- 左侧边界族（低温侧） ----------
  let gcol = rgb("#333333")
  // 最左细线（普通镁合金）
  ln(((94, 440), (128, 350), (170, 190), (196, 92)), stroke: gcol + 1.2pt)
  ln(((103, 478), (146, 372), (190, 230), (212, 108)), stroke: gcol + 1.2pt)
  ln(((118, 478), (170, 360), (222, 190), (238, 96)), stroke: gcol + 1.2pt)
  ln(((134, 478), (186, 360), (230, 220), (244, 130)), stroke: gcol + 1.2pt)
  // AZ 合金包络线（一组陡线）
  ln(((108, 478), (158, 322), (196, 140), (204, 74)), stroke: gcol + 1.4pt)
  ln(((152, 478), (196, 350), (225, 210), (238, 74)), stroke: gcol + 1.4pt)
  ln(((172, 478), (214, 340), (238, 230), (252, 92)), stroke: gcol + 1.4pt)
  // 中左斜线（AZ31 左界等）
  ln(((186, 478), (232, 300), (258, 160), (266, 96)), stroke: gcol + 1.4pt)
  ln(((205, 478), (240, 400), (258, 330)), stroke: gcol + 1.2pt)
  // 从约 350℃ 10 m/min 上升的 AZ61/ZK60 曲线
  ln(((236, 438), (258, 352), (272, 300), (284, 262)), stroke: gcol + 1.4pt)
  ln(((246, 428), (272, 355)), stroke: gcol + 1.2pt)
  // 中间倾斜曲线（AZ31 左界）
  ln(((258, 300), (300, 210), (334, 150), (360, 110)), stroke: gcol + 1.4pt)
  ln(((266, 312), (305, 225), (340, 165), (368, 126)), stroke: gcol + 1.2pt)
  // 右下降曲线（AZ31 右界）
  ln(((338, 160), (380, 240), (410, 330), (426, 430), (434, 478)), stroke: gcol + 1.4pt)
  ln(((330, 148), (376, 230), (408, 330), (424, 430), (432, 478)), stroke: gcol + 1.2pt)

  // ---------- 右侧边界族（高温侧） ----------
  // 右侧陡峭弯曲线群
  ln(((450, 96), (482, 180), (504, 290), (522, 390), (532, 478)), stroke: gcol + 1.4pt)
  ln(((460, 100), (492, 190), (514, 300), (530, 390), (540, 478)), stroke: gcol + 1.4pt)
  ln(((470, 86), (500, 180), (520, 290), (534, 380), (544, 478)), stroke: gcol + 1.2pt)
  ln(((520, 100), (528, 190), (534, 290), (540, 380), (546, 460)), stroke: gcol + 1.4pt)
  ln(((534, 106), (540, 200), (546, 300), (552, 400), (558, 478)), stroke: gcol + 1.2pt)
  // 虚线（M1 cosmetic 边界）
  ln(((452, 100), (474, 170), (492, 260), (506, 360), (514, 450), (516, 478)),
     stroke: gcol + 1.6pt)

  // ---------- 标注与双向箭头 ----------
  // M1 (cracking)
  rect(214, 28, 318, 50, fill: white, stroke: none)
  txt(226, 40, [M1（开裂）], size: 6.9pt, anchor: "west")
  draw.line(P(170, 42), P(210, 42), stroke: black + 1.1pt)
  ln(((170, 42), (179, 38), (179, 46)), fill: black, stroke: none)
  draw.line(P(310, 42), P(430, 42), stroke: black + 1.1pt)
  ln(((430, 42), (421, 38), (421, 46)), fill: black, stroke: none)
  // M1 (cosmetic)
  rect(214, 53, 318, 75, fill: white, stroke: none)
  txt(226, 64, [M1（表面合格）], size: 6.9pt, anchor: "west")
  draw.line(P(170, 66), P(210, 66), stroke: black + 1.1pt)
  ln(((170, 66), (179, 62), (179, 70)), fill: black, stroke: none)
  draw.line(P(310, 66), P(438, 66), stroke: black + 1.1pt)
  ln(((438, 66), (429, 62), (429, 70)), fill: black, stroke: none)
  // ZM21
  span-arrow(198, 430, 100)
  rect(264, 90, 304, 110, fill: white, stroke: none)
  txt(284, 100, [ZM21], size: 6.9pt)
  // AA6063（细灰箭头，跨度大）
  span-arrow(160, 500, 152, col: rgb("#888888"), th: 1.0pt)
  rect(296, 142, 348, 162, fill: white, stroke: none)
  txt(322, 152, [AA6063], size: 6.9pt, fill: rgb("#777777"))
  // AZ31
  span-arrow(188, 416, 196)
  rect(270, 186, 314, 206, fill: white, stroke: none)
  txt(292, 196, [AZ31], size: 6.9pt)
  // AZ61
  span-arrow(196, 300, 348)
  rect(222, 338, 266, 358, fill: white, stroke: none)
  txt(244, 348, [AZ61], size: 6.9pt)
  // ZK60
  span-arrow(206, 336, 408)
  rect(248, 398, 292, 418, fill: white, stroke: none)
  txt(270, 408, [ZK60], size: 6.9pt)
})
