// 图 11.43a 常见 TVS 二极管/阵列封装实物（矢量示意近似照片）
#import "./_kit.typ": *
#fig(398, 95, 12.0, u => {
  let dark = rgb("#3a3a3a")
  let mid = rgb("#555555")
  let g1 = rgb("#c8c8c8")
  // 黑色 IC 封装与引脚
  let ic(x, y, w, h, pins, vertical: false) = {
    rect(u, x, y, x + w, y + h, fill: dark, stroke: 0.5pt + ink, radius: 1.5pt)
    if vertical {
      for i in range(0, pins) {
        let yy = y + 4 + i * (h - 8) / (pins - 1)
        ln(u, (x - 5, yy), (x, yy), stroke: 1.0pt + g1)
        ln(u, (x + w, yy), (x + w + 5, yy), stroke: 1.0pt + g1)
      }
    } else {
      for i in range(0, pins) {
        let xx = x + 4 + i * (w - 8) / (pins - 1)
        ln(u, (xx, y - 4), (xx, y), stroke: 0.9pt + g1)
        ln(u, (xx, y + h), (xx, y + h + 4), stroke: 0.9pt + g1)
      }
    }
  }
  ic(50, 36, 44, 24, 6)
  ic(74, 52, 38, 20, 5)
  ic(110, 30, 18, 12, 3)
  ic(108, 50, 16, 10, 2)
  ic(144, 26, 26, 16, 5)
  ic(176, 32, 20, 12, 3)
  ic(202, 28, 24, 18, 5)
  ic(234, 24, 14, 10, 2)
  ic(262, 34, 42, 22, 8)
  ic(120, 66, 14, 10, 2)
  ic(152, 62, 34, 14, 6)
  ic(210, 58, 28, 12, 5)
  ic(252, 62, 18, 14, 4)
  ic(288, 52, 28, 16, 4)
  ic(326, 44, 26, 14, 3)
  ic(360, 40, 16, 12, 3)
  // 一排小引脚封装（SOT）
  for i in range(0, 5) {
    rect(u, 90 + i * 10, 44, 96 + i * 10, 50, fill: mid, stroke: 0.3pt + ink)
  }
})
