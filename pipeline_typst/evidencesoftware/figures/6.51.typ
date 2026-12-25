// 图 6.51　错误路径与非错误路径的语句长度（上）及其概率密度（下）
// 原图：figures/6.51.png（766×1428）
// 说明：上面板为双对数散点图（棕色十字）与灰色对角线；下面板为
// 错误（红）与非错误（青）路径长度的概率密度曲线。
#import "kit_es.typ": *

#let W = 766
#let H = 1428
#escanvas(W, H, 9.5cm, (P, u) => {
  // ================= 上面板 =================
  let X(r) = 170 + calc.log(r / 2.0, base: 10) * 178.0
  let Y(v) = 650 - calc.log(v / 2.0, base: 10) * 256.0
  draw.line(P(150, 650), P(150, 15), stroke: (paint: black, thickness: 1.5pt))
  draw.line(P(150, 650), P(735, 650), stroke: (paint: black, thickness: 1.5pt))
  for (r, lab) in ((2, "2"), (5, "5"), (10, "10"), (20, "20"), (50, "50"), (100, "100"), (500, "500")) {
    draw.line(P(X(r), 650), P(X(r), 636), stroke: (paint: black, thickness: 1.3pt))
    T(P, X(r), 674, lab, size: 11, anchor: "north")
  }
  for (v, lab) in ((2, "2"), (5, "5"), (10, "10"), (20, "20"), (50, "50"), (100, "100"), (200, "200"), (500, "500")) {
    draw.line(P(150, Y(v)), P(164, Y(v)), stroke: (paint: black, thickness: 1.3pt))
    T(P, 136, Y(v), lab, size: 11, anchor: "east")
  }
  TY(P, 62, 345, "错误路径语句长度", size: 11)
  T(P, 440, 712, "非错误路径语句长度", size: 11, anchor: "north")
  // 灰色对角线
  draw.line(P(X(2), Y(1.9)), P(X(500), Y(520)), stroke: (paint: rgb("#b8b8b8"), thickness: 2.2pt))

  let br = rgb("#b85c42")
  let hash(i) = calc.rem(calc.abs(calc.sin(i * 12.9898 + 4.1414) * 43758.5453), 1.0)
  let fr(i, k) = hash(i * 1.37 + k * 3.17)
  // 确定性散点云（对数正态分布形态）
  for i in range(680) {
    let lx = 0.55 + 2.55 * fr(i, 0.61803)
    let nz = (fr(i * 1.7, 0.7548) + fr(i * 0.9, 0.317) - 1.0) * 0.62
    let ly = 0.95 + 0.56 * (lx - 0.7) + nz
    let vx = calc.pow(10, lx)
    let vy = calc.pow(10, ly)
    if vy >= 2.0 and vy <= 560.0 and vx <= 600.0 {
      mark(P, X(vx), Y(vy), kind: "plus", color: br, size: 8, width: 2.2)
    }
  }
  // 底部 y=2 与 y=4 的整数行
  for p in ((6.5, 2), (7.5, 2), (8.5, 2), (24, 2), (27, 2), (29, 2), (22, 4), (23, 4), (24, 4), (25, 4), (40, 4), (42, 4), (44, 4)) {
    mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: br, size: 8, width: 2.2)
  }
  // 顶部零散高值点
  for p in ((3, 500), (4, 400), (25, 300), (70, 230), (130, 500), (180, 420), (260, 500), (23, 150), (44, 190), (52, 160), (70, 150), (95, 170), (150, 140), (250, 190), (400, 190), (120, 120), (430, 22), (520, 12), (560, 8)) {
    mark(P, X(p.at(0)), Y(p.at(1)), kind: "plus", color: br, size: 8, width: 2.2)
  }

  // ================= 下面板 =================
  let X2(t) = 160 + t * 2.8
  let Y2(v) = 1352 - v * 17500.0
  draw.line(P(160, 1352), P(160, 715), stroke: (paint: black, thickness: 1.5pt))
  draw.line(P(160, 1352), P(730, 1352), stroke: (paint: black, thickness: 1.5pt))
  for (t, lab) in ((0, "0"), (50, "50"), (100, "100"), (150, "150"), (200, "200")) {
    draw.line(P(X2(t), 1352), P(X2(t), 1338), stroke: (paint: black, thickness: 1.3pt))
    T(P, X2(t), 1374, lab, size: 10, anchor: "north")
  }
  let ylabs = ("0.000", "0.005", "0.010", "0.015", "0.020", "0.025", "0.030")
  for v in range(0, 7) {
    let val = v * 0.005
    draw.line(P(160, Y2(val)), P(174, Y2(val)), stroke: (paint: black, thickness: 1.3pt))
    T(P, 146, Y2(val), ylabs.at(v), size: 10, anchor: "east")
  }
  TY(P, 62, 1030, "密度", size: 11)
  T(P, 445, 1420, "语句", size: 11, anchor: "north")

  let rd = rgb("#e00000")
  let cy = rgb("#00e0e0")
  let redC = ((0, 0.0042), (2, 0.012), (5, 0.028), (8, 0.0325), (12, 0.0330), (16, 0.0305), (18, 0.0310), (22, 0.0300), (30, 0.0260), (38, 0.0180), (45, 0.0100), (50, 0.0075), (55, 0.0050), (60, 0.0045), (65, 0.0040), (75, 0.0030), (85, 0.0020), (100, 0.0010), (110, 0.0003), (120, 0.0008), (130, 0.0006), (145, 0.0004), (160, 0.0005), (175, 0.0003), (190, 0.0002), (200, 0.0001))
  let cyC = ((0, 0.0045), (3, 0.0080), (8, 0.0150), (12, 0.0175), (18, 0.0185), (25, 0.0180), (35, 0.0165), (45, 0.0130), (55, 0.0095), (65, 0.0070), (75, 0.0050), (90, 0.0040), (110, 0.0032), (130, 0.0022), (150, 0.0018), (170, 0.0014), (185, 0.0010), (200, 0.0008))
  line(P, redC.map(p => (X2(p.at(0)), Y2(p.at(1)))), color: rd, width: 2.0)
  line(P, cyC.map(p => (X2(p.at(0)), Y2(p.at(1)))), color: cy, width: 2.0)

  // 右上角图例
  draw.rect(P(525, 738), P(556, 768), fill: rd, stroke: (paint: black, thickness: 2pt))
  T(P, 562, 753, "错误", size: 11, anchor: "west")
  draw.rect(P(525, 778), P(556, 808), fill: cy, stroke: (paint: black, thickness: 2pt))
  T(P, 562, 793, "非错误", size: 11, anchor: "west")
})
