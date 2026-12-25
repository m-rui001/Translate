// 图 11.3：左：τ 的密度（黑）与随机化检验的临界值分区（红斜线）；右：Severity 随 Δ 的 S 曲线
#set page(width: 14cm, height: 14cm * 796 / 1414, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1414
#let H = 796
#let u = 14cm / W

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // ================= 左面板 =================
  // 黑色密度曲线（按原图采样）
  let black = ((170, 274), (180, 225), (190, 182), (200, 146), (210, 119), (220, 103), (230, 99), (236, 100), (240, 106), (250, 125), (260, 155), (270, 194), (280, 239), (290, 290), (300, 338), (310, 390), (320, 448), (333, 520))
  spline(u, black, color: ink, thick: 1.4pt)
  // 红色斜线填充区（在 x=333 处开始，基线 y=620）
  let redtop = ((333, 550), (340, 561), (350, 539), (360, 513), (370, 481), (380, 440), (390, 396), (400, 350), (410, 300), (420, 250), (430, 205), (440, 164), (450, 131), (460, 109), (470, 99), (480, 100), (490, 112), (500, 135), (510, 169), (520, 212), (530, 257), (540, 308), (550, 357), (560, 403), (570, 446), (580, 483), (590, 517), (597, 540))
  // 红斜线（竖线密排近似）
  for x in range(334, 597) {
    if calc.rem(x - 334, 4) != 0 { continue }
    // 按分段线性求曲线上边界
    let yt = 620
    for i in range(0, redtop.len() - 1) {
      let (xa, ya) = redtop.at(i)
      let (xb, yb) = redtop.at(i + 1)
      if x >= xa and x < xb {
        let t = (x - xa) / (xb - xa)
        yt = ya + (yb - ya) * t
      }
    }
    seg(u, x, yt, x, 620, color: rgb("#E4341E"), thick: 0.9pt)
  }
  // 红色区的外轮廓（黑线，底边红线）
  poly(u, redtop, color: ink, thick: 1.3pt)
  seg(u, 333, 620, 597, 620, color: rgb("#E4341E"), thick: 1.3pt)
  // 黑色曲线在 [333,597] 之外的基线段
  seg(u, 170, 620, 333, 620, color: ink, thick: 1.2pt)
  seg(u, 597, 620, 640, 620, color: ink, thick: 1.2pt)
  // 临界线（虚线）与标注
  seg(u, 333, 82, 333, 620, color: ink, thick: 1.2pt, dash: "dashed")
  lbl(u, 308, 88, [×], size: 9pt)
  lbl(u, 312, 155, [$tau_(1 - alpha)$], size: 11pt, rot: -90deg)

  rect(u, 146, 78, 679, 642, fill: none, color: ink, thick: 1.3pt)
  for (x, s) in ((228.5, "0"), (351.5, "20"), (474, "40"), (597, "60")) {
    seg(u, x, 642, x, 654, color: ink, thick: 1.1pt)
    lbl(u, x, 688, s, size: 10.5pt)
  }
  for (y, s) in ((81, "0.04"), (216, "0.03"), (350.5, "0.02"), (485.5, "0.01"), (620, "0.00")) {
    seg(u, 134, y, 146, y, color: ink, thick: 1.1pt)
    lbl(u, 124, y + 1, s, size: 10.5pt, anchor: "east")
  }
  lbl(u, 50, 360, [密度], size: 11.5pt, rot: -90deg)
  lbl(u, 420, 745, [$tau$], size: 11.5pt)

  // ================= 右面板 =================
  let sc = ((872, 573), (892, 554), (912, 530), (932, 502), (952, 469), (972, 432), (992, 392), (1012, 351), (1032, 311), (1052, 272), (1072, 237), (1092, 206), (1112, 179), (1132, 157), (1152, 140), (1172, 127), (1192, 118), (1212, 111), (1232, 106), (1252, 103), (1272, 101), (1300, 100), (1364, 100))
  spline(u, sc, color: ink, thick: 1.8pt)
  seg(u, 1008, 78, 1008, 642, color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, 852, 203.5, 1385, 203.5, color: ink, thick: 1.1pt, dash: (6pt, 3pt, 1pt, 3pt))
  seg(u, 852, 620, 1060, 620, color: ink, thick: 1.1pt, dash: (1pt, 2.6pt))
  lbl(u, 884, 497, [p 值], size: 10.5pt, anchor: "west")

  rect(u, 852, 78, 1385, 642, fill: none, color: ink, thick: 1.3pt)
  for (x, s) in ((872.5, "0"), (971, "10"), (1069, "20"), (1167.5, "30"), (1266, "40"), (1364, "50")) {
    seg(u, x, 642, x, 654, color: ink, thick: 1.1pt)
    lbl(u, x, 688, s, size: 10.5pt)
  }
  for (y, s) in ((99.5, "1.0"), (203.5, "0.8"), (308, "0.6"), (412, "0.4"), (516, "0.2"), (620, "0.0")) {
    seg(u, 840, y, 852, y, color: ink, thick: 1.1pt)
    lbl(u, 830, y + 1, s, size: 10.5pt, anchor: "east")
  }
  lbl(u, 768, 360, [严重性], size: 11.5pt, rot: -90deg)
  lbl(u, 1110, 745, [$Delta$], size: 11.5pt)
})
