// 图 11.12 Lady Loretta 硫化物与重晶石硫同位素箱线图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 536 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 536
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  box_rows(u, 340, 25, 1090, 390, -10, 50, (
    ([全岩黄铁矿], 3, 8.5, 12, 16, 23, rgb("#e8e85a"), 12.5, [n=16], ()),
    ([全岩闪锌矿], 11, 13, 15.5, 18, 20, rgb("#f0b040"), 15.2, [n=8], ()),
    ([全岩方铅矿], 9, 11, 12.5, 15, 19, rgb("#4aa0c8"), 12.5, [n=7], ())),
    xlabel: [$δ^(34)"S"$ (‰)], xstep: 10)
  // TSR 温度虚线
  for (x, t) in ((8, "100°C"), (13, "150°C"), (19, "200°C"), (23, "250°C")) {
    let xx = 340 + (x + 10) / 60 * 1090
    ln(u, xx, 25, xx, 415, c: rgb("#4a7ac8"), w: 1.5pt, dash: "dashed"); txt(u, xx + 8, 55, t, size: 10pt, rot: -90deg)
  }
  // 重晶石
  el(u, 1180, 80, 20, 45, fill: rgb("#7fc87f"), stroke: black, sw: 1pt)
  txt(u, 1220, 80, [全岩重晶石], size: 11pt, anchor: "west"); txt(u, 1300, 80, [n=3], size: 10pt, anchor: "west")
  // 海水/湖水硫酸盐
  ln(u, 340 + (31 + 10) / 60 * 1090, 25, 340 + (31 + 10) / 60 * 1090, 415, c: rgb("#4a7ac8"), w: 4pt)
  txt(u, 340 + (31 + 10) / 60 * 1090 + 12, 220, [海水/湖水硫酸盐], size: 12pt, rot: -90deg)
})
