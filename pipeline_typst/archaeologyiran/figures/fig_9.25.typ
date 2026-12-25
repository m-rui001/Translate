// =====================================================================
// 图 9.25 —— 两件动物纹印章（侧视与印面）
// 原图：figures/fig_9.25.jpg（477×757）
// 上：方形印章，印面刻 symmetric 鸟/兽纹；左侧为薄侧面与穿孔。
// 下：圆顶印章，印面为双层拱门/列柱纹；右侧为侧面。
// 附比例短线（原图未标数值）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 477
#let H = 757
#let u = 10.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let paper = rgb("#f6f6f6")
#let thin = (paint: ink, thickness: 0.6pt)
#let lw = (paint: ink, thickness: 1.1pt)

// 鳞片/网格填充
#let scales(x1, y1, x2, y2, rows: 8, cols: 6) = {
  let dx = (x2 - x1) / cols
  let dy = (y2 - y1) / rows
  for j in range(rows) {
    for i in range(cols) {
      let x = x1 + i * dx + if calc.even(j) { 0 } else { dx / 2 }
      let y = y1 + j * dy
      if x + dx <= x2 {
        draw.line(P(x, y + dy), P(x + dx / 2, y + dy * 0.25), P(x + dx, y + dy), stroke: (paint: ink, thickness: 0.45pt))
      }
    }
  }
}
// 拱门/列柱
#let arch(x1, x2, y1, y2, n: 4) = {
  let w = (x2 - x1) / n
  for i in range(n) {
    let a = x1 + i * w
    let b = a + w
    draw.rect(P(a + 4, y1 + 26), P(b - 4, y2), stroke: thin)
    draw.line(P(a + 2, y1 + 26), P(a + 2, y2), stroke: lw)
    draw.line(P(b - 2, y1 + 26), P(b - 2, y2), stroke: lw)
    // 拱顶
    draw.line(P(a + 2, y1 + 26), P(a + w * 0.3, y1 + 8), P(a + w * 0.5, y1), P(a + w * 0.7, y1 + 8), P(b - 2, y1 + 26), stroke: lw)
    // 内部小框
    draw.rect(P(a + w * 0.35, y1 + 44), P(b - w * 0.35, y1 + 70), stroke: thin)
    for k in range(3) { draw.line(P(a + w * 0.35 + k * 8, y1 + 44), P(a + w * 0.35 + k * 8, y1 + 70), stroke: thin) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上：方形动物纹印章 =================
  // 侧面（左）
  draw.line(P(18, 22), P(38, 24), P(44, 44), P(42, 330), P(32, 340), P(16, 330), P(14, 50), close: true, fill: paper, stroke: lw)
  draw.line(P(18, 22), P(28, 34), P(36, 24), stroke: thin)
  draw.line(P(22, 74), P(38, 76), stroke: thin); draw.line(P(22, 82), P(38, 84), stroke: thin)
  draw.rect(P(22, 150), P(38, 190), stroke: thin)

  // 印面轮廓（圆角梯形）
  draw.line(P(552, 300), P(566, 82), P(584, 52), P(616, 32), P(652, 34), P(690, 62), P(708, 100), P(718, 300), close: true, fill: rgb("#fafafa"), stroke: lw)
  // 顶部两个高圆
  draw.line(P(500, 28), P(500, 60), stroke: (paint: ink, thickness: 0.6pt))
  // 鸟/神兽：双头相对（大圆内）
  draw.circle(P(640, 174), radius: 86 * u, stroke: lw)
  // 左右鸟头/蛇首
  draw.line(P(566, 172), P(590, 150), P(610, 158), P(606, 178), P(588, 190), P(574, 184), close: true, stroke: lw)
  draw.line(P(714, 172), P(690, 150), P(670, 158), P(674, 178), P(692, 190), P(706, 184), close: true, stroke: lw)
  draw.circle(P(598, 166), radius: 3 * u, fill: ink, stroke: none); draw.circle(P(682, 166), radius: 3 * u, fill: ink, stroke: none)
  // 中央菱形鸟喙/眼
  draw.circle(P(640, 186), radius: 8 * u, stroke: thin)
  draw.line(P(616, 184), P(640, 176), P(664, 184), stroke: lw)
  // 颈部鳞片带
  draw.line(P(582, 210), P(622, 200), P(640, 216), P(658, 200), P(698, 210), stroke: lw)
  for i in range(5) { draw.line(P(588 + i * 22, 210), P(594 + i * 22, 224), stroke: thin) }
  // 中央盾形鳞片区（下方）
  draw.line(P(600, 230), P(640, 244), P(680, 230), P(690, 260), P(680, 290), P(660, 316), P(640, 330), P(620, 316), P(600, 290), P(590, 260), close: true, stroke: lw)
  scales(602, 246, 678, 322, rows: 8, cols: 6)
  // 两侧翼/卷云
  for (x, y, r) in ((566, 250, 18), (714, 250, 18), (584, 270, 14), (696, 270, 14)) { draw.circle(P(x, y), radius: r * u, stroke: thin) }
  // 斜线
  for i in range(5) { draw.line(P(560 + i * 8, 226), P(576 + i * 8, 210), stroke: thin); draw.line(P(704 + i * 8, 226), P(720 + i * 8, 210), stroke: thin) }

  // ================= 下：圆顶列柱印章 =================
  // 印面（圆顶梯形）
  draw.line(P(280, 756), P(282, 520), P(296, 490), P(330, 466), P(382, 462), P(430, 482), P(454, 520), P(456, 756), close: true, fill: rgb("#fafafa"), stroke: lw)
  // 顶部大拱
  draw.line(P(300, 520), P(316, 488), P(352, 470), P(390, 474), P(420, 496), P(436, 524), stroke: lw)
  // 中间横带（锯齿）
  for y in (596, 636) {
    draw.line(P(284, y), P(454, y), stroke: lw)
    for i in range(12) { draw.line(P(290 + i * 14, y), P(298 + i * 14, y + 10), P(306 + i * 14, y), stroke: thin) }
  }
  // 上排拱门
  arch(292, 446, 500, 590, n: 5)
  // 下排拱门
  arch(284, 454, 642, 752, n: 5)
  // 侧线
  for i in range(8) { draw.line(P(286 + i * 22, 548), P(292 + i * 22, 554), stroke: thin) }

  // 比例短线
  draw.line(P(30, 45), P(52, 45), stroke: lw)
  draw.line(P(30, 95), P(52, 95), stroke: lw)
  draw.line(P(120, 45), P(120, 65), stroke: lw)
})