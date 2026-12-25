#import "../_vec_common.typ": *
// 组织切片内四类细胞（DCs / other_cells / T_cells / Tumor）的相对风险热图
#fig(1120, 1120, 11.5 / 1120, P => {
  draw.rect(P(0, 0), P(1120, 1120), fill: white, stroke: none)
  t(P, 290, 40, [rr], size: 14pt, anchor: "center")
  let cl(x) = int(calc.max(0, calc.min(255, calc.round(x))))
  let col(v) = {
    // 蓝→紫→橙→黄 (0..1)
    if v < 0.33 { rgb(cl(10 + 90 * v / 0.33), cl(10 + 30 * v / 0.33), cl(130 + 60 * v / 0.33)) }
    else if v < 0.66 { rgb(cl(100 + 150 * (v - 0.33) / 0.33), cl(40 + 70 * (v - 0.33) / 0.33), cl(190 - 150 * (v - 0.33) / 0.33)) }
    else { rgb(cl(250), cl(110 + 130 * (v - 0.66) / 0.34), cl(40 - 20 * (v - 0.66) / 0.34)) }
  }
  // 组织区域形状（圆角不规则斑块）
  let blobs = ((250, 280, 130, 170), (770, 290, 120, 170), (260, 820, 130, 160), (780, 820, 125, 165))
  let titles = ("DCs", "other_cells", "T_cells", "Tumor")
  // 各面板的密度场函数
  let dens(k, x, y, cx, cy) = {
    if k == 0 { 0.06 + 0.02 * calc.sin(x * 0.05) }
    else if k == 1 { 0.45 + 0.3 * calc.sin(x * 0.07) * calc.cos(y * 0.06) + 0.25 * calc.exp(-((x - cx + 60) * (x - cx + 60) + (y - cy) * (y - cy)) / 6000.0) }
    else if k == 2 { 0.42 + 0.32 * calc.sin(x * 0.08 + 1) * calc.cos(y * 0.05) + 0.2 * calc.cos(x * 0.04 - y * 0.07) }
    else {
      let d1 = calc.exp(-((x - cx - 40) * (x - cx - 40) + (y - cy - 30) * (y - cy - 30)) / 1800.0)
      let d2 = calc.exp(-((x - cx + 50) * (x - cx + 50) + (y - cy - 60) * (y - cy - 60)) / 1400.0)
      0.08 + 0.85 * calc.max(d1, d2)
    }
  }
  for (k, (cx, cy, rx, ry)) in blobs.enumerate() {
    let xa = 90 + calc.rem(k, 2) * 450
    let ya = 100 + calc.floor(k / 2) * 480
    let gx = xa + 80
    let gy = ya + 40
    t(P, gx + rx, gy - 20, titles.at(k), size: 8pt, anchor: "center")
    // 区域形状：裁剪到椭圆内的网格
    for i in range(-rx, rx + 1, step: 7) {
      for j in range(-ry, ry + 1, step: 7) {
        let dx = i / rx
        let dy = j / ry
        let rr2 = dx * dx + dy * dy
        // 不规则边缘
        let edge = 1.0 + 0.12 * calc.sin((calc.atan2(j, i) / 1rad) * 3 + k)
        if rr2 < edge * edge {
          let v = dens(k, i, j, 0, 0)
          v = calc.max(0, calc.min(1, v))
          draw.rect(P(gx + rx + i, gy + ry + j), P(gx + rx + i + 7, gy + ry + j + 7), fill: col(v), stroke: none)
        }
      }
    }
    // 色标
    let bx = xa + 290
    let by = ya + 50
    for m in range(30) {
      let v = 1 - m / 29
      draw.rect(P(bx, by + m * 8), P(bx + 14, by + (m + 1) * 8), fill: col(v), stroke: none)
    }
    draw.rect(P(bx, by), P(bx + 14, by + 240), fill: none, stroke: (paint: black, thickness: 0.8pt))
    for (yy, s) in ((by, [0.8]), (by + 80, [0.6]), (by + 160, [0.4]), (by + 240, [0.2])) { t(P, bx + 20, yy, s, size: 6.5pt) }
  }
})
