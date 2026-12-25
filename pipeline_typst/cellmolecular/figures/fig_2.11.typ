// 图 2.11 手性碳（不对称碳）与旋光异构体
#import "_kit.typ": *

#fig(980, 435, (u, P) => {
  let fs(n) = fpt(n, u) * 0.3446
  let blue = rgb(20, 40, 220)
  let grn = rgb(20, 160, 20)
  txt(P(490, 28), "手性（不对称）碳和光学异构体", size: fs(50), weight: "bold")
  // 两个手性分子
  let mol(cx, cy, mirror: false) = {
    // 中心绿圆
    circ(P(cx, cy), 56, fill: rgb(140, 210, 60), stroke: (paint: black, thickness: 1pt))
    txt(P(cx, cy), "C", size: fs(56), weight: "bold")
    // X 上方
    seg(P(cx, cy - 56), P(cx, cy - 100), lw: 3pt, color: black)
    txt(P(cx, cy - 130), "X", size: fs(56), weight: "bold")
    // Z 右下
    seg(P(cx + 30, cy + 50), P(cx + 62, cy + 95), lw: 3pt, color: black)
    txt(P(cx + 80, cy + 108), "Z", size: fs(56), weight: "bold")
    // 左右基团：左 W(蓝) 或 Y(绿)，右 Y(绿) 或 W(蓝)
    if not mirror {
      seg(P(cx - 52, cy + 20), P(cx - 105, cy + 42), lw: 3pt, color: black)
      txt(P(cx - 135, cy + 52), "W", size: fs(56), weight: "bold", fill: blue)
      seg(P(cx + 52, cy + 20), P(cx + 105, cy + 42), lw: 3pt, color: black)
      txt(P(cx + 130, cy + 52), "Y", size: fs(56), weight: "bold", fill: grn)
    } else {
      seg(P(cx - 52, cy + 20), P(cx - 105, cy + 42), lw: 3pt, color: black)
      txt(P(cx - 130, cy + 52), "Y", size: fs(56), weight: "bold", fill: grn)
      seg(P(cx + 52, cy + 20), P(cx + 105, cy + 42), lw: 3pt, color: black)
      txt(P(cx + 135, cy + 52), "W", size: fs(56), weight: "bold", fill: blue)
    }
  }
  mol(230, 200)
  mol(750, 200, mirror: true)
  txt(P(490, 395), "这些分子是不同的", size: fs(56), weight: "bold")
})
