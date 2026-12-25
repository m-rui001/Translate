#import "../_vec_common.typ": *
// 蚊虫图像强度直方图：1332800 像素
#fig(640, 528, 10 / 640, P => {
  draw.rect(P(0, 0), P(640, 528), fill: white, stroke: none)
  draw.rect(P(125, 80), P(605, 360), fill: white, stroke: (paint: black, thickness: 1.2pt))
  t(P, 230, 45, [Image histogram: 1332800 pixels], size: 12pt, weight: "bold")
  // 阶梯直方图：主峰约 0.2，长尾到 1.0
  let vals = ((130, 355, 2), (150, 355, 15), (172, 355, 75), (190, 355, 95), (205, 355, 30), (222, 355, 10),
    (250, 355, 6), (300, 355, 5), (360, 355, 4.5), (430, 355, 4), (520, 355, 3.6), (580, 355, 3.2), (595, 355, 8))
  for (i, (x, ybase, v)) in vals.enumerate() {
    let x2 = if i + 1 < vals.len() { vals.at(i + 1).at(0) } else { 600 }
    let h = v * 2.7
    draw.rect(P(x, ybase - h), P(x2, ybase), fill: white, stroke: (paint: black, thickness: 1.2pt))
  }
  for (x, s) in ((145, [0.0]), (235, [0.2]), (330, [0.4]), (425, [0.6]), (520, [0.8]), (610, [1.0])) {
    t(P, x, 392, s, size: 11pt, anchor: "center")
  }
  for (y, s) in ((355, [0]), (290, [50000]), (220, [100000])) { t(P, 112, y, s, size: 9pt, anchor: "end", rot: -90deg) }
  t(P, 365, 450, [Intensity], size: 13pt, anchor: "center")
  t(P, 50, 220, [计数], size: 13pt, anchor: "center", rot: -90deg)
})
