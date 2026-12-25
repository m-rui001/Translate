// 图 9.8 对数周期天线（左：实物示意）与天线因子曲线（右）
#import "./_kit.typ": *
#fig(686, 263, 12.5, u => {
  // ---------- 左侧天线示意图 ----------
  let basex = 100.0
  // 三脚架底座
  ln(u, (basex, 235), (basex - 30, 254), stroke: 2.0pt + rgb("#9a9a9a"))
  ln(u, (basex, 235), (basex + 22, 254), stroke: 2.0pt + rgb("#9a9a9a"))
  ln(u, (basex, 235), (basex, 200), stroke: 2.0pt + rgb("#bdbdbd"))
  circ(u, basex - 30, 254, 3, fill: rgb("#444444"))
  circ(u, basex + 22, 254, 3, fill: rgb("#444444"))
  // 竖直立杆
  ln(u, (basex, 200), (basex, 32), stroke: 3.0pt + rgb("#d0d0d0"))
  // 天线横梁
  ln(u, (basex + 4, 74), (basex + 130, 104), stroke: 1.5pt + rgb("#2f6fa8"))
  // 振子逐渐变长
  for i in range(0, 11) {
    let t = i / 10.0
    let x = basex + 8 + t * 122
    let y = 76 + t * 28
    let len = 12 + t * 26
    ln(u, (x, y - len * 0.5), (x, y + len * 0.5), stroke: 0.7pt + rgb("#555555"))
  }
  // 反射与支撑轮廓
  pl(u, ((basex + 18, 176), (basex + 92, 58), (basex + 138, 108), (basex + 30, 190)), stroke: 0.5pt + rgb("#b0b0b0"))

  // ---------- 右侧曲线图 ----------
  let ox = 360.0
  let oy = 222.0
  let x1 = 655.0
  let yt = 44.0
  // 坐标轴与网格
  for i in range(0, 9) {
    let y = oy - i * 21.5
    ln(u, (ox, y), (x1, y), stroke: 0.4pt + rgb("#c8c8c8"))
    txt(u, ox - 6, y, str(i * 5), size: 6pt, anchor: "right")
  }
  ln(u, (ox, yt), (ox, oy), stroke: 0.7pt + ink)
  ln(u, (ox, oy), (x1, oy), stroke: 0.7pt + ink)
  // x 轴刻度（对数）：100, 1000, 10000 (Frequency in MHz，到 6000)
  for (xv, lab) in ((0.34, "100"), (0.68, "1000"), (0.98, "6000")) {
    let x = ox + (x1 - ox) * xv
    ln(u, (x, oy), (x, oy + 4), stroke: 0.6pt + ink)
    txt(u, x, oy + 14, lab, size: 6pt)
  }
  for i in range(0, 30) {
    let x = ox + 8 + i * 9.6
    if x < x1 - 4 { ln(u, (x, oy), (x, oy + 2), stroke: 0.4pt + ink) }
  }
  txt(u, 540, 250, "频率（MHz）", size: 7pt)
  txt(u, ox - 34, 130, "天线系数，单位 dB(1/m)", size: 7pt, angle: 90deg)
  // 折线数据（按原图走势）
  let dat = (
    (360.0, 78.0), (368, 93), (378, 122), (388, 140), (400, 150), (412, 152),
    (420, 130), (428, 122), (440, 128), (452, 134), (466, 132), (480, 120),
    (492, 118), (504, 131), (516, 128), (532, 124), (548, 108), (564, 102),
    (580, 82), (596, 78), (612, 68), (628, 60), (644, 52), (656, 46),
  )
  pl(u, dat, stroke: 1.0pt + rgb("#1f4e9c"))
})
