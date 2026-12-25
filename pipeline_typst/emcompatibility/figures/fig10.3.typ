// 图 10.3 (a) 不同金属的趋肤深度表；(b) 趋肤深度随频率变化曲线
#import "./_kit.typ": *
#fig(691, 786, 12.5, u => {
  // ================= (a) 表格 =================
  let cols = (
    ("参数", 80), ("银牌", 80), ("铜", 80), ("黄金", 80), ("铝", 80), ("镍", 70), ("铁", 70), ("不锈钢\\ 316钢", 90),
  )
  let x0 = 52.0
  let y0 = 30.0
  let rh = 19.0
  let totalw = cols.fold(0, (a, b) => a + b.at(1))
  let xs = ()
  let acc = x0
  for c in cols { xs.push(acc); acc += c.at(1) }
  xs.push(acc)
  let rows = (
    ("$sigma$ [S/m]", "6.20E+07", "5.82E+07", "4.50E+07", "3.80E+07", "1.40E+07", "1.00E+07", "1.38E+06"),
    ("$mu_r$ [$mu_0$]", "1", "1", "1", "1", "100", "1000", "1"),
    ("频率", "趋肤深度 [毫米]", "", "", "", "", "", ""),
    ("10赫兹", "20.213", "20.862", "23.725", "25.830", "4.254", "1.592", "136.474"),
    ("100赫兹", "6.392", "6.597", "7.503", "8.164", "1.345", "0.503", "43.157"),
    ("1kHz", "2.021", "2.086", "2.373", "2.582", "0.425", "0.159", "13.647"),
    ("10kHz", "0.639", "0.660", "0.750", "0.816", "0.135", "0.050", "4.316"),
    ("100kHz", "0.202", "0.209", "0.237", "0.258", "0.043", "0.016", "1.365"),
    ("1兆赫", "0.064", "0.066", "0.075", "0.082", "0.013", "0.005", "0.432"),
    ("10兆赫", "0.020", "0.021", "0.024", "0.026", "0.004", "0.002", "0.136"),
    ("100兆赫", "0.006", "0.007", "0.008", "0.008", "0.001", "0.001", "0.043"),
    ("1GHz", "0.0020", "0.0021", "0.0024", "0.0026", "0.0004", "0.0001", "0.0136"),
    ("10GHz", "0.0006", "0.0007", "0.0008", "0.0008", "0.0001", "0.0001", "0.0043"),
  )
  let nr = rows.len()
  // 外框与横线
  let X(m) = xs.at(m)
  let Y(r) = y0 + r * rh
  rect(u, x0, Y(0), x0 + totalw, Y(nr), fill: white, stroke: 0.6pt + ink)
  // 竖线：前两行合并列：Parameters | Silver | Copper | Gold | Aluminum | Nickel | Iron | Stainless Steel 316
  // 表头行 0/1 以及第三行分列
  for n in range(0, 8) {
    ln(u, (X(n), Y(0)), (X(n), Y(nr)), stroke: 0.4pt + ink)
  }
  // 横线：前 3 行分隔
  for r in range(0, nr + 1) {
    if r == 1 or r == 2 {
      ln(u, (X(1), Y(r)), (X(8), Y(r)), stroke: 0.4pt + ink)
    } else if r < 2 {
      ln(u, (X(0), Y(r)), (X(8), Y(r)), stroke: 0.4pt + ink)
    } else {
      // 第 3 行（Frequency/Skin depth）：只在 Nickel 前合并
      if r == 3 {
        ln(u, (X(0), Y(r)), (X(8), Y(r)), stroke: 0.4pt + ink)
      }
    }
  }
  // 第一列与后 7 列始终分隔
  for r in range(0, nr) {
    let row = rows.at(r)
    if r < 2 {
      txt(u, (X(0) + X(1)) / 2, Y(r) + rh / 2, row.at(0), size: 5.4pt)
      for c in range(1, 8) {
        txt(u, (X(c) + X(c + 1)) / 2, Y(r) + rh / 2, row.at(c), size: 5.0pt)
      }
      ln(u, (X(0), Y(r + 1)), (X(8), Y(r + 1)), stroke: 0.4pt + ink)
    } else if r == 2 {
      txt(u, (X(0) + X(1)) / 2, Y(r) + rh / 2, "频率", size: 5.4pt)
      txt(u, (X(1) + X(8)) / 2, Y(r) + rh / 2, "趋肤深度 [毫米]", size: 5.4pt)
      ln(u, (X(0), Y(r + 1)), (X(8), Y(r + 1)), stroke: 0.4pt + ink)
    } else {
      txt(u, (X(0) + X(1)) / 2, Y(r) + rh / 2, row.at(0), size: 5.0pt)
      for c in range(1, 8) {
        txt(u, (X(c) + X(c + 1)) / 2, Y(r) + rh / 2, row.at(c), size: 4.8pt)
      }
      // 细横线数据行
      ln(u, (X(0), Y(r + 1)), (X(8), Y(r + 1)), stroke: 0.25pt + rgb("#bdbdbd"))
    }
  }
  txt(u, 350, Y(nr) + 14, "(a)", size: 7pt)

  // ================= (b) 趋肤深度曲线 =================
  let bx0 = 100.0
  let by0 = 735.0
  let bx1 = 630.0
  let by1 = 430.0
  let lx(f) = bx0 + (calc.log(f) - calc.log(10)) / (calc.log(1e10) - calc.log(10)) * (bx1 - bx0)
  let ly(s) = by0 - (calc.log(s) - calc.log(0.00001)) / (calc.log(1000) - calc.log(0.00001)) * (by0 - by1)
  // 网格
  for (f, lab) in ((10, "10"), (100, "100"), (1e3, "1kHz"), (1e4, "10kHz"), (1e5, "100kHz"), (1e6, "1兆赫兹"), (1e7, "10兆赫兹"), (1e8, "100兆赫兹"), (1e9, "1GHz"), (1e10, "10GHz")) {
    ln(u, (lx(f), by1), (lx(f), by0), stroke: 0.35pt + rgb("#d2d2d2"))
    txt(u, lx(f), by0 + 14, lab, size: 5.6pt)
  }
  for (s, lab) in ((0.00001, "0.00001"), (0.0001, "0.0001"), (0.001, "0.001"), (0.01, "0.01"), (0.1, "0.1"), (1.0, "1"), (10.0, "10"), (100.0, "100"), (1000.0, "1000")) {
    ln(u, (bx0, ly(s)), (bx1, ly(s)), stroke: 0.35pt + rgb("#d2d2d2"))
    txt(u, bx0 - 6, ly(s), lab, size: 5.6pt, anchor: "right")
  }
  ln(u, (bx0, by1), (bx0, by0), stroke: 0.7pt + ink)
  ln(u, (bx0, by0), (bx1, by0), stroke: 0.7pt + ink)
  txt(u, 360, 770, "频率[赫兹]", size: 8pt)
  txt(u, 28, 590, "趋肤深度 [毫米]", size: 8pt, angle: 90deg)
  // 曲线（按 δ = sqrt(2/(ω μ σ)) 近似）
  let cu = (r: 1.0, g: 1.0, b: 1.0)
  // 各材料相对电阻率/磁导率
  let mats = (
    (rgb("#8a8a8a"), 1.0 / 6.2e7, 1.0, "银牌"),
    (rgb("#1f4e9c"), 1.0 / 5.82e7, 1.0, "铜"),
    (rgb("#d4a017"), 1.0 / 4.5e7, 1.0, "黄金"),
    (rgb("#7fb3d5"), 1.0 / 3.8e7, 1.0, "铝"),
    (rgb("#2e8b57"), 1.0 / 1.4e7, 100.0, "镍"),
    (rgb("#8b3a3a"), 1.0 / 1.0e7, 1000.0, "铁"),
    (rgb("#4b3f8f"), 1.0 / 1.38e6, 1.0, "不锈钢316"),
  )
  for m in mats {
    let rho = m.at(1)
    let mur = m.at(2)
    let pts = range(0, 40).map(i => {
      let f = calc.pow(10, 1 + i * (9.0 / 39.0))
      let s = calc.sqrt(2 * rho / (2 * calc.pi * f * 4e-7 * calc.pi * mur)) * 1000.0
      (lx(f), ly(calc.max(1e-5, s)))
    })
    curve(u, pts, stroke: 0.8pt + m.at(0))
  }
  // 曲线旁文字标注（按原图倾斜）
  let ann = (
    ("不锈钢316（$mu_r$ =1)", 0.5, 0.45, 45),
    ("银、铜、金、铝", 0.28, 0.25, 28),
    ("镍", 0.16, 0.35, 28),
    ("铁", 0.05, 0.35, 28),
  )
  txt(u, 360, 530, "不锈钢316（$mu_r$=1)", size: 5.6pt)
  txt(u, 330, 610, "银、铜、金、铝", size: 5.6pt)
  txt(u, 310, 640, "镍", size: 5.6pt)
  txt(u, 250, 685, "铁", size: 5.6pt)
  // 图例
  let ly0 = 452
  for (i, m) in mats.enumerate() {
    let y = ly0 + i * 11
    ln(u, (520, y), (546, y), stroke: 0.9pt + m.at(0))
    txt(u, 550, y, m.at(3), size: 5.2pt, anchor: "left")
  }
  txt(u, 360, 786, "(b)", size: 7pt)
})
