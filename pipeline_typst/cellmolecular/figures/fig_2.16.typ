// 图 2.16 α/β 葡萄糖聚合：淀粉/糖原与纤维素
#import "_kit.typ": *
#let fs(n) = n * (11.5 / 1219) * 28.3465pt

// 简化的 Haworth 六元环
#let ring(P, cx, cy, kind) = {
  poly((P(cx - 45, cy - 26), P(cx + 42, cy - 30), P(cx + 20, cy + 14), P(cx - 32, cy + 12)), close: true, fill: rgb(240, 240, 240), color: rgb(100, 100, 100), lw: 2pt)
  txt(P(cx + 45, cy - 28), "O", size: fs(16), weight: "bold")
  txt(P(cx - 45, cy - 55), "CH₂OH", size: fs(15), weight: "bold")
  seg(P(cx - 42, cy - 42), P(cx - 42, cy - 32), lw: 1.8pt, color: black)
  txt(P(cx - 55, cy - 8), "4", size: fs(12), weight: "bold")
  txt(P(cx + 42, cy - 14), "1", size: fs(12), weight: "bold")
  seg(P(cx - 28, cy + 12), P(cx - 28, cy + 28), lw: 1.8pt, color: black)
  txt(P(cx - 38, cy + 40), "H", size: fs(15), weight: "bold")
  txt(P(cx + 50, cy - 2), if kind == "β" { "OH" } else { "O" }, size: fs(15), weight: "bold")
}

#fig(1219, 832, (u, P) => {
  let red = rgb(230, 30, 30)
  let blue = rgb(20, 40, 220)
  txtl(P(609, 15), (
    "(d)葡萄糖的α和β异构体缩合形成",
    "两类具有不同物理性质的聚合物",
    "和化学性质",
  ), size: fs(44), lh: 1.08, weight: "bold")
  // ===== 上半：α 聚合物 =====
  txt(P(590, 195), [#text(fill: blue, weight: "bold")[柔性聚合物] #text(weight: "bold")[具有α1,4糖苷键]], size: fs(32))
  ring(P, 115, 290, "α")
  ring(P, 300, 290, "α")
  txt(P(115, 375), "α-葡萄糖", size: fs(32), weight: "bold", fill: blue)
  txt(P(300, 375), "α-葡萄糖", size: fs(32), weight: "bold", fill: blue)
  txt(P(185, 248), "OH", size: fs(24), weight: "bold", fill: red)
  txt(P(215, 325), "HO", size: fs(24), weight: "bold", fill: red)
  arrow(P(380, 300), P(470, 300), lw: 4pt, color: black, head: 14)
  txt(P(425, 265), "HOH", size: fs(26), weight: "bold", fill: red)
  for k in range(4) {
    let cx = 560 + k * 150
    ring(P, cx, 300, "α")
    if k < 3 {
      seg(P(cx + 62, 292), P(cx + 88, 300), lw: 2.5pt, color: black)
      txt(P(cx + 75, 285), "O", size: fs(20), weight: "bold")
    }
  }
  txtl(P(760, 415), ("储存多糖", "例如淀粉、糖原"), size: fs(40), lh: 1.06, weight: "bold", style: "italic")
  // ===== 下半：β 聚合物 =====
  txt(P(590, 565), [#text(fill: blue, weight: "bold")[刚性聚合物] #text(weight: "bold")[具有β1,4糖苷键]], size: fs(32))
  ring(P, 115, 655, "β")
  ring(P, 300, 655, "β")
  txt(P(115, 735), "β-葡萄糖", size: fs(32), weight: "bold", fill: blue)
  txt(P(300, 735), "β-葡萄糖", size: fs(32), weight: "bold", fill: blue)
  txt(P(185, 612), "OH", size: fs(24), weight: "bold", fill: red)
  txt(P(215, 690), "HO", size: fs(24), weight: "bold", fill: red)
  arrow(P(380, 665), P(470, 665), lw: 4pt, color: black, head: 14)
  txt(P(425, 630), "HOH", size: fs(26), weight: "bold", fill: red)
  for k in range(4) {
    let cx = 560 + k * 150
    let cy = if calc.even(k) { 675 } else { 655 }
    ring(P, cx, cy, "β")
    if k < 3 {
      seg(P(cx + 62, cy + 2), P(cx + 88, cy + 10), lw: 2.5pt, color: black)
      txt(P(cx + 75, cy - 8), "O", size: fs(20), weight: "bold")
    }
  }
  txtl(P(760, 730), ("结构多糖", "例如，纤维素、甲壳质"), size: fs(38), lh: 1.06, weight: "bold", style: "italic")
})
