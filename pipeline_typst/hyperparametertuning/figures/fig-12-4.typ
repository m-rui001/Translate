// 图 12.4：6 种模型下调优器的 rmse 箱线图（分面 3 行 × 2 列）
#set page(width: 14cm, height: 14cm * 932 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 932
#let u = 14cm / W
#let dcol = rgb("#4D4D4D")

#let panel(x0, y0, w, h, title, ticks, boxes, extra) = {
  rect(u, x0, y0, x0 + w, y0 + 34, fill: rgb("#E3E3E3"), color: rgb("#333333"), thick: 0.9pt)
  lbl(u, x0 + w / 2, y0 + 18, title, size: 8.5pt)
  rect(u, x0, y0 + 34, x0 + w, y0 + h, fill: white, color: rgb("#333333"), thick: 0.9pt)
  let py0 = y0 + 34
  let py1 = y0 + h
  let rh = (py1 - py0) / 3
  for r in range(0, 3) { seg(u, x0, py0 + (r + 0.5) * rh, x0 + w, py0 + (r + 0.5) * rh, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for k in range(1, 4) { seg(u, x0 + k * w / 4, py0, x0 + k * w / 4, py1, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for (r, s) in ((0, [RS]), (1, [SPOT]), (2, [默认])) { lbl(u, x0 - 6, py0 + (r + 0.5) * rh + 1, s, size: 7.5pt, anchor: "east") }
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
  for (v, s) in ticks { lbl(u, x0 + v * w, py1 + 20, s, size: 7.5pt) }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  let cw = 540
  let pxL = 130
  let pxR = 745
  let ph = 270

  panel(pxL, 40, cw, ph, [模型：rpart], ((0.15, "−0.05"), (0.42, "0.00"), (0.62, "0.05"), (0.9, "0.10")),
    ((0, (0.22, 0.24, 0.26, 0.28, 0.30)), (1, (0.20, 0.22, 0.24, 0.27, 0.30)), (2, (0.78, 0.86, 0.93, 0.96, 0.99))), ((1, 0.37),))
  panel(pxL, 335, cw, ph, [模型：ranger], ((0.15, "−0.01"), (0.42, "0.00"), (0.72, "0.01"), (0.9, "0.02")),
    ((0, (0.22, 0.25, 0.27, 0.29, 0.31)), (1, (0.30, 0.36, 0.43, 0.48, 0.55)), (2, (0.72, 0.78, 0.85, 0.88, 0.92))), ((0, 0.36),))
  panel(pxL, 630, cw, ph, [模型：kknn], ((0.1, "−1"), (0.35, "0"), (0.72, "1"), (0.9, "1.5")),
    ((0, (0.28, 0.36, 0.44, 0.52, 0.60)), (1, (0.46, 0.50, 0.54, 0.58, 0.62)), (2, (0.64, 0.72, 0.80, 0.88, 0.96))), ((1, 0.35),))

  panel(pxR, 40, cw, ph, [模型：cvglmnet], ((0.08, "−0.02"), (0.42, "0.00"), (0.68, "0.02"), (0.9, "0.04")),
    ((0, (0.32, 0.40, 0.48, 0.55, 0.62)), (1, (0.30, 0.38, 0.46, 0.54, 0.62)), (2, (0.08, 0.12, 0.42, 0.80, 0.86))), ())
  panel(pxR, 335, cw, ph, [模型：xgboost], ((0.1, "0"), (0.6, "5"), (0.9, "10")),
    ((0, (0.06, 0.08, 0.09, 0.11, 0.13)), (1, (0.05, 0.07, 0.08, 0.10, 0.12)), (2, (0.88, 0.89, 0.90, 0.91, 0.92))), ())
  panel(pxR, 630, cw, ph, [模型：svm], ((0.1, "−0.5"), (0.4, "0.0"), (0.62, "0.5"), (0.8, "1.0"), (0.9, "1.5")),
    ((0, (0.10, 0.12, 0.14, 0.16, 0.18)), (1, (0.08, 0.10, 0.12, 0.14, 0.16)), (2, (0.78, 0.80, 0.82, 0.84, 0.86))), ((0, 0.07),))

  lbl(u, 26, 455, [调优器], size: 11pt, rot: -90deg)
  lbl(u, 687, 905, [rmse], size: 11pt)
})
