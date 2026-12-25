// 图 C.3 向量与标量相乘：k > 1 同向伸长，k < 0 反向
#import "./_kit.typ": *
#fig(375, 122, 11.0, u => {
  // 左：原向量 A
  arr(u, (78, 196), (106, 120), t: 1.4pt, scale: 0.42)
  txt(u, 108, 154, "$arrow(A)$", size: 8pt)
  // 中：kA (k > 1)
  arr(u, (206, 196), (270, 68), t: 1.4pt, scale: 0.42)
  txt(u, 226, 128, "$k arrow(A)$", size: 8pt, anchor: "left")
  txt(u, 226, 146, "什么时候 $k > 1$", size: 8pt, anchor: "left")
  // 右：kA (k < 0)
  arr(u, (332, 132), (300, 196), t: 1.4pt, scale: 0.42)
  txt(u, 300, 104, "$k arrow(A)$", size: 8pt)
  txt(u, 300, 122, "什么时候 $k < 0$", size: 8pt)
})
