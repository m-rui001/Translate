// 图 18.3 收购方的价值创造（价值创造=收到的价值−支付的价格）
#import "../cf_common.typ": *

#fig(685, 373, {
  let dgreen = rgb("#4e8a3e")
  let green = rgb("#00b050")
  let lgreen = rgb("#c6e0b4")
  let red = rgb("#e03020")
  let lred = rgb("#f8cbad")
  let box(x, y, w, h, s, fill, size: 13) = {
    rect(x, y, w, h, fill: fill, stroke: none)
    tb(x + w / 2, y + h / 2, w - 12, s, size: size)
  }
  box(2, 182, 208, 82, [为收购方创造的价值], dgreen, size: 14)
  // 减号
  rect(282, 196, 52, 20, fill: red, stroke: 0.8, color: black)
  // 两个中间框
  box(284, 90, 160, 72, [收到的价值], green, size: 15)
  box(284, 266, 160, 72, [支付的价格], red, size: 15)
  // 右侧四个框
  let rx = 494
  let rw = 190
  box(rx, 2, rw, 76, [目标公司独立价值], lgreen, size: 14)
  box(rx, 118, rw, 80, [业绩改善的价值], lgreen, size: 14)
  box(rx, 238, rw, 64, [目标公司市场价值], lred, size: 14)
  box(rx, 320, rw, 48, [收购溢价], lred, size: 14)
  // 加号
  tc(rx - 20, 108, "+", size: 20, weight: "bold")
  tc(rx - 20, 258, "+", size: 20, weight: "bold")
  // 连线
  line(210, 210, 284, 126, color: rgb("#404040"), w: 1.4)
  line(210, 236, 284, 302, color: rgb("#404040"), w: 1.4)
  line(444, 126, rx, 40, color: rgb("#404040"), w: 1.4)
  line(444, 132, rx, 156, color: rgb("#404040"), w: 1.4)
  line(444, 302, rx, 270, color: rgb("#404040"), w: 1.4)
  line(444, 308, rx, 300, color: rgb("#404040"), w: 1.4)
})
