// 图 12.5：6 种模型 × 5 种样本量（n）下调优器在各排名上的频率热图矩阵
#set page(width: 14cm, height: 14cm * 1188 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 1188
#let u = 14cm / W

#let ncols = ("n: 10000", "n: 17783", "n: 31623", "n: 56234", "n: 1e+05")
#let models = ("cvglmnet", "rpart", "xgboost", "ranger", "kkn", "svm")
#let rnd(i, j) = calc.rem(calc.abs(calc.sin(i * 12.9898 + j * 78.233) * 43758.5453), 1.0)

// 热图单元格着色：SPOT/RS/default × rank1..3 的典型频率模式
#let shade(r, c, seed) = {
  let base = if (r == 0 and c == 0) or (r == 1 and c == 1) or (r == 2 and c == 2) { 0.78 } else if (r == 0 and c == 1) or (r == 1 and c == 0) { 0.28 } else if (r == 0 and c == 2) { 0.10 } else if (r == 1 and c == 2) { 0.12 } else { 0.06 }
  let v = base + (rnd(seed, r * 3 + c) - 0.5) * 0.22
  v = calc.max(0.0, calc.min(1.0, v))
  rgb(int(255 - (255 - 58) * v), int(255 - (255 - 44) * v), int(255 - (255 - 144) * v))
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  let x0 = 105
  let cw = 212
  let gap = 8
  let y0 = 70
  let rh = 165
  let gapy = 25
  let cellw = cw / 3
  let cellh = (rh - 20) / 3

  // 顶部 n 分面条
  for k in range(0, 5) {
    let cx = x0 + k * (cw + gap)
    rect(u, cx, 25, cx + cw, 68, fill: rgb("#E3E3E3"), color: rgb("#333333"), thick: 1.0pt)
    lbl(u, cx + cw / 2, 47, ncols.at(k), size: 7.5pt)
  }

  for m in range(0, 6) {
    let cy0 = y0 + m * (rh + gapy)
    for k in range(0, 5) {
      let cx = x0 + k * (cw + gap)
      // 3×3 单元格
      for r in range(0, 3) {
        for c in range(0, 3) {
          let tx = cx + c * cellw
          let ty = cy0 + r * cellh
          rect(u, tx, ty, tx + cellw, ty + cellh, fill: shade(r, c, m * 50 + k * 7 + 1), color: white, thick: 1.2pt)
        }
      }
      // 每行左侧行标签（只画在第一列）
      if k == 0 {
        for (r, s) in ((0, [SPOT]), (1, [RS]), (2, [默认])) {
          lbl(u, cx - 6, cy0 + (r + 0.5) * cellh + 1, s, size: 5.5pt, anchor: "east")
        }
      }
      // 底部刻度（只有最后一行模型）
      if m == 5 {
        for c in range(0, 3) { lbl(u, cx + (c + 0.5) * cellw, cy0 + rh + 12, c + 1, size: 7pt) }
      }
    }
    // 右侧模型条
    let sx = x0 + 5 * (cw + gap) + 4
    rect(u, sx, cy0, sx + 28, cy0 + rh, fill: rgb("#E3E3E3"), color: rgb("#333333"), thick: 1.0pt)
    lbl(u, sx + 14, cy0 + rh / 2, models.at(m), size: 6.5pt, rot: -90deg)
  }

  lbl(u, 50, 610, [调优器], size: 11pt, rot: -90deg)
  lbl(u, 650, 1160, [排名], size: 12pt)

  // 图例色标
  let mix(t) = rgb(int(255 - (255 - 58) * t), int(255 - (255 - 44) * t), int(255 - (255 - 144) * t))
  for k in range(0, 40) {
    let yy = y0 + k * (220 / 40)
    rect(u, 1290, yy, 1345, yy + 220 / 40, fill: mix(1 - k / 39), color: none)
  }
  lbl(u, 1250, 75, [频数], size: 10pt, anchor: "west")
  for (t, s) in ((1.0, "1.00"), (0.75, "0.75"), (0.50, "0.50"), (0.25, "0.25")) {
    lbl(u, 1356, y0 + (1 - t) * 220, s, size: 8pt, anchor: "west")
  }
})
