// 图 12.2：6 种模型下调优器（RS/SPOT/default）的 mce 箱线图（分面 3 行 × 2 列）
#set page(width: 14cm, height: 14cm * 935 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 935
#let u = 14cm / W
#let dcol = rgb("#4D4D4D")

// 面板：x0,y0 左上；w,h 宽高；标题；x 轴刻度（相对 0..1 位置与文字）；箱体规格（相对位置）
#let panel(x0, y0, w, h, title, ticks, boxes, extra) = {
  // 分面标题条
  rect(u, x0, y0, x0 + w, y0 + 34, fill: rgb("#E3E3E3"), color: rgb("#333333"), thick: 0.9pt)
  lbl(u, x0 + w / 2, y0 + 18, title, size: 8.5pt)
  // 面板底与网格
  rect(u, x0, y0 + 34, x0 + w, y0 + h, fill: white, color: rgb("#333333"), thick: 0.9pt)
  let py0 = y0 + 34
  let py1 = y0 + h
  let rh = (py1 - py0) / 3
  for r in range(0, 3) {
    seg(u, x0, py0 + (r + 0.5) * rh, x0 + w, py0 + (r + 0.5) * rh, color: rgb("#EBEBEB"), thick: 0.6pt)
  }
  // 竖直网格线（每 0.25）
  for k in range(1, 4) { seg(u, x0 + k * w / 4, py0, x0 + k * w / 4, py1, color: rgb("#EBEBEB"), thick: 0.6pt) }
  // 行标签
  for (r, s) in ((0, [RS]), (1, [SPOT]), (2, [默认])) {
    lbl(u, x0 - 6, py0 + (r + 0.5) * rh + 1, s, size: 7.5pt, anchor: "east")
  }
  // 箱线图（相对位置 0..1 映射到面板宽度）
  for (r, box) in boxes {
    let cy = py0 + (r + 0.5) * rh
    let (wl, bl, med, br, wr) = box
    let X(v) = x0 + v * w
    let bh = rh * 0.42
    seg(u, X(wl), cy, X(bl), cy, color: dcol, thick: 1.0pt)
    seg(u, X(br), cy, X(wr), cy, color: dcol, thick: 1.0pt)
    rect(u, X(bl), cy - bh, X(br), cy + bh, fill: white, color: dcol, thick: 1.1pt)
    seg(u, X(med), cy - bh, X(med), cy + bh, color: dcol, thick: 2.4pt)
  }
  for (r, v) in extra { circ(u, x0 + v * w, py0 + (r + 0.5) * rh, 3.4, fill: rgb("#4D4D4D"), color: none) }
  // x 轴刻度标签
  for (v, s) in ticks { lbl(u, x0 + v * w, py1 + 20, s, size: 7.5pt) }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  let cw = 540
  let pxL = 130
  let pxR = 745
  let y1 = 40
  let y2 = 335
  let y3 = 630
  let ph = 270

  panel(pxL, y1, cw, ph, [模型：rpart], ((0.1, "−0.005"), (0.5, "0.000"), (0.9, "0.005")),
    ((0, (0.10, 0.14, 0.16, 0.20, 0.24)), (1, (0.13, 0.16, 0.20, 0.24, 0.29)), (2, (0.85, 0.90, 0.94, 0.98, 1.0))), ())
  panel(pxL, y2, cw, ph, [模型：ranger], ((0.1, "−0.0025"), (0.4, "0.0000"), (0.65, "0.0025"), (0.9, "0.0075")),
    ((0, (0.18, 0.30, 0.45, 0.52, 0.60)), (1, (0.28, 0.40, 0.51, 0.55, 0.62)), (2, (0.70, 0.80, 0.90, 0.95, 1.0))), ())
  panel(pxL, y3, cw, ph, [模型：kknn], ((0.12, "−0.005"), (0.4, "0.000"), (0.7, "0.005"), (0.95, "0.010")),
    ((0, (0.12, 0.22, 0.35, 0.42, 0.50)), (1, (0.16, 0.29, 0.38, 0.44, 0.52)), (2, (0.45, 0.62, 0.78, 0.87, 0.94))), ())
  panel(pxR, y1, cw, ph, [模型：cvglmnet], ((0.1, "−0.0025"), (0.4, "0.0000"), (0.65, "0.0025"), (0.9, "0.0050")),
    ((0, (0.08, 0.10, 0.14, 0.18, 0.24)), (1, (0.12, 0.15, 0.20, 0.26, 0.32)), (2, (0.42, 0.55, 0.90, 0.96, 1.0))), ((0, 0.52), (1, 0.62)))
  panel(pxR, y2, cw, ph, [模型：xgboost], ((0.1, "−0.005"), (0.45, "0.000"), (0.75, "0.005"), (0.95, "0.010")),
    ((0, (0.22, 0.30, 0.40, 0.48, 0.56)), (1, (0.26, 0.36, 0.46, 0.56, 0.68)), (2, (0.68, 0.78, 0.90, 0.95, 1.0))), ())
  panel(pxR, y3, cw, ph, [模型：svm], ((0.1, "−0.010"), (0.4, "−0.005"), (0.65, "0.000"), (0.9, "0.010")),
    ((0, (0.18, 0.27, 0.42, 0.50, 0.58)), (1, (0.30, 0.42, 0.50, 0.56, 0.63)), (2, (0.55, 0.65, 0.78, 0.86, 0.92))), ())

  lbl(u, 26, 455, [调优器], size: 11pt, rot: -90deg)
  lbl(u, 687, 920, [mce], size: 11pt)
})
