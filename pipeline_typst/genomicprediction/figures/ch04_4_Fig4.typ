// 图 4.4：k = 5 时互补子集的 k 折交叉验证示意图
#import "../fig_common.typ": *
#let W = 1381
#let H = 814
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cell(x1, x2, y1, y2, lab, fill: white) = {
    rect(P, x1, y1, x2, y2, fill: fill, stroke: black, w: 1.2pt)
    if lab != "" {
      draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(font: sans-font, size: 14pt, lab), anchor: "center", padding: 0pt)
    }
  }
  // 顶部 Data
  cell(150, 710, 8, 95, "数据")
  // 块状向下箭头
  poly(P, ((400, 105), (450, 105), (450, 130), (475, 130), (425, 182), (375, 130), (400, 130)), fill: white, stroke: black, w: 1.4pt, close: true)
  let rows = (
    ("Fold 1", ((150, 580, "TRN"), (580, 710, "TST"))),
    ("Fold 2", ((150, 455, "TRN"), (455, 580, "TST"), (580, 710, "TRN"))),
    ("Fold 3", ((150, 330, "TRN"), (330, 455, "TST"), (455, 710, "TRN"))),
    ("Fold 4", ((150, 255, "TRN"), (255, 330, "TST"), (330, 710, "TRN"))),
    ("Fold 5", ((150, 255, "TST"), (255, 710, "TRN"))),
  )
  for (i, row) in rows.enumerate() {
    let (lab, segs) = row
    let y1 = 190 + i * 124
    let y2 = y1 + 88
    draw.content(P(65, (y1 + y2) / 2), text(font: sans-font, size: 14pt, lab), anchor: "center", padding: 0pt)
    for (a, b, t) in segs {
      cell(a, b, y1, y2, t)
    }
    // 虚线箭头到平均框
    draw.line(P(710, (y1 + y2) / 2), P(915, 495), stroke: (paint: black, thickness: 0.9pt, dash: (4pt, 3pt)))
    poly(P, ((905, 484), (922, 495), (905, 506)), fill: black, stroke: none, close: true)
  }
  // 平均框
  cell(918, 1375, 460, 530, "AVERAGE")
  poly(P, ((1120, 542), (1170, 542), (1170, 575), (1195, 575), (1145, 625), (1095, 575), (1120, 575)), fill: white, stroke: black, w: 1.4pt, close: true)
  draw.content(P(1145, 682), text(font: sans-font, size: 14pt, "Final measure of"), anchor: "center", padding: 0pt)
  draw.content(P(1145, 725), text(font: sans-font, size: 14pt, "model performance"), anchor: "center", padding: 0pt)
})
