// 图 11.42 WE-VD 圆片压敏电阻 820442711E 的 V-I 特性、脉冲寿命曲线、外形尺寸与参数表
#import "./_kit.typ": *
#fig(675, 462, 13.0, u => {
  // ---------- 左上：V-I 曲线（双对数） ----------
  let x0 = 66.0
  let y0 = 232.0
  let x1 = 300.0
  let y1 = 12.0
  let lx(i) = x0 + (calc.log(i) - calc.log(1e-5)) / (calc.log(1e4) - calc.log(1e-5)) * (x1 - x0)
  let ly(v) = y0 - (calc.log(v) - calc.log(10)) / (calc.log(10000) - calc.log(10)) * (y0 - y1)
  for d in range(-5, 5) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let i = calc.pow(10, d) * m
      ln(u, (lx(i), y1), (lx(i), y0), stroke: 0.22pt + rgb("#cccccc"))
    }
  }
  for d in range(1, 5) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let v = calc.pow(10, d) * m
      if v <= 10000 { ln(u, (x0, ly(v)), (x1, ly(v)), stroke: 0.22pt + rgb("#cccccc")) }
    }
  }
  rect(u, x0, y1, x1, y0, stroke: 0.6pt + ink)
  for (i, lab) in ((0, "1E-5"), (1, "1E-4"), (2, "1E-3"), (3, "1E-2"), (4, "1E-1"), (5, "1E+0"), (6, "1E+1"), (7, "1E+2"), (8, "1E+3"), (9, "1E+4")) {
    txt(u, x0 + i * (x1 - x0) / 9.0, y0 + 12, lab, size: 4.6pt)
  }
  for (i, lab) in ((0, "10"), (1, "100"), (2, "1000"), (3, "10000")) {
    txt(u, x0 - 5, y0 - i * (y0 - y1) / 3.0, lab, size: 5.2pt, anchor: "right")
  }
  txt(u, (x0 + x1) / 2, y0 + 26, "电流[A]", size: 6pt)
  txt(u, x0 - 22, (y0 + y1) / 2, "电压[伏]", size: 6pt, angle: 90deg)
  // 曲线
  curve(u, ((x0, ly(380)), (lx(1e-3), ly(520)), (lx(1e-2), ly(560)), (lx(1e-1), ly(600)), (lx(1), ly(650)), (lx(10), ly(720)), (lx(100), ly(760)), (lx(1000), ly(860)), (lx(10000), ly(960))), stroke: 1.0pt + ink)
  // 标题白底框
  rect(u, x0 + 2, y1 + 4, x0 + 150, y1 + 34, fill: white, stroke: 0.4pt + rgb("#777777"))
  txt(u, x0 + 6, y1 + 14, "WE-VD盘式压敏电阻", size: 6pt, weight: "bold", anchor: "left")
  txt(u, x0 + 6, y1 + 26, "820442711E", size: 6pt, weight: "bold", anchor: "left")

  // ---------- 右上：脉冲寿命曲线 ----------
  let bx0 = 350.0
  let by0 = 232.0
  let bx1 = 666.0
  let by1 = 12.0
  let lxb(t) = bx0 + (calc.log(t) - calc.log(10)) / (calc.log(10000) - calc.log(10)) * (bx1 - bx0)
  let lyb(n) = by0 - (calc.log(n) - calc.log(1)) / (calc.log(1000000) - calc.log(1)) * (by0 - by1)
  for d in range(1, 5) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let t = calc.pow(10, d) * m
      if t <= 10000 { ln(u, (lxb(t), by1), (lxb(t), by0), stroke: 0.22pt + rgb("#cccccc")) }
    }
  }
  for d in range(0, 6) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let n = calc.pow(10, d) * m
      if n <= 1000000 { ln(u, (bx0, lyb(n)), (bx1, lyb(n)), stroke: 0.22pt + rgb("#cccccc")) }
    }
  }
  rect(u, bx0, by1, bx1, by0, stroke: 0.6pt + ink)
  for (i, lab) in ((0, "10"), (1, "100"), (2, "1000"), (3, "10000")) {
    txt(u, bx0 + i * (bx1 - bx0) / 3.0, by0 + 12, lab, size: 5pt)
  }
  txt(u, (bx0 + bx1) / 2, by0 + 26, "脉冲持续时间[$mu$s]", size: 6pt)
  txt(u, bx0 - 16, (by0 + by1) / 2, "脉冲数", size: 6pt, angle: 90deg)
  txt(u, bx1 + 14, (by0 + by1) / 2, "$I_max$ [A]", size: 6pt, angle: 90deg)
  for (i, lab) in ((0, "1E+6"), (1, "1E+5"), (2, "1E+4"), (3, "1E+3"), (4, "1E+2"), (5, "1E+1"), (6, "1E+0")) {
    txt(u, bx0 - 4, by1 + i * (by0 - by1) / 6.0, lab, size: 4.3pt, anchor: "right")
  }
  // 一组斜向曲线（不同电流幅值）
  for k in range(0, 8) {
    let yoff = k * 0.09 * (by0 - by1)
    let pts = ((bx0 + calc.rem(k, 2) * 6, by1 + 18 + yoff), (lxb(100), by1 + 44 + yoff), (lxb(1000), by1 + 86 + yoff), (lxb(10000), by1 + 142 + yoff))
    pl(u, pts, stroke: 0.8pt + ink)
  }

  // ---------- 底部左侧外形尺寸图 ----------
  // 圆片与引脚
  circ(u, 86, 300, 28, fill: rgb("#f0f0f0"), stroke: 0.8pt + ink)
  txt(u, 86, 300, "标记", size: 5pt)
  ln(u, (76, 328), (76, 352), stroke: 1.2pt + ink)
  ln(u, (96, 328), (96, 352), stroke: 1.2pt + ink)
  ln(u, (56, 262), (116, 262), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 86, 256, "最大 16.5", size: 5.5pt)
  // 侧视
  rect(u, 152, 274, 160, 338, fill: rgb("#f0f0f0"), stroke: 0.8pt + ink)
  ln(u, (152, 274), (152, 338), stroke: 0.8pt + ink)
  ln(u, (140, 274), (140, 338), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  txt(u, 131, 306, "6.7 m", size: 5pt, angle: 90deg)
  ln(u, (146, 338), (146, 358), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  txt(u, 136, 350, "最小 20.0", size: 5pt, angle: 90deg)
  // 斜视圆片
  circ(u, 220, 300, 28, fill: rgb("#f0f0f0"), stroke: 0.8pt + ink)
  txt(u, 220, 300, "标记", size: 5pt)
  ln(u, (210, 328), (210, 352), stroke: 1.2pt + ink)
  ln(u, (230, 328), (230, 352), stroke: 1.2pt + ink)
  // 图标
  for (cx, lab, col) in ((280, "有害物质限制指令", rgb("#2e8b57")), (306, "REACH", rgb("#6a9a2e")), (332, "无卤素", rgb("#d97706"))) {
    circ(u, cx, 282, 11, stroke: 1.0pt + col)
    txt(u, cx, 300, lab, size: 4.2pt)
    txt(u, cx, 307, "", size: 4pt)
  }
  txt(u, 306, 336, "D³E", size: 8pt, weight: "bold")
  txt(u, 340, 336, "UL", size: 8pt, weight: "bold")

  // ---------- 参数表 ----------
  let tx0 = 360.0
  let ty0 = 250.0
  let cw = (104.0, 66.0, 34.0, 26.0, 26.0)
  let rh = 12.0
  let rows = (
    ("属性", "测试条件", "数值", "单位", "容差"),
    ("交流工作电压", "$V_\"AC\"$", "275", "V", "最大"),
    ("直流工作电压", "$V_\"DC\"$", "350", "V", "最大"),
    ("钳位电压", "$V_\"Clamp\"$ 50 A @ 8/20 $mu$s", "710", "V", "最大"),
    ("（反向）峰值脉冲电流", "$I_\"max\"$ 8/20 $mu$s", "6000", "A", "最大"),
    ("功耗", "$P_\"s\"$ 1000 $mu$s", "0.6", "W", "最大"),
    ("能量吸收", "$W_\"max\"$ 10/1000 $mu$s", "135", "J", "最大"),
    ("标称放电电流", "$I_n$", "10", "kA", "最大"),
    ("测量极限电压", "$V_\"ML\"$ 1 mA", "1110", "V", "±10%"),
    ("（反向）击穿电压", "$V_\"BR\"$ 1 mA", "430", "V", "±10%"),
    ("（通道）输入电容", "$C_\"IO\"$ 1 kHz", "400", "pF", "典型值"),
  )
  let xs = (tx0,)
  let acc = tx0
  for c in cw { acc += c; xs.push(acc) }
  for (r, row) in rows.enumerate() {
    let y = ty0 + r * rh
    if r <= 1 { rect(u, tx0, y, xs.last(), y + rh, fill: rgb("#e8e8e8"), stroke: 0.5pt + ink) }
    ln(u, (tx0, y), (xs.last(), y), stroke: 0.45pt + ink)
    for n in range(0, 6) { ln(u, (xs.at(n), y), (xs.at(n), y + rh), stroke: 0.45pt + ink) }
    let size = if r >= 6 { 4.2pt } else { 5pt }
    for (c, val) in row.enumerate() {
      txt(u, (xs.at(c) + xs.at(c + 1)) / 2, y + rh / 2, val, size: size)
    }
  }
  ln(u, (tx0, ty0 + rows.len() * rh), (xs.last(), ty0 + rows.len() * rh), stroke: 0.5pt + ink)
})
