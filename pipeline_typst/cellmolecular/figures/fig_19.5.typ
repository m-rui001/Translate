// 图 19.5 真核细胞周期研究第二步：追逐时间（chase）与标记细胞比例
#import "_kit.typ": *

#let cell(P, x, y, r, state) = {
  circ(P(x, y), r, fill: white, stroke: (paint: rgb(60, 60, 60), thickness: 1.5pt))
  let org = rgb(240, 130, 30)
  if state == "麻省理工学院" {
    // 分裂期：橙红 X + 灰纺锤
    oval(P(x, y), r * 0.62, r * 0.4, fill: rgb(255, 220, 200), color: rgb(180, 120, 90), lw: 1.2pt)
    seg(P(x - r * 0.5, y - r * 0.35), P(x + r * 0.5, y + r * 0.35), lw: 1.5pt, color: rgb(140, 100, 80))
    seg(P(x - r * 0.5, y + r * 0.35), P(x + r * 0.5, y - r * 0.35), lw: 1.5pt, color: rgb(140, 100, 80))
    seg(P(x - r * 0.3, y - r * 0.3), P(x + r * 0.1, y + r * 0.3), lw: 3pt, color: org)
    seg(P(x - r * 0.1, y - r * 0.35), P(x + r * 0.3, y + r * 0.25), lw: 3pt, color: org)
  } else if state == "黑暗的" {
    // 放射标记间期细胞：黑色核
    circ(P(x, y), r * 0.4, fill: rgb(20, 20, 20))
  } else if state == "拉米特" {
    // 标记的分裂期：黑色处 + 红 X
    oval(P(x, y), r * 0.62, r * 0.4, fill: rgb(255, 220, 210), color: rgb(180, 120, 90), lw: 1.2pt)
    seg(P(x - r * 0.35, y - r * 0.35), P(x + r * 0.35, y + r * 0.35), lw: 3pt, color: org)
    seg(P(x - r * 0.35, y + r * 0.35), P(x + r * 0.35, y - r * 0.35), lw: 3pt, color: org)
    circ(P(x, y), r * 0.22, fill: black)
  } else {
    oval(P(x, y), r * 0.34, r * 0.38, fill: org, color: rgb(170, 90, 20), lw: 1pt)
  }
}

#let slide(P, x0, y0, w, h) = {
  poly((P(x0, y0), P(x0 + w, y0 - h * 0.45), P(x0 + w, y0 - h * 0.45 + h), P(x0, y0 + h)), close: true, fill: rgb(245, 245, 245), color: black, lw: 4pt)
  poly((P(x0 + 22, y0 + 16), P(x0 + w - 22, y0 - h * 0.45 + 26), P(x0 + w - 22, y0 - h * 0.45 + h - 16), P(x0 + 22, y0 + h - 16)), close: true, fill: rgb(235, 235, 235), color: rgb(150, 150, 150), lw: 1.5pt)
}

// 生成一片细胞（带状态）
#let scatter(P, x0, y0, n, types) = {
  for k in range(n) {
    let px = x0 + 60 + calc.rem(k * 137.3, 500.0)
    let py = y0 + 28 + calc.rem(k * 73.7, 80.0)
    cell(P, px, py, 16, types.at(calc.rem(k, types.len())))
  }
}

#fig(803, 750, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4208
  txtl(P(402, 15), ("计算真核细胞周期", "– 步骤 2"), size: fs(50), lh: 1.05, weight: "bold")
  txt(P(190, 115), "追踪时间", size: fs(44), weight: "bold")
  // 时间轴大箭头（灰底黑边）
  poly((P(85, 160), P(125, 160), P(125, 700), P(145, 700), P(105, 750), P(65, 700), P(85, 700)), close: true, fill: rgb(210, 210, 210), color: black, lw: 3pt)
  let times = ((250, "3小时"), (400, "4小时"), (545, "5小时"), (695, "20小时"))
  for (y, s) in times {
    arrow(P(85, y), P(205, y), lw: 4pt, color: black, head: 14)
    txt(P(155, y - 30), s, size: fs(42), weight: "bold")
  }
  // 4 张玻片
  let ys = (180, 325, 470, 620)
  for y in ys { slide(P, 195, y, 590, 95) }
  scatter(P, 195, 180, 34, ("整数", "拉米特", "整数", "黑暗的", "整数", "整数", "麻省理工学院", "黑暗的", "整数", "整数", "拉米特", "黑暗的", "整数"))
  scatter(P, 195, 325, 34, ("整数", "黑暗的", "整数", "整数", "拉米特", "黑暗的", "整数", "整数", "拉米特", "黑暗的", "整数", "整数", "黑暗的"))
  scatter(P, 195, 470, 34, ("整数", "黑暗的", "整数", "整数", "黑暗的", "整数", "整数", "黑暗的", "整数", "整数", "黑暗的", "整数", "整数"))
  scatter(P, 195, 620, 34, ("整数", "整数", "拉米特", "整数", "黑暗的", "整数", "整数", "黑暗的", "整数", "拉米特", "整数", "黑暗的", "整数"))
})
