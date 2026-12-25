// 图 15.21 中值滤波（Sort N values, set y[n] to middle value）
#import "./_kit.typ": *
#fig(573, 68, 12.5, u => {
  let dk = rgb("#333333")
  let y = 36.0
  txt(u, 4, y, "$x[n], x[n-1], ..., x[n-N]$", size: 7pt, anchor: "left")
  arr(u, (118, y), (160, y), t: 0.8pt)
  rect(u, 160, y - 22, 314, y + 22, fill: white, stroke: 1.0pt + dk)
  txt(u, 237, y - 8, "排序 $N$ 值在", size: 6.5pt)
  txt(u, 237, y + 6, "升序。", size: 6.5pt)
  arr(u, (314, y), (370, y), t: 0.8pt)
  txt(u, 342, y - 10, "$x'$", size: 7pt)
  rect(u, 370, y - 26, 506, y + 26, fill: white, stroke: 1.0pt + dk)
  txt(u, 438, y - 12, "套装 $y[n]$ = 值", size: 6.5pt)
  txt(u, 438, y + 2, "在中间", size: 6.5pt)
  txt(u, 438, y + 16, "位置在 $x'$.", size: 6.5pt)
  arr(u, (506, y), (534, y), t: 0.8pt)
  txt(u, 542, y, "$y[n]$", size: 7pt, anchor: "left")
})
