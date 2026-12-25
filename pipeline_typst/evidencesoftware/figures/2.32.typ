// 图 2.32 —— 问题时长（天）与正确率的关系（散点图，横轴对数）
// 原图：figures/2.32.png（764×748）
// 说明：红色为强制选择（4 个选项），青色为开放回答；横轴为问题时长（天）。
#import "hug13_kit.typ": *

#fig(764, 748, wcm: 12.0, (u, P) => {
  let X = logmap(1, 500, 140, 745)
  let Y = lin(0.145, 0.85, 662, 22)
  // 红色：强制选择（4 个选项）—— 按对数时长分布生成确定性散点
  for i in range(150) {
    let t = i / 149
    let lx = calc.log(1.5, base: 10) + (calc.log(330, base: 10) - calc.log(1.5, base: 10)) * (t * t * 0.6 + t * 0.4)
    let x = calc.pow(10, lx)
    let base-y = 0.78 - 0.20 * (lx - calc.log(1.5, base: 10)) / 2.2
    let spread = 0.02 + 0.035 * (lx / calc.log(330, base: 10))
    let y = base-y + spread * (calc.sin(i * 2.31) * 0.7 + calc.cos(i * 4.17) * 0.5)
    mark(u, "plus", X(x), Y(y), s: 6, color: red, w: 1.5pt)
  }
  // 青色：开放回答
  for i in range(150) {
    let t = i / 149
    let lx = (calc.log(500, base: 10)) * (t * t * 0.55 + t * 0.45)
    let x = calc.pow(10, lx)
    let base-y = 0.64 - 0.36 * (lx / calc.log(500, base: 10))
    let spread = 0.025 + 0.055 * (lx / calc.log(500, base: 10))
    let y = base-y + spread * (calc.sin(i * 2.57 + 0.8) * 0.7 + calc.cos(i * 3.71) * 0.5)
    mark(u, "plus", X(x), Y(y), s: 6, color: cyan, w: 1.5pt)
  }

  xaxis(u, 140, 745, 662, X, ticks: (1, 2, 5, 10, 20, 50, 100), fs: 8.5pt, tick: 9)
  yaxis(u, 140, 22, 662, Y, ticks: (0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8),
    labels: ("0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8"), fs: 19pt, tick: 9)
  txt(u, 430, 718, [问题时长（天）], size: 11pt)
  txt(u, 48, 340, [正确], size: 11pt, rot: -90deg)

  // 左下图例（与原图一致：色块 + 文字）
  swatch(u, 160, 512, 28, fill: red, color: ink, w: 1.9pt)
  txt(u, 270, 530, [强制选择：4 个选项], size: 9.75pt, anchor: "west")
  swatch(u, 160, 556, 28, fill: cyan, color: ink, w: 1.9pt)
  txt(u, 225, 574, [开放], size: 9.75pt, anchor: "west")
})
