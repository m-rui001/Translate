// 图 1.19 —— 正态分布的置信区间与对应 p 值
// 原图：figures/1.19.png（757×1037）
// 说明：红色钟形曲线为标准正态分布，青色水平线标出 ±1σ、±1.64σ、±1.96σ、
// ±2.58σ、±3.29σ 区间，并标注覆盖百分比与双侧 p 值。
#import "hug13_kit.typ": *

#fig(757, 1037, wcm: 9.6, (u, P) => {
  let cx = 333.0
  let sig = 75.0
  let base = 890.0
  let amp = 548.0
  let fy(k) = base - amp * calc.exp(-0.5 * k * k)

  // 红色正态曲线（μ=0，σ=1）
  curve(u, t => (cx + t * sig, base - amp * calc.exp(-0.5 * t * t)), -4.6, 4.6, n: 160, color: red, w: 1.6pt)

  // 基线与 x 轴刻度
  line(u, ((35, base), (700, base)), color: rgb("#333333"), w: 1.2pt)
  for k in (-4, -3, -2, -1, 1, 2, 3, 4) {
    let x = cx + k * sig
    line(u, ((x, base), (x, base + 6)), color: rgb("#333333"), w: 1.0pt)
  }
  let ticks = ((-4, "-4σ"), (-2, "-2σ"), (-1, "-σ"), (0, "μ"), (1, "σ"), (2, "2σ"), (4, "4σ"))
  for t in ticks {
    txt(u, cx + t.at(0) * sig, base + 26, t.at(1), size: 9.5pt)
  }

  // 各置信区间水平线与标注
  let rows = (
    (1.0, "1 σ", "68.3%", "p=0.1587"),
    (1.64, "1.64 σ", "90%", "p=0.05"),
    (1.96, "1.96 σ", "95%", "p=0.025"),
    (2.58, "2.58 σ", "99%", "p=0.005"),
    (3.29, "3.29σ", "99.9%", "p=0.0005"),
  )
  for r in rows {
    let k = r.at(0)
    let y = fy(k)
    line(u, ((cx - k * sig, y), (cx + k * sig, y)), color: cyan, w: 1.4pt)
    txt(u, cx - k * sig - 8, y - 3, r.at(1), size: 9.5pt, anchor: "east")
    txt(u, cx + k * sig + 8, y - 3, r.at(3), size: 9.5pt, anchor: "west")
    // 覆盖百分比放在区间内（最下面两行稍向上错开）
    let dy = if k > 2.4 { -22 } else { -16 }
    txt(u, cx, y + dy, r.at(2), size: 9.5pt)
  }
})
