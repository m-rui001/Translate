// 图 2.12 葡萄糖的直链形式（d-葡萄糖与 l-葡萄糖）
#import "_kit.typ": *

#fig(899, 552, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4426
  let blue = rgb(20, 40, 220)
  let pink = rgb(230, 60, 170)
  txt(P(449, 28), "直链形式的葡萄糖", size: fs(50), weight: "bold")
  // 单个直链葡萄糖
  let glucose(cx, top, kind) = {
    // 编号 1-6 的碳，垂直排列 y=top + (i-1)*66
    let ys(i) = top + (i - 1) * 60
    for i in range(1, 7) {
      let y = ys(i)
      // 碳原子 C
      txt(P(cx, y), "C", size: fs(40), weight: "bold", fill: if i == 6 { blue } else { black })
      // 粉色小号编号（左上）
      txt(P(cx - 30, y - 20), str(i), size: fs(22), weight: "bold", fill: pink)
      // 上下连接
      if i > 1 { seg(P(cx, y - 42), P(cx, y - 25), lw: 2pt, color: black) }
      if i < 6 { seg(P(cx, y + 25), P(cx, y + 42), lw: 2pt, color: black) }
    }
    // C1：H（左）+ =O（右）
    txt(P(cx - 60, ys(1) - 35), "H", size: fs(40), weight: "bold")
    seg(P(cx - 36, ys(1) - 30), P(cx - 10, ys(1) - 15), lw: 2pt, color: black)
    txt(P(cx + 52, ys(1) - 48), "O", size: fs(40), weight: "bold")
    seg(P(cx + 16, ys(1) - 8), P(cx + 36, ys(1) - 40), lw: 2pt, color: black)
    seg(P(cx + 28, ys(1) - 8), P(cx + 48, ys(1) - 38), lw: 2pt, color: black)
    // C2：H 左，OH 右
    txt(P(cx - 62, ys(2)), "H", size: fs(40), weight: "bold")
    seg(P(cx - 40, ys(2)), P(cx - 18, ys(2)), lw: 2pt, color: black)
    txt(P(cx + 68, ys(2)), "OH", size: fs(40), weight: "bold")
    seg(P(cx + 18, ys(2)), P(cx + 40, ys(2)), lw: 2pt, color: black)
    // C3：HO 左，H 右
    txt(P(cx - 70, ys(3)), "HO", size: fs(40), weight: "bold")
    seg(P(cx - 42, ys(3)), P(cx - 18, ys(3)), lw: 2pt, color: black)
    txt(P(cx + 62, ys(3)), "H", size: fs(40), weight: "bold")
    seg(P(cx + 18, ys(3)), P(cx + 40, ys(3)), lw: 2pt, color: black)
    // C4：H 左，OH 右
    txt(P(cx - 62, ys(4)), "H", size: fs(40), weight: "bold")
    seg(P(cx - 40, ys(4)), P(cx - 18, ys(4)), lw: 2pt, color: black)
    txt(P(cx + 68, ys(4)), "OH", size: fs(40), weight: "bold")
    seg(P(cx + 18, ys(4)), P(cx + 40, ys(4)), lw: 2pt, color: black)
    // C5：H 左，OH 右
    txt(P(cx - 62, ys(5)), "H", size: fs(40), weight: "bold")
    seg(P(cx - 40, ys(5)), P(cx - 18, ys(5)), lw: 2pt, color: black)
    txt(P(cx + 68, ys(5)), "OH", size: fs(40), weight: "bold")
    seg(P(cx + 18, ys(5)), P(cx + 40, ys(5)), lw: 2pt, color: black)
    // C6：d 型 H 左 OH 右（蓝）；l 型 HO 左 H 右（蓝）
    if kind == "d" {
      txt(P(cx - 62, ys(6)), "H", size: fs(40), weight: "bold", fill: blue)
      seg(P(cx - 40, ys(6)), P(cx - 18, ys(6)), lw: 2pt, color: black)
      txt(P(cx + 68, ys(6)), "OH", size: fs(40), weight: "bold", fill: blue)
      seg(P(cx + 18, ys(6)), P(cx + 40, ys(6)), lw: 2pt, color: black)
    } else {
      txt(P(cx - 72, ys(6)), "HO", size: fs(40), weight: "bold", fill: blue)
      seg(P(cx - 42, ys(6)), P(cx - 18, ys(6)), lw: 2pt, color: black)
      txt(P(cx + 62, ys(6)), "H", size: fs(40), weight: "bold", fill: blue)
      seg(P(cx + 18, ys(6)), P(cx + 40, ys(6)), lw: 2pt, color: black)
    }
    // 底端 H
    txt(P(cx, ys(6) + 52), "H", size: fs(40), weight: "bold")
    seg(P(cx, ys(6) + 25), P(cx, ys(6) + 36), lw: 2pt, color: black)
  }
  glucose(235, 88, "d")
  glucose(600, 88, "l")
  txt(P(235, 468), "D-葡萄糖", size: fs(36), weight: "bold")
  txt(P(600, 468), "L-葡萄糖", size: fs(36), weight: "bold")
  // 底部结论（两行）
  txt(P(449, 505), "Positions of H and OH on the #5C make", size: fs(42), weight: "bold")
  txt(P(449, 538), "这些糖有旋光异构体（对映体）", size: fs(42), weight: "bold")
  // 蓝色强调超出画布底部，使用原图高度 552 时第二行需在 540 内：调整
})
