// 图 15.16 ESD 电流波形（IEC 61000-4-2，t_r、30ns、60ns）与 ESD 能量-电压关系
#import "./_kit.typ": *
#fig(657, 294, 12.5, u => {
  let bc = rgb("#1f4e9c")
  // ---------- 左：ESD 电流波形 ----------
  let ox = 102.0
  let oy = 250.0
  let x1 = 340.0
  let y1 = 28.0
  arr(u, (ox, oy), (x1, oy), t: 1.0pt)
  arr(u, (ox, oy), (ox, y1), t: 1.0pt)
  txt(u, 8, 30, "峰值电流 $I$", size: 7.5pt, anchor: "left")
  txt(u, 340, oy + 14, "$t$", size: 8pt, anchor: "left")
  // 水平参考线
  for (v, lab) in ((0.9, "90%"), (1.0, "100%"), (0.5, "50%")) {
    let y = oy - v * 190.0
    ln(u, (ox + 10, y), (320, y), stroke: 0.5pt + gray, dash: (4pt, 2.5pt))
    txt(u, ox - 4, y, lab, size: 5.5pt, anchor: "right")
  }
  ln(u, (ox + 10, oy - 0.1 * 190), (320, oy - 0.1 * 190), stroke: 0.5pt + gray, dash: (4pt, 2.5pt))
  txt(u, ox - 4, oy - 0.1 * 190, "10%", size: 5.5pt, anchor: "right")
  txt(u, 196, oy - 0.44 * 190, "$I$ 30 纳秒时", size: 6pt)
  txt(u, 260, oy - 0.12 * 190, "$I$ 60 纳秒时", size: 6pt)
  // 波形：快速上升至 100%，然后指数衰减并带小平台
  let pts = ((ox + 52, oy), (ox + 60, oy - 30), (ox + 68, oy - 150), (ox + 74, oy - 190), (ox + 88, oy - 140), (ox + 104, oy - 90), (ox + 132, oy - 80), (ox + 170, oy - 104), (ox + 212, oy - 80), (ox + 258, oy - 40), (ox + 306, oy - 14), (x1 - 4, oy - 6))
  curve(u, pts, stroke: 1.4pt + bc)
  // 时间标注
  ln(u, (ox + 52, oy), (ox + 52, oy + 14), stroke: 0.6pt + ink)
  ln(u, (ox + 74, oy + 14), (ox + 74, oy + 28), stroke: 0.6pt + ink)
  ln(u, (ox + 52, oy + 14), (ox + 74, oy + 14), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 220, oy + 26, "$t_r = 0.7 \"to\" 1 \"nsec\"$", size: 6pt)
  // 30 ns / 60 ns 双箭头
  ln(u, (ox + 70, oy + 44), (ox + 130, oy + 44), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  ln(u, (ox + 70, oy + 38), (ox + 70, oy + 50), stroke: 0.5pt + ink)
  ln(u, (ox + 130, oy + 38), (ox + 130, oy + 50), stroke: 0.5pt + ink)
  txt(u, 200, oy + 46, "30纳秒", size: 6pt)
  ln(u, (ox + 70, oy + 64), (ox + 210, oy + 64), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  ln(u, (ox + 210, oy + 58), (ox + 210, oy + 70), stroke: 0.5pt + ink)
  txt(u, 300, oy + 66, "60纳秒", size: 6pt)

  // ---------- 右：ESD 能量 ----------
  let bx0 = 430.0
  let by0 = 238.0
  let bx1 = 640.0
  let by1 = 40.0
  // x 轴 0..15 kV；y 轴 0..20 mJ
  let xp(v) = bx0 + v / 15.0 * (bx1 - bx0)
  let yp(e) = by0 - e / 20.0 * (by0 - by1)
  for i in range(0, 8) {
    let x = xp(i * 2)
    ln(u, (x, by1), (x, by0), stroke: 0.35pt + rgb("#c8c8c8"))
    if i <= 7 { txt(u, x, by0 + 12, str(i * 2), size: 5.5pt) }
  }
  for i in range(0, 11) {
    let y = yp(i * 2)
    ln(u, (bx0, y), (bx1, y), stroke: 0.35pt + rgb("#c8c8c8"))
    txt(u, bx0 - 6, y, str(i * 2), size: 5.5pt, anchor: "right")
  }
  ln(u, (bx0, by1), (bx0, by0), stroke: 0.7pt + ink)
  ln(u, (bx0, by0), (bx1, by0), stroke: 0.7pt + ink)
  txt(u, 536, by0 + 28, "标称 ESD 开路", size: 6.5pt)
  txt(u, 536, by0 + 40, "峰值脉冲电压 $V_p$ [电压]", size: 6.5pt)
  txt(u, 392, 140, "静电放电最大值", size: 6.5pt, angle: 90deg)
  txt(u, 404, 140, "脉冲能量 $E$ [毫焦耳]]", size: 6.5pt, angle: 90deg)
  // 公式
  txt(u, 520, 60, "$E = 1/2 dot C dot V_p^2 = frac(150 [\"pF\"], 2) V_p^2$", size: 7pt)
  // 曲线 E = 0.5*150pF*V^2 = 0.075 * V(kV)^2 (mJ)；V=15 → 16.9 mJ
  let pts = range(0, 80).map(i => {
    let v = i / 79.0 * 15.0
    (xp(v), yp(0.075 * v * v))
  })
  curve(u, pts, stroke: 1.4pt + bc)
})
