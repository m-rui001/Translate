// 图 K.22 闪烁电压波动术语：上为确定 U(t) 的直方图，下为相对电压波动 d(t)
#import "./_kit.typ": *

#fig(639, 668, 13.5, u => {
  let bl = rgb("#1f4e9c")
  let dk = rgb("#222222")
  let gy = rgb("#7a7a7a")
  let w = 0.9pt + dk
  // ================= 上：直方图 U(t) =================
  ln(u, (35, 279), (632, 279), stroke: w, mark: (end: "stealth", scale: 0.45, fill: dk))
  ln(u, (35, 279), (35, 38), stroke: w, mark: (end: "stealth", scale: 0.45, fill: dk))
  txt(u, 24, 16, [U(t)], size: 8pt)
  // 阶梯电平（x0, x1, y）
  let bins = (
    (37, 102, 46), (102, 135, 63), (135, 169, 92), (169, 203, 121),
    (203, 235, 125), (235, 269, 116), (269, 301, 105), (301, 334, 98),
    (334, 367, 89), (367, 400, 79), (400, 434, 79), (434, 467, 79),
    (467, 500, 79), (500, 534, 79),
  )
  for (x0, x1, y) in bins {
    ln(u, (x0, y), (x1, y), stroke: 1.5pt + bl)
    ln(u, (x1, y), (x1, 279), stroke: 1.3pt + bl)
  }
  ln(u, (37, 46), (37, 279), stroke: 1.3pt + bl)
  // 参考虚线
  ln(u, (37, 46), (604, 46), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  ln(u, (102, 125), (604, 125), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  ln(u, (400, 79), (604, 79), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  // 右侧 ΔU 标注箭头
  arr(u, (578, 61), (578, 46), col: gy, t: 0.7pt, both: true, scale: 0.35)
  txt(u, 588, 55, [ΔU#sub[c]], size: 8pt, anchor: "left")
  arr(u, (612, 125), (612, 46), col: gy, t: 0.7pt, both: true, scale: 0.35)
  txt(u, 605, 88, [ΔU#sub[max]], size: 8pt, anchor: "right")
  txt(u, 420, 68, [ΔU(t)], size: 8pt)
  // 时间轴标注
  arr(u, (38, 293), (69, 293), col: dk, t: 0.6pt, both: true, scale: 0.3)
  txt(u, 53, 306, "10毫秒", size: 6.5pt)
  txt(u, 102, 299, [t#sub[1]], size: 8pt)
  txt(u, 270, 299, [t#sub[2]], size: 8pt)
  txt(u, 400, 299, [t#sub[3]], size: 8pt)
  txt(u, 350, 331, "直方图来确定 $U(t)$", size: 8pt)
  // ================= 下：相对电压波动 d(t) =================
  ln(u, (35, 623), (632, 623), stroke: w, mark: (end: "stealth", scale: 0.45, fill: dk))
  ln(u, (35, 623), (35, 380), stroke: w, mark: (end: "stealth", scale: 0.45, fill: dk))
  txt(u, 28, 389, [U(t) / U#sub[n]], size: 7.5pt)
  let bins2 = (
    (37, 102, 396), (102, 135, 413), (135, 168, 442), (168, 202, 469),
    (202, 233, 476), (233, 267, 466), (267, 299, 456), (299, 330, 449),
    (330, 363, 440),
  )
  for (k, (x0, x1, y)) in bins2.enumerate() {
    ln(u, (x0, y), (x1, y), stroke: 1.5pt + bl)
    let yl = if k + 1 < bins2.len() { bins2.at(k + 1).at(2) } else { 429 }
    ln(u, (x1, y), (x1, yl), stroke: 1.3pt + bl)
  }
  // 最后一段平台 d(t)
  ln(u, (363, 429), (531, 429), stroke: 1.5pt + bl)
  // 参考虚线
  ln(u, (37, 396), (606, 396), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  ln(u, (531, 429), (606, 429), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  ln(u, (168, 469), (606, 469), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  // 时间虚线
  ln(u, (102, 396), (102, 623), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  ln(u, (202, 469), (202, 623), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  ln(u, (363, 429), (363, 623), stroke: 0.7pt + gy, dash: (4pt, 2pt))
  // 右侧 d 标注
  arr(u, (579, 413), (579, 396), col: gy, t: 0.7pt, both: true, scale: 0.35)
  txt(u, 589, 405, [d#sub[c]], size: 8pt, anchor: "left")
  arr(u, (612, 469), (612, 396), col: gy, t: 0.7pt, both: true, scale: 0.35)
  txt(u, 605, 436, [d#sub[max]], size: 8pt, anchor: "right")
  txt(u, 420, 419, [d(t)], size: 8pt)
  txt(u, 102, 640, [t#sub[1]], size: 8pt)
  txt(u, 202, 640, [t#sub[2]], size: 8pt)
  txt(u, 363, 640, [t#sub[3]], size: 8pt)
  txt(u, 350, 660, "相对电压波动 $d(t)$.", size: 8pt)
})
