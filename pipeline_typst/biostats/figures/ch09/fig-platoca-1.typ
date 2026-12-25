#import "../_vec_common.typ": *
// 柏拉图著作对应分析：Dim1 vs Dim2（蓝点词汇，红色三角作者）
#fig(640, 720, 10 / 640, P => {
  gpanel(P, 70, 30, 580, 640, xg: (110, 260, 410, 560), yg: (70, 195, 325, 455, 590))
  draw.line(P(330, 30), P(330, 640), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(70, 360), P(580, 360), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  let blue = rgb("#0000ee")
  // 蓝色词汇点（大量 "-u" 形态标签）
  let words = (
    ("-u-uu-", 370, 45), ("-u-uu-", 380, 70), ("-u-u-", 390, 100), ("-u-u-", 400, 135), ("-u-uu-", 385, 155),
    ("-u-uu-", 415, 90), ("-u-u", 470, 170), ("-u-u-", 330, 220), ("-u-uu-", 290, 240), ("-u-uu-", 280, 310),
    ("-uuu-u", 190, 300), ("-u-uu-", 240, 285), ("-u-uu-", 260, 330), ("-u-uu-", 300, 330), ("-u-uu-", 320, 345),
    ("-u-u-", 440, 300), ("-u-uu-", 430, 345), ("-uu-u-", 250, 380), ("-u-uu-", 290, 385), ("-u-uu-", 320, 395),
    ("-u-uu-", 345, 385), ("-u-uu-", 370, 390), ("-u-uu-", 300, 420), ("-u-uu-", 330, 440),
    ("-u-uu-", 350, 460), ("-u-uu-", 370, 470), ("-u-uu-", 300, 490), ("-u-uu-", 340, 505),
    ("-u-uu-", 270, 530), ("-u-uu-", 310, 545), ("-u-uu-", 360, 540), ("-u-uu-", 420, 515),
    ("-u-uu-", 455, 480), ("-u-uu-", 520, 530), ("-u-uu-", 520, 550), ("-uuu-", 540, 490),
    ("-u-uu-", 460, 430), ("-u-uu-", 520, 440), ("-u-uu-", 530, 305), ("-u-uu-", 170, 400),
  )
  for (s, x, y) in words {
    draw.circle(P(x, y + 4), radius: 2.2pt, fill: blue, stroke: none)
    t(P, x, y, s, size: 8pt, fill: blue, anchor: "center")
  }
  // 红色作者名（三角标记）
  let red = rgb("#ee0000")
  for (s, x, y) in (("Tim", 190, 255), ("Soph", 245, 320), ("Crit", 355, 315), ("Rep", 415, 175),
    ("Pol", 290, 520), ("Laws", 430, 580)) {
    t(P, x, y, s, size: 9pt, fill: red, anchor: "center")
    draw.line(P(x + 26, y + 2), P(x + 20, y + 12), P(x + 32, y + 12), closed: true, fill: red, stroke: none)
  }
  t(P, 330, 690, [Dim2 (16%)], size: 9pt, anchor: "center")
  t(P, 30, 350, [Dim1 (68.8%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((130, [-0.4]), (260, [-0.2]), (390, [0.0]), (520, [0.2])) { t(P, x, 665, s, size: 8pt, anchor: "center") }
  for (y, s) in ((270, [0.2]), (400, [0.0]), (540, [-0.2])) { t(P, 60, y, s, size: 8pt, anchor: "end") }
})
