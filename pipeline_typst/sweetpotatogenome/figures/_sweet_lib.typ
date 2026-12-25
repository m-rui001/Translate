// 甘薯基因组各统计图的共用绘图函数
#import "@preview/cetz:0.5.3": draw
#let pr(i, k) = {
  let v = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  v - calc.floor(v)
}
#let ink = rgb(40, 40, 40)
// 随机散点簇（确定性），用于模拟高密度 SNP 点云
#let cloud(P, u, x0, x1, ybase, amp, n, seed, col, r: 1.0) = {
  for k in range(0, n) {
    let x = x0 + pr(k, seed) * (x1 - x0)
    let y = ybase + amp * pr(k, seed + 1) * (0.3 + 0.7 * pr(k, seed + 2))
    draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)
  }
}
// 面板标签 (a)(b)
#let panel(P, x, y, s) = draw.content(P(x, y), text(size: 13pt, weight: "bold")[#s], anchor: "west")
