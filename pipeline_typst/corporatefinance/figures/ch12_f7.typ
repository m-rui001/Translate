// 图 12.7 股票市场表现与金融危机，1900—2020 年（月度实际股票回报）
#import "../cf_common.typ": *

#fig(685, 552, {
  let x0 = 64
  let x1 = 660
  let ytop = 40
  let ybot = 480
  tc(360, 16, "标普综合指数月度历史实际股票收益（1900—2020 年）", size: 13, weight: "bold")
  for v in range(-30, 31, step: 10) {
    let y = ym(v, -30, 30, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 11, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1)
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  tc(28, 260, "实际股票收益", size: 12, anchor: "west")
  let zero = ym(0, -30, 30, ytop, ybot)
  // 1452 个月的近似回报：确定性公式生成但目视符合原图分布；1932 年见极端峰值
  let n = 1452
  for i in range(n) {
    let yr = 1900 + i / 12
    let x = xm(i, 0, n, x0, x1)
    let base = 3.5 * calc.sin(i * 0.73) + 2.2 * calc.sin(i * 1.91 + 1) + 1.5 * calc.sin(i * 0.37 + 2)
    let crash = if yr >= 1929.5 and yr < 1933 { -8 * calc.sin((yr - 1929.5) * 2.4) } else { 0 }
    let v = if yr >= 1932.0 and yr < 1932.8 { 26 * calc.sin((yr - 1932.0) * 3.6) } else if yr >= 1932.8 and yr < 1933.3 { -24 * calc.sin((yr - 1932.8) * 3.6) } else if yr >= 1937.5 and yr < 1938.5 { -13 * calc.sin((yr - 1937.5) * 3.6) } else { base + crash }
    let y1 = ym(v, -30, 30, ytop, ybot)
    line(x, zero, x, y1, color: rgb("#7f7f7f"), w: 0.7)
  }
  for yr in range(1900, 2021, step: 10) {
    let x = xm(yr - 1900, 0, n, x0, x1)
    tc(x, ybot + 18, str(yr), size: 11)
  }
  // 事件标注框
  let box(x, y, w, h, s) = {
    rect(x, y, w, h, fill: white, stroke: 1, color: rgb("#404040"))
    tb(x + w / 2, y + h / 2, w - 6, s, size: 10)
  }
  box(128, 500, 160, 26, [1929：大崩盘])
  box(398, 404, 150, 24, [1987：黑色星期一])
  box(500, 372, 150, 24, [2000：互联网泡沫])
  box(505, 432, 160, 28, [2008：金融危机])
  box(516, 484, 150, 44, [2020：新冠疫情])
})
