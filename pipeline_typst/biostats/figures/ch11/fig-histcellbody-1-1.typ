#import "../_vec_common.typ": *
// 细胞体图像直方图：166600 像素，强度分布主峰在 -3.53 附近
#fig(640, 528, 10 / 640, P => {
  draw.rect(P(0, 0), P(640, 528), fill: white, stroke: none)
  draw.rect(P(120, 110), P(590, 400), fill: white, stroke: (paint: black, thickness: 1.2pt))
  t(P, 230, 65, [图像直方图：166600 像素], size: 12pt, weight: "bold")
  let xs = (180, 250, 320, 390, 460, 530)
  let ys = (125, 160, 205, 250, 300, 360, 400)
  let xi = (130, 0.0)
  // 阶梯状直方图（强度值集中在 -3.55..-3.45，长尾到 -3.1）
  let vals = ((130, 385, 2), (143, 385, 15), (156, 385, 100), (169, 385, 70), (182, 385, 120), (195, 385, 28),
    (208, 385, 8), (221, 385, 3), (250, 385, 2), (300, 385, 1.5), (400, 385, 1.0), (520, 385, 0.8))
  for (i, (x, ybase, v)) in vals.enumerate() {
    let x2 = if i + 1 < vals.len() { vals.at(i + 1).at(0) } else { 580 }
    let h = v * 2.4
    draw.rect(P(x, ybase - h), P(x2, ybase), fill: white, stroke: (paint: black, thickness: 1.2pt))
  }
  // 刻度与标签
  for (x, s) in ((180, [-3.6]), (250, [-3.5]), (320, [-3.4]), (390, [-3.3]), (460, [-3.2]), (530, [-3.1])) {
    t(P, x, 428, s, size: 9pt, anchor: "center")
  }
  for (y, s) in ((400, [0]), (300, [10000]), (205, [25000])) { t(P, 108, y, s, size: 8pt, anchor: "end", rot: -90deg) }
  t(P, 355, 465, [Intensity], size: 11pt, anchor: "center")
  t(P, 45, 255, [计数], size: 11pt, anchor: "center", rot: -90deg)
})
