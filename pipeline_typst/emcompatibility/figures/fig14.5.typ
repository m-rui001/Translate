// 图 14.5 三个电路各自独立（星形）接地的电压降与电流关系
#import "./_kit.typ": *
#fig(488, 196, 11.5, u => {
  let bc = rgb("#1f4e9c")
  // 地母线
  ln(u, (12, 178), (476, 178), stroke: 1.2pt + ink)
  for i in range(0, 55) {
    let x = 16 + i * 8.4
    ln(u, (x, 190), (x + 5, 180), stroke: 0.35pt + rgb("#777777"))
  }
  ln(u, (12, 184), (476, 184), stroke: 0.7pt + ink)
  // 三个电路框与接地支路
  let branch(xc, label, idx) = {
    rect(u, xc - 42, 40, xc + 42, 112, fill: white, stroke: 1.0pt + ink)
    txt(u, xc, 72, label, size: 8pt)
    ln(u, (xc, 112), (xc, 122), stroke: 0.9pt + ink)
    circ(u, xc, 122, 3, fill: ink)
    ln(u, (xc, 122), (xc, 136), stroke: 0.9pt + ink)
    rect(u, xc - 11, 136, xc + 11, 172, fill: white, stroke: 0.9pt + ink)
    txt(u, xc - 16, 148, [$Z_(g#idx)$], size: 6.5pt, anchor: "right")
    ln(u, (xc, 172), (xc, 178), stroke: 0.9pt + ink)
    circ(u, xc, 178, 3, fill: ink)
    // 蓝箭
    arr(u, (xc, 114), (xc, 130), col: bc, t: 0.9pt, scale: 0.35)
    txt(u, xc + 8, 120, [$I_(g#idx)=I_#idx$], size: 6pt, fill: bc, anchor: "left")
    // 电压标注
    ln(u, (xc + 18, 138), (xc + 18, 170), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
    txt(u, xc + 24, 152, [$V_(g#idx)=I_(g#idx) Z_(g#idx)$], size: 6pt, anchor: "left")
    // 地符号
    ln(u, (xc - 10, 186), (xc + 10, 186), stroke: 0.9pt + ink)
    ln(u, (xc - 6, 191), (xc + 6, 191), stroke: 0.9pt + ink)
  }
  branch(78, "电路1", 1)
  branch(232, "电路2", 2)
  branch(390, "电路3", 3)
})
