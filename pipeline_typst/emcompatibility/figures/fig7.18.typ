// 图 7.18 单端信号（Single-ended signal）：高/低电平与逻辑摆幅
#import "./_kit.typ": *
#fig(628, 166, 11.5, u => {
  // 参考电平虚线
  let hi = 44.0
  let lo = 105.0
  ln(u, (8, hi), (540, hi), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  ln(u, (8, lo), (540, lo), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  // 梯形脉冲序列 1 0 1 0 1
  let w = 62.0
  let x0 = 14.0
  let pts = ((x0, lo), (x0 + 18, lo), (x0 + 26, hi))
  for k in range(0, 5) {
    let xb = x0 + k * w
    if k == 0 {
      // 第一个上升沿
    } else {
      if calc.even(k) {
        // 0 → 1 上升
        pts.push((xb - 12, lo))
        pts.push((xb - 4, hi))
      } else {
        // 1 → 0 下降
        pts.push((xb - 12, hi))
        pts.push((xb - 4, lo))
      }
    }
    pts.push((xb + 42, if calc.even(k) { hi } else { lo }))
  }
  pts.push((535, lo))
  pl(u, pts, stroke: 1.2pt + blue)
  // 数字标注
  for (i, x) in (56.0, 118.0, 180.0, 242.0, 304.0).enumerate() {
    txt(u, x, (hi + lo) / 2, if calc.even(i) { "1" } else { "0" }, size: 7.5pt)
  }
  txt(u, 130, 22, "单端信号", size: 8pt)
  // 右侧电平标注
  txt(u, 550, hi, "$V_\"high\"$", size: 7pt, anchor: "left")
  txt(u, 550, lo, "$V_\"low\"$", size: 7pt, anchor: "left")
  ln(u, (566, hi), (566, lo), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35, fill: ink))
  txt(u, 578, (hi + lo) / 2, "$V_\"logic\"$", size: 7pt, anchor: "left")
  // 接地符号
  ln(u, (566, lo), (566, 128), stroke: 0.6pt + ink)
  ln(u, (552, 128), (580, 128), stroke: 0.8pt + ink)
  ln(u, (557, 134), (575, 134), stroke: 0.8pt + ink)
  ln(u, (562, 140), (570, 140), stroke: 0.8pt + ink)
})
