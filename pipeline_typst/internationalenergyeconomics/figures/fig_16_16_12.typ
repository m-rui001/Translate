// ============================================================
// 图 16.12：单风电场、内蒙古区域与中国全国风电容量因子周变化（%）
// 原图 855×370 px；三条曲线（周一至周日）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.92cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 855
#let H = 370

#canvas(length: 16cm / 855, {
  rect(0, 0, W, H, fill: white)
  let x0 = 68.0
  let x1 = 660.0
  let y0 = 316.0
  let y1 = 20.0
  let ky = (y0 - y1) / 100.0
  // y 轴 0–100%，每 20%
  for i in range(0, 6) {
    let y = y0 - i * 20 * ky
    seg(x0, y, x1, y, col: rgb("#e3e3e3"), w: 0.6pt)
    txt(x0 - 10, y, str(i * 20) + "%", size: 8.5pt, fill: ink, anchor: "east")
  }
  seg(x0, y0, x1, y0, col: ink, w: 0.8pt)
  seg(x0, y1, x0, y0, col: rgb("#bfbfbf"), w: 0.8pt)
  let days = ("周一", "周二", "周三", "周四", "周五", "周六", "周日")
  for i in range(7) {
    let x = x0 + (i + 0.5) * (x1 - x0) / 7.0
    txt(x, y0 + 20, days.at(i), size: 9.5pt, fill: ink)
  }
  // 每周 84 个点（每天 12 个）
  let n = 84
  let X(i) = x0 + i * (x1 - x0) / (n - 1)
  let Y(v) = y0 - v * ky
  let yel = rgb("#f5b800")
  let cyan = rgb("#29a3cf")
  let org = rgb("#e67e22")
  let pr(i, seed) = { let q = calc.sin(i * 12.9898 + seed) * 43758.5453; q - calc.floor(q) }
  // 单风电场（高波动）
  let pts1 = ()
  let base1 = (42, 69, 50, 61, 23, 38, 26, 22, 20, 3, 38, 32, 46, 37, 17, 62, 71, 87, 75, 43, 21, 27, 35, 36, 87, 83, 76, 77, 62, 44, 53, 43, 28, 22, 20, 17, 55, 65, 99)
  for i in range(n) {
    let b = base1.at(calc.min(base1.len() - 1, calc.floor(i * base1.len() / n)))
    let v = calc.clamp(b + (pr(i, 1.3) - 0.5) * 10, 1, 100)
    pts1.push((X(i), Y(v)))
  }
  pline(pts1, col: yel, w: 2.4pt)
  // 内蒙古区域（较平滑）
  let base2 = (31, 28, 24, 27, 19, 24, 31, 36, 29, 26, 40, 48, 44, 36, 29, 24, 28, 35, 39, 29, 24, 21, 27, 33, 40, 38, 32, 24, 19, 21, 35, 45, 44, 49, 53, 54, 60, 64, 65)
  let pts2 = ()
  for i in range(n) {
    let b = base2.at(calc.min(base2.len() - 1, calc.floor(i * base2.len() / n)))
    let v = calc.clamp(b + (pr(i, 3.7) - 0.5) * 5, 8, 80)
    pts2.push((X(i), Y(v)))
  }
  pline(pts2, col: cyan, w: 2.4pt)
  // 中国全国（较平滑中等）
  let base3 = (28, 32, 24, 22, 18, 19, 12, 15, 17, 19, 22, 23, 20, 16, 19, 22, 25, 28, 30, 27, 24, 22, 18, 17, 22, 28, 32, 27, 24, 21, 18, 17, 15, 14, 17, 18, 20, 22, 41)
  let pts3 = ()
  for i in range(n) {
    let b = base3.at(calc.min(base3.len() - 1, calc.floor(i * base3.len() / n)))
    let v = calc.clamp(b + (pr(i, 5.9) - 0.5) * 3, 10, 50)
    pts3.push((X(i), Y(v)))
  }
  pline(pts3, col: org, w: 2.4pt)

  // 右侧标签
  txt(674, 36, "单个风电场", size: 9.5pt, fill: yel, weight: "bold", anchor: "west")
  txt(674, 134, "内蒙古", size: 9.5pt, fill: cyan, weight: "bold", anchor: "west")
  txt(674, 150, "（中国地区）", size: 9.5pt, fill: cyan, weight: "bold", anchor: "west")
  txt(674, 204, "中国", size: 9.5pt, fill: org, weight: "bold", anchor: "west")
})
