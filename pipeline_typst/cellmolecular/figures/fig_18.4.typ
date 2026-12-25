// 图 18.4 中心粒/基体的 9 组三联体微管环（电镜横截面示意近似）
#import "_kit.typ": *

#fig(1236, 1001, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4858
  txtl(P(618, 18), (
    "9-三重态微管环的横截面，",
    "典型的中心粒和基体",
  ), size: fs(56), lh: 1.05, weight: "bold")
  // 电镜图（灰度颗粒背景）
  rect(P(148, 160), P(1090, 985), fill: rgb(215, 215, 215), color: rgb(120, 120, 120), lw: 1pt)
  // 颗粒纹理
  for k in range(2600) {
    let x = 152 + calc.rem(k * 137.3, 934.0)
    let y = 164 + calc.rem(k * 97.7, 818.0)
    let r = 2 + calc.rem(k * 5.3, 6.0)
    let br = 120 + int(calc.rem(k * 17.3, 100.0))
    circ(P(x, y), r, fill: rgb(br, br, br))
  }
  // 中央 9 组三联体环
  let cx = 630; let cy = 415
  for k in range(9) {
    let a = (k * 40) * 1deg
    let tx = cx + 115 * calc.cos(a)
    let ty = cy + 105 * calc.sin(a)
    // 三个小圆（三联体）
    for j in range(3) {
      let off = (j - 1) * 20
      // 沿切向排列
      let px = tx - off * calc.sin(a)
      let py = ty + off * calc.cos(a)
      circ(P(px, py), 12, fill: rgb(110, 110, 110), stroke: (paint: rgb(40, 40, 40), thickness: 3pt))
      circ(P(px, py), 6, fill: rgb(190, 190, 190), stroke: none)
    }
  }
  // 中央圆环
  circ(P(cx, cy), 50, fill: rgb(215, 215, 215), stroke: (paint: rgb(100, 100, 100), thickness: 3pt))
  for k in range(60) {
    let a = (k * 6) * 1deg
    let r = 45
    circ(P(cx + r * calc.cos(a), cy + r * calc.sin(a)), 3, fill: rgb(130, 130, 130))
  }
  // 外围几个小环（背景结构）
  for (x, y) in ((820, 230), (900, 320), (520, 680), (350, 500)) {
    circ(P(x, y), 22, fill: rgb(180, 180, 180), stroke: (paint: rgb(70, 70, 70), thickness: 4pt))
    circ(P(x, y), 10, fill: rgb(220, 220, 220))
  }
  // 底部比例尺
  seg(P(540, 930), P(740, 930), lw: 5pt, color: black)
})
