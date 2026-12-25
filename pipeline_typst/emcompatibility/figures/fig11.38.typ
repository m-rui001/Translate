// 图 11.38 以太网接口保护电路（TVS、共模扼流圈、信号变压器）与 WE-STST 参数表
#import "./_kit.typ": *
#fig(487, 484, 12.0, u => {
  let redc = rgb("#c0392b")
  // ---------- 顶部框图 ----------
  // PHY 框
  rect(u, 40, 42, 92, 96, fill: white, stroke: 1.0pt + ink)
  txt(u, 66, 69, "PHY", size: 8pt)
  // WE-TVS 框
  dbox(u, 106, 22, 180, 106, col: redc)
  txt(u, 143, 16, "WE-TVS", size: 7pt, fill: redc, weight: "bold")
  // TVS 二极管对
  for (x, y1, y2) in ((118, 40, 96), (132, 40, 96), (152, 40, 96), (166, 40, 96)) {
    pl(u, ((x - 6, y1 + 8), (x, y1), (x + 6, y1 + 8)), stroke: 0.7pt + ink)
    ln(u, (x - 6, y2 - 8), (x + 6, y2 - 8), stroke: 0.7pt + ink)
    ln(u, (x, y1), (x, y2 - 8), stroke: 0.7pt + ink)
    ln(u, (x, y2 - 8), (x, y2), stroke: 0.7pt + ink)
  }
  // 中间耦合与地
  ln(u, (143, 68), (196, 68), stroke: 0.8pt + ink)
  curve(u, ((134, 68), (138, 76), (148, 76), (152, 68)), stroke: 0.7pt + ink)
  ln(u, (162, 68), (190, 68), stroke: 0.8pt + ink)
  ln(u, (143, 90), (196, 90), stroke: 0.8pt + ink)
  // 地
  ln(u, (184, 90), (184, 108), stroke: 0.8pt + ink)
  ln(u, (174, 108), (194, 108), stroke: 0.9pt + ink)
  ln(u, (178, 114), (190, 114), stroke: 0.9pt + ink)
  ln(u, (182, 120), (186, 120), stroke: 0.9pt + ink)
  txt(u, 143, 104, "$D_1$", size: 7pt)

  // WE-CNSW 共模扼流圈框
  rect(u, 196, 30, 258, 98, fill: white, stroke: 0.7pt + ink)
  txt(u, 227, 24, "WE-CNSW", size: 7pt, fill: redc, weight: "bold")
  for i in range(0, 3) {
    curve(u, ((204 + i * 16, 56), (208 + i * 16, 48), (216 + i * 16, 48), (220 + i * 16, 56)), stroke: 1.2pt + redc)
    curve(u, ((204 + i * 16, 76), (208 + i * 16, 84), (216 + i * 16, 84), (220 + i * 16, 76)), stroke: 1.2pt + redc)
  }
  ln(u, (196, 56), (204, 56), stroke: 0.8pt + ink)
  ln(u, (258, 56), (270, 56), stroke: 0.8pt + ink)
  ln(u, (196, 76), (204, 76), stroke: 0.8pt + ink)
  ln(u, (258, 76), (270, 76), stroke: 0.8pt + ink)
  txt(u, 206, 102, "$L_1$", size: 7pt)

  // 变压器 WE-STST
  let tx = 320.0
  dbox(u, 286, 12, 372, 136, col: redc)
  txt(u, tx, 6, "WE-STST", size: 7pt, fill: redc, weight: "bold")
  // 初级/次级线圈
  for i in range(0, 4) {
    let y = 34 + i * 18
    curve(u, ((tx - 22, y), (tx - 30, y + 4), (tx - 30, y + 10), (tx - 22, y + 14)), stroke: 1.2pt + redc)
    curve(u, ((tx + 22, y), (tx + 30, y + 4), (tx + 30, y + 10), (tx + 22, y + 14)), stroke: 1.2pt + redc)
  }
  ln(u, (tx - 8, 34), (tx - 8, 106), stroke: 0.7pt + ink)
  ln(u, (tx + 8, 34), (tx + 8, 106), stroke: 0.7pt + ink)
  ln(u, (tx - 22, 34), (tx - 44, 34), stroke: 0.8pt + ink)
  ln(u, (tx - 22, 106), (tx - 44, 106), stroke: 0.8pt + ink)
  ln(u, (tx + 22, 34), (tx + 44, 34), stroke: 0.8pt + ink)
  ln(u, (tx + 22, 106), (tx + 44, 106), stroke: 0.8pt + ink)
  txt(u, tx, 112, "$T_1$", size: 7pt)
  // 中心抽头电容到地
  ln(u, (tx - 30, 70), (tx - 58, 70), stroke: 0.8pt + ink)
  ln(u, (tx - 58, 70), (tx - 58, 116), stroke: 0.8pt + ink)
  ln(u, (tx - 66, 116), (tx - 50, 116), stroke: 1.1pt + ink)
  ln(u, (tx - 66, 122), (tx - 50, 122), stroke: 1.1pt + ink)
  ln(u, (tx - 58, 122), (tx - 58, 154), stroke: 0.8pt + ink)
  ln(u, (tx - 66, 154), (tx - 50, 154), stroke: 1.0pt + ink)
  ln(u, (tx - 63, 160), (tx - 53, 160), stroke: 1.0pt + ink)
  txt(u, tx - 44, 104, "$C_2$", size: 7pt, fill: redc)
  txt(u, tx - 86, 148, "WCAP-CSGP", size: 6.5pt, fill: redc, weight: "bold")
  // 右侧输出到 Connector
  ln(u, (tx + 44, 34), (400, 34), stroke: 0.8pt + ink)
  ln(u, (tx + 44, 106), (400, 106), stroke: 0.8pt + ink)
  // 中心抽头电阻到地
  ln(u, (tx + 30, 58), (tx + 58, 58), stroke: 0.8pt + ink)
  ln(u, (tx + 58, 58), (tx + 58, 112), stroke: 0.8pt + ink)
  rect(u, tx + 52, 112, tx + 64, 148, fill: white, stroke: 0.8pt + ink)
  ln(u, (tx + 58, 148), (tx + 58, 154), stroke: 0.8pt + ink)
  ln(u, (tx + 48, 154), (tx + 68, 154), stroke: 1.0pt + ink)
  ln(u, (tx + 52, 160), (tx + 64, 160), stroke: 1.0pt + ink)
  ln(u, (tx + 56, 166), (tx + 60, 166), stroke: 1.0pt + ink)
  txt(u, tx + 70, 128, "$R_1$", size: 7pt)
  txt(u, tx + 42, 104, "$C_1$", size: 7pt, fill: redc)
  txt(u, tx + 42, 154, "WCAP-CSMH", size: 6pt, fill: redc, weight: "bold")
  // Connector 框
  rect(u, 400, 24, 466, 112, fill: white, stroke: 1.0pt + ink)
  txt(u, 433, 68, "连接器", size: 8pt)

  // ---------- 中部尺寸图 ----------
  // 小封装尺寸图
  rect(u, 52, 208, 98, 226, fill: white, stroke: 0.7pt + ink)
  rect(u, 56, 212, 94, 226, fill: rgb("#333333"), stroke: 0.4pt + ink)
  ln(u, (52, 200), (98, 200), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 75, 194, "4.7 ±0.2", size: 5.5pt)
  rect(u, 130, 206, 146, 226, fill: rgb("#333333"), stroke: 0.5pt + ink)
  ln(u, (154, 206), (154, 226), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.2))
  txt(u, 166, 218, "最大 2.0", size: 5pt, angle: 90deg)
  // 立体图
  pl(u, ((62, 256), (92, 242), (128, 252), (98, 270)), close: true, fill: white, stroke: 0.7pt + ink)
  pl(u, ((62, 256), (98, 270), (98, 288), (62, 274)), close: true, fill: rgb("#e0e0e0"), stroke: 0.7pt + ink)
  pl(u, ((98, 270), (128, 252), (128, 270), (98, 288)), close: true, fill: rgb("#d0d0d0"), stroke: 0.7pt + ink)
  ln(u, (54, 268), (54, 292), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.2))
  txt(u, 44, 280, "2.2 ±0.5", size: 5pt, angle: 90deg)
  txt(u, 170, 286, "WE-STST 超小型信号变压器", size: 6pt, weight: "bold")
  txt(u, 170, 300, "型号 74930000", size: 6pt, weight: "bold")

  // ---------- 下方参数表 ----------
  let tx0 = 46.0
  let ty0 = 322.0
  let cw = (72.0, 160.0, 60.0, 30.0, 40.0)
  let rh = 12.0
  let rows = (
    ("属性", "测试条件", "数值", "单位", "容差"),
    ("匝数比", "n (1-2)-(6-7)，3-4 短接", "1:1", "", "±1%"),
    ("直流电阻", "$R_\"DC\"$ 100 kHz/100 mV", "4.5", "Ω", "最大"),
    ("电感", "L 100 kHz/100 mV", "350", "µH", "最小"),
    ("插入损耗", "IL 1–100 MHz", "-1", "dB", "最大"),
    ("回波损耗", "RL 1–30 MHz @ 100 Ω", "-18", "dB", "最小"),
    ("回波损耗", "RL 30–60 MHz @ 100 Ω", "-14", "dB", "最小"),
    ("回波损耗", "RL 60–80 MHz @ 100 Ω", "-12", "dB", "最小"),
    ("回波损耗", "RL 80–100 MHz @ 100 Ω", "-10", "dB", "最小"),
    ("差模与共模抑制比", "DCMR 1–60 MHz", "-33", "dB", "最小"),
    ("差模与共模抑制比", "DCMR 60–100 MHz", "-33", "dB", "最小"),
    ("绝缘测试电压", "$V_t$ 1 分钟", "1500", "V（有效值）", "最小"),
  )
  let xs = (tx0,)
  let acc = tx0
  for c in cw { acc += c; xs.push(acc) }
  let colv(i, v) = if i == 4 { v } else { v }
  for (r, row) in rows.enumerate() {
    let y = ty0 + r * rh
    if r <= 1 {
      rect(u, tx0, y, xs.last(), y + rh, fill: rgb("#e8e8e8"), stroke: 0.6pt + ink)
    } else if r == 2 {
      rect(u, tx0, y, xs.last(), y + rh, fill: white, stroke: 0.6pt + ink)
    }
    ln(u, (tx0, y), (xs.last(), y), stroke: 0.5pt + ink)
    // 竖线
    for n in range(0, 6) { ln(u, (xs.at(n), y), (xs.at(n), y + rh), stroke: 0.5pt + ink) }
    for (c, val) in row.enumerate() {
      let size = if c == 0 and r >= 9 { 4.4pt } else { 5.4pt }
      let xmid = (xs.at(c) + xs.at(c + 1)) / 2
      txt(u, xmid, y + rh / 2, val, size: size)
    }
  }
  ln(u, (tx0, ty0 + rows.len() * rh), (xs.last(), ty0 + rows.len() * rh), stroke: 0.6pt + ink)
})
