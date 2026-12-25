// 图 1.13 —— 谱聚类/图划分的格点示意（两个图中的蓝色格块与红点）
// 原图：figures/1.13.png（742×383）
// 说明：左右两个黄色圆盘上叠加方格网；蓝色格表示选定区域，红点为图中心。
#import "hug13_kit.typ": *

#fig(742, 383, wcm: 12.0, (u, P) => {
  let gx = (19, 65, 111, 157, 203, 249, 295, 341, 387, 433, 479, 525, 571, 617, 663, 709)
  let gy = (15, 61, 107, 153, 199, 245, 291, 337, 383)
  let cell = 46

  // 以格网索引填充蓝色单元格
  let fill-cell(xi, yi) = {
    let x = gx.at(xi)
    let y = gy.at(yi)
    rect(u, x, y, x + cell, y + cell, fill: rgb("#1a1aff"), color: rgb("#1a1aff"), w: 0pt)
  }
  // 左图：黄色圆 + 蓝色块
  circle(u, 185, 190, 147, fill: yellow, color: ink, w: 1.8pt)
  for yi in (1, 2, 3, 4, 5) {
    for xi in range(0, gx.len() - 1) {
      let cx = gx.at(xi) + 23
      let cy = gy.at(yi) + 23
      let dist = calc.sqrt((cx - 185) * (cx - 185) + (cy - 190) * (cy - 190))
      if dist < 145 {
        // 图内蓝色区域：保留贴合圆形的阶梯块
        if (yi == 1 and xi >= 2 and xi <= 4) or (yi == 2 and xi >= 1 and xi <= 5) or (yi == 3 and xi >= 1 and xi <= 5) or (yi == 4 and xi >= 1 and xi <= 5) or (yi == 5 and xi >= 2 and xi <= 4) {
          fill-cell(xi, yi)
        }
      }
    }
  }
  // 右图：黄色圆 + 蓝色块（近似十字/立柱形）
  circle(u, 560, 190, 147, fill: yellow, color: ink, w: 1.8pt)
  let right-cells = (
    (10, 1), (11, 1), (12, 1),
    (11, 2), (12, 2),
    (9, 3), (10, 3), (11, 3), (12, 3),
    (9, 4), (10, 4), (11, 4), (12, 4),
    (10, 5), (11, 5), (12, 5),
    (10, 6),
  )
  for c in right-cells {
    let xi = c.at(0)
    let yi = c.at(1)
    let x = gx.at(xi)
    let y = gy.at(yi)
    rect(u, x, y, x + cell, y + cell, fill: rgb("#1a1aff"), color: rgb("#1a1aff"), w: 0pt)
  }
  // 灰色网格线覆盖在圆盘之上
  for x in gx {
    line(u, ((x, 15), (x, 370)), color: rgb("#b0b0b0"), w: 1.3pt)
  }
  for y in gy {
    line(u, ((19, y), (709, y)), color: rgb("#b0b0b0"), w: 1.3pt)
  }
  // 重新描黑圆轮廓，并画中心红点
  circle(u, 185, 190, 147, fill: none, color: ink, w: 2.0pt)
  circle(u, 560, 190, 147, fill: none, color: ink, w: 2.0pt)
  dot(u, 185, 190, r: 6, color: red)
  dot(u, 560, 190, r: 6, color: red)
})
