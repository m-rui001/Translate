// 图 3.4(b) —— 按 Run 分层的密度箱线图（原图 480×480，base R 风格）
// 8 个批次按字典序排列（10, 9, 4, 5, 6, 3 等文本顺序）；灰色箱体、黑色中位线与虚线须。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 7.5 / W

// 各批次的箱线图统计量：(标签, 下须, 下四分位, 中位数, 上四分位, 上须)
#let boxes = (
  ("10", 0.16, 0.34, 0.53, 1.13, 1.68), ("9", 0.17, 0.33, 0.52, 1.14, 1.66),
  ("4", 0.18, 0.35, 0.55, 1.13, 1.67), ("5", 0.16, 0.34, 0.53, 1.15, 1.68),
  ("6", 0.15, 0.33, 0.54, 1.17, 1.70), ("3", 0.17, 0.34, 0.52, 1.16, 1.85),
)

#fig(W, H, u, P => {
  let bx0 = 130
  let bx1 = 430
  let by0 = 90
  let by1 = 340
  let y(v) = 330 - v * 140.0 // 0..2.2
  let xc(i) = 165 + i * 47
  bpanel(P, bx0, by0, bx1, by1, sw: 1.2pt)
  for (i, (lab, w0, q1, med, q3, w1)) in boxes.enumerate() {
    let xx = xc(i)
    // 箱体
    box(P, xx - 13, y(q3), xx + 13, y(q1), fill: rgb("#D9D9D9"), paint: black, sw: 1.2pt)
    // 中位线（粗黑）
    seg(P, xx - 13, y(med), xx + 13, y(med), paint: black, sw: 3pt)
    // 上下须（虚线）
    seg(P, xx, y(q3), xx, y(w1), paint: black, sw: 1.1pt, dash: (4pt, 3pt))
    seg(P, xx, y(q1), xx, y(w0), paint: black, sw: 1.1pt, dash: (4pt, 3pt))
    seg(P, xx - 8, y(w1), xx + 8, y(w1), paint: black, sw: 1.1pt)
    seg(P, xx - 8, y(w0), xx + 8, y(w0), paint: black, sw: 1.1pt)
    // x 标签
    t(P, xx, by1 + 20, lab, size: 10pt, anchor: "center")
  }
  // y 刻度 0.0,0.5,1.0,1.5,2.0（竖排显示，原图略旋转）
  for (v, lab) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5"), (2.0, "2.0")) {
    seg(P, bx0, y(v), bx0 - 8, y(v), sw: 0.9pt)
    t(P, bx0 - 13, y(v), lab, size: 10pt, anchor: "center", rot: 90deg)
  }
  t(P, 280, 410, "Run", size: 11pt, anchor: "center")
  t(P, 45, 215, "密度", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
