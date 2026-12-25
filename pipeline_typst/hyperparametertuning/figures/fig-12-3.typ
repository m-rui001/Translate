// 图 12.3：4 种模型下调优器的 rmse 箱线图（分面 2 行 × 2 列）
#set page(width: 14cm, height: 14cm * 538 / 1284, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1284
#let H = 538
#let u = 14cm / W
#let dcol = rgb("#4D4D4D")

#let panel(x0, y0, w, h, title, ticks, boxes) = {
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
  for (v, s) in ticks { lbl(u, x0 + v * w, py1 + 20, s, size: 7.5pt) }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  let cw = 500
  let ph = 210
  panel(110, 20, cw, ph, [模型：rpart], ((0.05, "−0.5"), (0.35, "0.0"), (0.62, "0.5"), (0.9, "1.0")),
    ((0, (0.05, 0.07, 0.08, 0.10, 0.12)), (1, (0.04, 0.06, 0.07, 0.09, 0.11)), (2, (0.72, 0.73, 0.74, 0.75, 0.76))), )
  panel(740, 20, cw, ph, [模型：cvglmnet], ((0.08, "−0.01"), (0.42, "0.00"), (0.68, "0.01"), (0.9, "0.03")),
    ((0, (0.08, 0.10, 0.14, 0.40, 0.44)), (1, (0.06, 0.08, 0.12, 0.42, 0.46)), (2, (0.06, 0.08, 0.40, 0.85, 0.88))), )
  panel(110, 280, cw, ph, [模型：ranger], ((0.08, "−0.02"), (0.4, "0.00"), (0.85, "0.04")),
    ((0, (0.28, 0.46, 0.52, 0.56, 0.60)), (1, (0.18, 0.32, 0.38, 0.44, 0.50)), (2, (0.68, 0.90, 0.95, 0.98, 1.0))), )
  panel(740, 280, cw, ph, [模型：xgboost], ((0.1, "−5"), (0.4, "0"), (0.7, "5"), (0.9, "15")),
    ((0, (0.05, 0.07, 0.08, 0.10, 0.12)), (1, (0.04, 0.06, 0.07, 0.09, 0.11)), (2, (0.85, 0.86, 0.87, 0.88, 0.89))), )

  lbl(u, 20, 270, [调优器], size: 11pt, rot: -90deg)
  lbl(u, 625, 520, [rmse], size: 11pt)
})
