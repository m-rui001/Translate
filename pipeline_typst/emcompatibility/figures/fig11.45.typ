// 图 11.45 WE-TVS 824012823 插入损耗、TLP 曲线、封装尺寸与参数表
#import "./_kit.typ": *
#fig(677, 529, 13.0, u => {
  // ---------- 左上：插入损耗 ----------
  let x0 = 48.0
  let y0 = 228.0
  let x1 = 298.0
  let y1 = 16.0
  let lx(f) = x0 + (calc.log(f) - calc.log(1e7)) / (calc.log(1e10) - calc.log(1e7)) * (x1 - x0)
  for d in range(7, 10) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let f = calc.pow(10, d) * m
      if f <= 1e10 { ln(u, (lx(f), y1), (lx(f), y0), stroke: 0.22pt + rgb("#d0d0d0")) }
    }
  }
  for i in range(0, 7) {
    let y = y1 + i * (y0 - y1) / 6.0
    ln(u, (x0, y), (x1, y), stroke: 0.3pt + rgb("#c8c8c8"))
    txt(u, x0 - 5, y, str(-i * 5), size: 5.2pt, anchor: "right")
  }
  rect(u, x0, y1, x1, y0, stroke: 0.6pt + ink)
  for (i, lab) in ((0, "1E+7"), (1, "1E+8"), (2, "1E+9"), (3, "1E+10")) {
    txt(u, lx(calc.pow(10, 7 + i)), y0 + 12, lab, size: 5.2pt)
  }
  txt(u, 172, y0 + 26, "频率[赫兹]", size: 6.5pt)
  txt(u, 18, 122, "插入损耗 [dB]", size: 6.5pt, angle: 90deg)
  // 曲线：接近 0 dB，高频略降
  curve(u, ((x0, y1 + 4), (192, y1 + 5), (240, y1 + 8), (270, y1 + 16), (290, y1 + 26), (x1, y1 + 30)), stroke: 1.2pt + ink)
  // 内嵌白底说明框 + TVS 阵列原理图
  rect(u, 80, 48, 236, 152, fill: white, stroke: 0.5pt + rgb("#888888"))
  txt(u, 158, 60, "WE-TVS TVS 二极管 – 超高速", size: 5.8pt, weight: "bold")
  txt(u, 158, 72, "系列 824012823", size: 5.8pt, weight: "bold")
  // 阵列：3 个通道与地
  for i in range(0, 3) {
    let x = 104 + i * 34
    pl(u, ((x - 7, 96), (x + 7, 96), (x, 118)), close: true, fill: white, stroke: 0.6pt + ink)
    ln(u, (x, 96), (x, 86), stroke: 0.6pt + ink)
    ln(u, (x, 118), (x, 130), stroke: 0.6pt + ink)
  }
  ln(u, (84, 130), (206, 130), stroke: 0.6pt + ink)
  for (x, lab) in ((104, "IO 1"), (138, "IO 2"), (172, "GND")) {
    ln(u, (x, 130), (x, 144), stroke: 0.6pt + ink)
    txt(u, x, 150, lab, size: 5pt)
  }

  // ---------- 右上：TLP 曲线 ----------
  let bx = 400.0
  let by = 218.0
  let bw = 250.0
  let bh = 190.0
  for i in range(0, 10) {
    let x = bx + i * bw / 9.0
    ln(u, (x, by - bh), (x, by), stroke: 0.3pt + rgb("#c8c8c8"))
    txt(u, x, by + 12, str(i * 2), size: 5.2pt)
  }
  for i in range(0, 10) {
    let y = by - i * bh / 9.0
    ln(u, (bx, y), (bx + bw, y), stroke: 0.3pt + rgb("#c8c8c8"))
    txt(u, bx - 6, y, str(i * 2), size: 5.2pt, anchor: "right")
  }
  rect(u, bx, by - bh, bx + bw, by, stroke: 0.6pt + ink)
  txt(u, bx + bw / 2, by + 28, "TLP 电压 [V]", size: 6.5pt)
  txt(u, bx - 20, by - bh / 2, "TLP 电流 [A]", size: 6.5pt, angle: 90deg)
  // 曲线
  curve(u, ((bx + 80, by), (bx + 86, by - 4), (bx + 100, by - 18), (bx + 120, by - 56), (bx + 150, by - 118), (bx + 178, by - 172), (bx + 196, by - 190)), stroke: 1.4pt + ink)
  // 立体封装小图
  pl(u, ((530, 162), (556, 148), (586, 158), (562, 172)), close: true, fill: rgb("#e8e8e8"), stroke: 0.5pt + ink)
  pl(u, ((530, 162), (562, 172), (562, 186), (530, 176)), close: true, fill: rgb("#d8d8d8"), stroke: 0.5pt + ink)
  pl(u, ((562, 172), (586, 158), (586, 172), (562, 186)), close: true, fill: rgb("#f0f0f0"), stroke: 0.5pt + ink)
  txt(u, 558, 160, "标记", size: 4.5pt)

  // ---------- 左下参数表 ----------
  let tx0 = 42.0
  let ty0 = 260.0
  let cw = (116.0, 124.0, 44.0, 36.0)
  let rh = 12.0
  let rows = (
    ("属性", "测试条件", "价值", "单位"),
    ("（反向）峰值脉冲电流", "$I_\"PP\"$   $t_p$ = 8/20$mu$s", "3", "A"),
    ("（反向）峰值脉冲电流", "$I_\"PP\"$   $t_p$ = 5/50$mu$s", "20", "A"),
    ("ESD 空气放电能力 1⁾", "$V_\"ESD,air\"$", "15", "电压"),
    ("ESD 接触放电能力 ²⁾", "$V_\"ESD,contact\"$", "8", "电压"),
    ("渠道", "", "2", ""),
  )
  let xs = (tx0,)
  let acc = tx0
  for c in cw { acc += c; xs.push(acc) }
  for (r, row) in rows.enumerate() {
    let y = ty0 + r * rh
    if r <= 1 { rect(u, tx0, y, xs.last(), y + rh, fill: rgb("#e8e8e8"), stroke: 0.5pt + ink) }
    ln(u, (tx0, y), (xs.last(), y), stroke: 0.45pt + ink)
    for n in range(0, 5) { ln(u, (xs.at(n), y), (xs.at(n), y + rh), stroke: 0.45pt + ink) }
    for (c, val) in row.enumerate() {
      let size = if c == 0 and r >= 3 { 4.4pt } else { 5pt }
      txt(u, (xs.at(c) + xs.at(c + 1)) / 2, y + rh / 2, val, size: size)
    }
  }
  ln(u, (tx0, ty0 + rows.len() * rh), (xs.last(), ty0 + rows.len() * rh), stroke: 0.5pt + ink)
  txt(u, 50, 348, "1）分正负极性。", size: 4.5pt, anchor: "left")
  txt(u, 50, 358, "2）分正负极性。", size: 4.5pt, anchor: "left")

  // ---------- 右下参数表 ----------
  let ex0 = 330.0
  let ey0 = 260.0
  let ecw = (88.0, 110.0, 34.0, 34.0, 34.0)
  let erows = (
    ("属性", "测试条件", "最小值", "典型值", "最大值"),
    ("通道工作电压", "$V_\"IO\"$ 接地", "", "", "3.3"),
    ("（反向）击穿电压", "$V_\"BR\"$ 接地， $I_\"BR\"$=1 mA， $V_\"IO\"$=0V", "4.5", "", ""),
    ("通道（反向）漏电流", "$I_\"Leak\"$ 接地， $V_\"IO\"$=3.3V, $V_\"GND\"$=0V", "", "0.5", "1"),
    ("正向电压", "$V_F$ GND 到 IO， $I_F$=15mA", "0.9", "1.1", ""),
    ("（通道）输入电容", "$C_\"IO\"$ 接地， $V_\"IO\"$=1.65 V, $V_\"GND\"$=0 V，f=1 MHz", "0.16", "0.27", ""),
    ("通道间输入电容", "$C_\"IOIO\"$ IO 引脚之间， $V_\"IO\"$=1.65 V, $V_\"GND\"$=0 V，f=1 MHz", "0.04", "0.08", ""),
    ("通道 ESD 钳位电压", "$V_\"Clamp ESD\"$ IEC 61000-4-2 +8kV (TLP=16A) 触点 10kV 至 GND", "", "13", ""),
    ("极性", "单向", "", "", ""),
  )
  let exs = (ex0,)
  let acc2 = ex0
  for c in ecw { acc2 += c; exs.push(acc2) }
  for (r, row) in erows.enumerate() {
    let y = ey0 + r * rh
    if r <= 1 { rect(u, ex0, y, exs.last(), y + rh, fill: rgb("#e8e8e8"), stroke: 0.5pt + ink) } else { rect(u, ex0, y, exs.last(), y + rh, fill: white, stroke: 0.4pt + rgb("#888888")) }
    if r > 1 {
      for n in range(1, 6) { ln(u, (exs.at(n), y), (exs.at(n), y + rh), stroke: 0.4pt + rgb("#888888")) }
    }
    for (c, val) in row.enumerate() {
      let size = if c == 1 and r >= 4 { 3.8pt } else if c == 0 and r >= 3 { 4.0pt } else { 4.8pt }
      txt(u, (exs.at(c) + exs.at(c + 1)) / 2, y + rh / 2, val, size: size)
    }
  }

  // ---------- 底部封装尺寸图 ----------
  rect(u, 96, 400, 170, 420, fill: white, stroke: 0.7pt + ink)
  for i in range(0, 8) { rect(u, 100 + i * 8, 404, 105 + i * 8, 414, fill: rgb("#ddd"), stroke: 0.3pt + ink) }
  ln(u, (96, 390), (170, 390), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 133, 384, "1.2 ±0.05", size: 5pt)
  rect(u, 120, 430, 146, 456, fill: white, stroke: 0.7pt + ink)
  ln(u, (180, 400), (180, 470), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  txt(u, 200, 436, "0.55 ±0.1", size: 5pt, angle: 90deg)
  txt(u, 250, 430, "0.40 ±0.05", size: 5pt, angle: 90deg)
  ln(u, (250, 402), (250, 462), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
})
