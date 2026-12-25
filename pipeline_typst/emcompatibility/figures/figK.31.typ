// 图 K.31 电快速瞬变脉冲群波形：单脉冲、脉冲群（75 个脉冲/包）与脉冲群周期
#import "./_kit.typ": *

#fig(549, 355, 13.0, u => {
  let bl = rgb("#1f4e9c")
  let dk = rgb("#222222")
  let gy = rgb("#777777")
  // ================= 上：单脉冲序列 =================
  ln(u, (18, 100), (540, 100), stroke: 0.9pt + dk, mark: (end: "stealth", scale: 0.45, fill: dk))
  ln(u, (18, 100), (18, 4), stroke: 0.9pt + dk, mark: (end: "stealth", scale: 0.45, fill: dk))
  txt(u, 7, 10, "V", size: 8pt)
  txt(u, 539, 113, "$t$", size: 8pt)
  // 单脉冲（指数衰减）
  for px in (58, 162, 267, 383, 487) {
    let pts = ((px, 95), (px, 31), (px + 2, 31), (px + 4, 45), (px + 7, 65), (px + 12, 81), (px + 18, 90), (px + 24, 95))
    pl(u, pts, stroke: 1.3pt + bl)
  }
  // 省略号断开符号
  ln(u, (315, 96), (322, 105), stroke: 1.2pt + dk)
  ln(u, (322, 96), (329, 105), stroke: 1.2pt + dk)
  txt(u, 318, 30, "....", size: 9pt)
  // 脉冲标注
  txt(u, 240, 29, "脉冲", size: 7pt)
  arr(u, (218, 31), (183, 40), col: dk, t: 0.6pt, scale: 0.35)
  // 脉冲间隔括号
  for (yy, txt1, txt2) in ((130, "200μs @ 5kHz", "10μsec@100kHz"), (158, "", "")) {
    ln(u, (58, yy - 6), (58, yy), stroke: 0.6pt + dk)
    ln(u, (162, yy - 6), (162, yy), stroke: 0.6pt + dk)
    ln(u, (58, yy), (162, yy), stroke: 0.6pt + dk)
    if txt1 != "" { txt(u, 110, yy - 5, txt1, size: 6.8pt) }
    if txt2 != "" { txt(u, 110, yy + 18, txt2, size: 6.8pt) }
  }
  // 大括号（连接上部脉冲序列与下部脉冲群）
  pl(u, ((55, 172), (58, 185), (85, 190), (95, 198), (95, 218)), stroke: 0.6pt + dk)
  pl(u, ((500, 172), (497, 185), (470, 190), (460, 198), (460, 218)), stroke: 0.6pt + dk)
  ln(u, (55, 172), (500, 172), stroke: 0.6pt + dk)
  // ================= 下：脉冲群 =================
  ln(u, (18, 310), (540, 310), stroke: 0.9pt + dk, mark: (end: "stealth", scale: 0.45, fill: dk))
  ln(u, (18, 310), (18, 238), stroke: 0.9pt + dk, mark: (end: "stealth", scale: 0.45, fill: dk))
  txt(u, 7, 246, "V", size: 8pt)
  txt(u, 539, 323, "$t$", size: 8pt)
  // 两个脉冲群（每包多根竖线示意 75 个脉冲）
  for (bx0, bx1) in ((52, 118), (383, 449)) {
    let n = 16
    for i in range(n) {
      let x = bx0 + (bx1 - bx0) * i / (n - 1)
      ln(u, (x, 262), (x, 310), stroke: 0.8pt + bl)
    }
  }
  // 脉冲群说明
  txt(u, 180, 272, "突发（每包 75 个脉冲）", size: 7pt)
  arr(u, (160, 280), (122, 288), col: dk, t: 0.6pt, scale: 0.35)
  // 脉冲群持续时间括号
  ln(u, (52, 314), (52, 324), stroke: 0.6pt + dk)
  ln(u, (118, 314), (118, 324), stroke: 0.6pt + dk)
  ln(u, (52, 324), (118, 324), stroke: 0.6pt + dk)
  txt(u, 85, 322, "15毫秒", size: 6.8pt)
  txt(u, 85, 334, "@ 5kHz", size: 6.8pt)
  txt(u, 85, 347, "0.75毫秒", size: 6.8pt)
  // 底部 burst period 300msec
  ln(u, (52, 312), (52, 348), stroke: 0.5pt + gy, dash: (3pt, 2pt))
  ln(u, (383, 312), (383, 348), stroke: 0.5pt + gy, dash: (3pt, 2pt))
  arr(u, (52, 342), (383, 342), col: dk, t: 0.6pt, both: true, scale: 0.35)
  txt(u, 220, 338, "突发周期 300 毫秒", size: 7pt)
})
