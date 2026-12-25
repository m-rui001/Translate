// 图 15.23 病毒 DNA 包装（体外包装成感染性重组病毒）
#import "_kit.typ": *

#fig(790, 543, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4321
  txt(P(395, 30), "包装病毒DNA", size: fs(44), weight: "bold")
  // 重组噬菌体小环群
  let small = ((285, 150, 30), (372, 108, 22), (378, 130, 46), (340, 190, 20), (460, 195, 28), (258, 225, 34), (420, 245, 27), (334, 238, 15))
  for (sx, sy, sr) in small {
    oval(P(sx, sy), sr, sr * 0.82, fill: white, color: black, lw: 4pt)
    oval(P(sx, sy), sr * 0.64, sr * 0.5, fill: white, color: black, lw: 3pt)
    arc_col(P(sx, sy), sr, sr * 0.82, 248, 285, rgb(0, 160, 40), lw: 5pt)
    arc_col(P(sx, sy), sr, sr * 0.82, 285, 328, rgb(220, 30, 30), lw: 5pt)
  }
  // 向下大箭头
  seg(P(343, 280), P(343, 420), lw: 4pt, color: black)
  poly((P(343, 445), P(325, 408), P(361, 408)), close: true, fill: black, color: black, lw: 0.5pt)
  // 分支到右侧说明
  bez((P(343, 322), P(385, 315), P(430, 312), P(458, 312)), lw: 4pt, color: black)
  txtl(P(462, 285), ("纯化的", "噬菌体", "包膜蛋白"), size: fs(30), lh: 1.12, weight: "bold", anchor: "left")
  // 底部文字
  txt(P(395, 485), "具有感染性的重组病毒！", size: fs(42), weight: "bold")
})
