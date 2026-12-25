// 图 2.64 —— 九根数值条（3×3 网格，每根下方标注数值）
// 原图：figures/2.64.png（588×683）
// 说明：橙红色竖条高度与所标数值成正比。
#import "hug13_kit.typ": *

#fig(588, 683, wcm: 10.0, (u, P) => {
  let col = rgb("#d95f3a")
  // (x 中心, 行基准 y, 数值)
  let items = (
    (46, 140, 3.75), (297, 140, 4.25), (555, 140, 3.00),
    (46, 365, 5.00), (297, 365, 4.00), (555, 365, 6.50),
    (46, 655, 6.25), (297, 655, 8.00), (555, 655, 6.75),
  )
  for it in items {
    let x = it.at(0)
    let yb = it.at(1)
    let v = it.at(2)
    let h = v * 24
    rect(u, x - 6, yb - h, x + 6, yb, fill: col, color: col, w: 0pt)
    txt(u, x, yb + 30, str(v), size: 9.5pt)
  }
})
