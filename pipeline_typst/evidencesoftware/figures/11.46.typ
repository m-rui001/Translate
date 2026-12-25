// =====================================================================
// 图 11.46 —— Linux 内核 2.6.0–3.9 版本：移动、增长、文件数与总行数矩阵
// 原图：figures/11.46.png（1407×1276）
// 6×6 散点矩阵：对角线为变量名（已添加/已移除/已修改/增长/文件/总行数），
// 其余面板为青色 + 散点与红色 loess 拟合曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 1407
#let H = 1276
#let wcm = 16.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e0e0")
  let names = ("已添加", "已移除", "已修改", "增长", "文件", "总行数")
  let gx = 78
  let gy = 24
  let cw = 222
  let ch = 205

  // diagonal labels and all panels
  for i in range(6) {
    for j in range(6) {
      let x0 = gx + j * cw
      let y0 = gy + i * ch
      let x1 = x0 + cw - 26
      let y1 = y0 + ch - 32
      if i == j {
        // 仅 L 形坐标轴 + 变量名
        draw.line(P(x0 + 8, y1), P(x1, y1), stroke: st(c: black, w: 2.2))
        draw.line(P(x0 + 8, y1), P(x0 + 8, y0 + 8), stroke: st(c: black, w: 2.2))
        txt((x0 + x1) / 2 + 8, (y0 + y1) / 2, names.at(i), px: 32)
      } else {
        draw.line(P(x0 + 8, y1), P(x1, y1), stroke: st(c: black, w: 2.2))
        draw.line(P(x0 + 8, y1), P(x0 + 8, y0 + 8), stroke: st(c: black, w: 2.2))
        // 散点与 loess 曲线（按变量组合设定形状）
        let seed = 17 + i * 31 + j * 7
        let curve = ()
        let linear = (i == 4 and j == 5) or (i == 5 and j == 4)
        let n = 48
        for k in range(n) {
          seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
          let u = seed / 2147483648
          seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
          let r = seed / 2147483648
          let base = if linear { 0.08 + 0.84 * u } else if i == 5 { 0.08 + 0.78 * calc.pow(u, 0.55) } else if j == 5 { 0.08 + 0.78 * calc.pow(u, 1.4) } else if i == 3 or j == 3 { 0.15 + 0.65 * u + 0.12 * calc.sin(u * 4.2) } else { 0.08 + 0.78 * calc.pow(u, 0.85) + 0.10 * calc.sin(u * 3.1) }
          let yv = calc.max(0.03, calc.min(0.97, base + (r - 0.5) * (if linear { 0.05 } else { 0.28 })))
          let xp = x0 + 10 + u * (x1 - x0 - 12)
          let yp = y1 - yv * (y1 - y0 - 12)
          mark(xp, yp, kind: "plus", r: 6.5, c: cyan, w: 2.2)
        }
        for k in range(13) {
          let u = k / 12
          let base = if linear { 0.08 + 0.84 * u } else if i == 5 { 0.08 + 0.78 * calc.pow(u, 0.55) } else if j == 5 { 0.08 + 0.78 * calc.pow(u, 1.4) } else if i == 3 or j == 3 { 0.15 + 0.65 * u + 0.12 * calc.sin(u * 4.2) } else { 0.08 + 0.78 * calc.pow(u, 0.85) + 0.10 * calc.sin(u * 3.1) }
          let xp = x0 + 10 + u * (x1 - x0 - 12)
          let yp = y1 - calc.max(0.04, calc.min(0.96, base)) * (y1 - y0 - 12)
          curve.push((xp, yp))
        }
        line(smooth(curve, sub: 4), c: red, w: 2.4)
      }
    }
  }

  // 顶部/右侧/左侧/底部 坐标标注（与原图相同，只标部分列）
  txt(gx + 1 * cw + 88, gy - 2, [2e+05    8e+05], px: 26)
  txt(gx + 3 * cw + 88, gy - 2, [0e+00    6e+05], px: 26)
  txt(gx + 5 * cw + 88, gy - 2, [1.0e+07], px: 26)
  // 右侧第 6 列刻度
  for (yy, lab) in ((gy + 50, "1200000"), (gy + 82, "1000000"), (gy + 114, "800000"), (gy + 146, "600000"), (gy + 178, "400000"), (gy + 210, "200000")) {
    txt(gx + 5 * cw + 208, yy, lab, px: 23, anchor: "west")
  }
  // 左侧行刻度
  for (yy, lab) in ((gy + 1 * ch + 30, "8e+05"), (gy + 1 * ch + 62, "6e+05"), (gy + 1 * ch + 94, "4e+05"), (gy + 1 * ch + 126, "2e+05")) {
    txt(gx - 4, yy, lab, px: 23, anchor: "east")
  }
  for (yy, lab) in ((gy + 3 * ch + 30, "8e+05"), (gy + 3 * ch + 62, "6e+05"), (gy + 3 * ch + 94, "4e+05"), (gy + 3 * ch + 126, "2e+05"), (gy + 3 * ch + 158, "0e+00")) {
    txt(gx - 4, yy, lab, px: 23, anchor: "east")
  }
  for (yy, lab) in ((gy + 5 * ch + 30, "2.0e+07"), (gy + 5 * ch + 62, "1.5e+07"), (gy + 5 * ch + 94, "1.0e+07")) {
    txt(gx - 4, yy, lab, px: 23, anchor: "east")
  }
  // 右侧列 5 刻度
  for (yy, lab) in ((gy + 2 * ch + 30, "200000"), (gy + 2 * ch + 62, "150000"), (gy + 2 * ch + 94, "100000")) {
    txt(gx + 5 * cw + 208, yy, lab, px: 23, anchor: "west")
  }
  // 底部列刻度
  txt(gx + 0 * cw + 96, gy + 6 * ch + 4, [200000   1200000], px: 24)
  txt(gx + 2 * cw + 72, gy + 6 * ch + 4, [100000], px: 24)
  txt(gx + 4 * cw + 88, gy + 6 * ch + 4, [20000   50000], px: 24)
})
