// 图 11.2：默认（default）与调优（tuned）策略的性能（−reward）水平箱线图
#set page(width: 14cm, height: 14cm * 626 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 626
#let u = 14cm / W

// 单个箱线图：cy 行中心，box 左右边界，med 中位数，wl/wr 左右须端点
#let boxplot(cy, bl, med, br, wl, wr) = {
  let bh = 87
  // 须（虚线）+ 端帽
  seg(u, wl, cy, bl, cy, color: ink, thick: 1.4pt, dash: (6pt, 5pt))
  seg(u, br, cy, wr, cy, color: ink, thick: 1.4pt, dash: (6pt, 5pt))
  seg(u, wl, cy - 46, wl, cy + 46, color: ink, thick: 1.4pt)
  seg(u, wr, cy - 46, wr, cy + 46, color: ink, thick: 1.4pt)
  // 箱体
  rect(u, bl, cy - bh, br, cy + bh, fill: rgb("#D9D9D9"), color: ink, thick: 1.4pt)
  // 中位线（粗）
  seg(u, med, cy - bh, med, cy + bh, color: ink, thick: 3.6pt)
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  boxplot(151, 294.5, 403.5, 1040.5, 227, 1164.5)
  boxplot(371, 252.5, 393.5, 542.5, 133.5, 925.5)

  rect(u, 92, 25, 1206, 498, fill: none, color: ink, thick: 1.5pt)

  // y 轴
  lbl(u, 45, 151, [默认], size: 10pt, rot: -90deg)
  lbl(u, 45, 371, [调优], size: 10pt, rot: -90deg)
  seg(u, 92, 151, 104, 151, color: ink, thick: 1.3pt)
  seg(u, 92, 371, 104, 371, color: ink, thick: 1.3pt)

  // x 轴
  for (v, x) in ((140, 148), (160, 343.5), (180, 539), (200, 734.5), (220, 930), (240, 1125.5)) {
    seg(u, x, 498, x, 511, color: ink, thick: 1.3pt)
    lbl(u, x, 535, v, size: 10.5pt)
  }
  lbl(u, 650, 585, [表现（−奖励）], size: 12pt)
})
