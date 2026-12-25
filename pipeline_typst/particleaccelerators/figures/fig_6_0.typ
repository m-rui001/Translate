// 图 6.1  经典电子感应加速器/经典微加速器早期原理示意（上：剖面，下：平面）
// 1 真空室；2 磁铁；3 加速谐振器；4 波导；5 铁氧体；6 磁控管；7 电子发射器；8 高真空泵；9 提取通道
// 坐标按原图像素（1063×1194，y 向下）手工量取
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 15.73cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt)
#let W = 1063
#let H = 1194
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#let circ(cx, cy, r, n: 96) = range(n + 1).map(i => {
  let t = 2 * calc.pi * i / n
  P(cx + r * calc.cos(t), cy + r * calc.sin(t))
})
#let ell(cx, cy, rx, ry, n: 80) = range(n + 1).map(i => {
  let t = 2 * calc.pi * i / n
  P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
})
// 水平/竖直剖面线填充
#let hatch-rect(x0, y0, x1, y1, gap: 10, col: blk) = {
  let w = x1 - x0
  let h = y1 - y0
  let n = int((w + h) / gap)
  for i in range(0, n) {
    let s = i * gap
    let xa = x0 + calc.min(s, w)
    let ya = y0 + calc.max(s - w, 0)
    let len = calc.min(w - (xa - x0), h - (ya - y0), y1 - ya, x1 - xa)
    // 45° 斜线（在矩形内取一段）
    let lx = calc.min(w - (s - h) - 0, w) * 0
    let t0 = calc.max(0, (s - h) / 1)
    let a = calc.min(s, w)
    let b = calc.max(0, s - w)
    let l = calc.min(w - a, h - b)
    let l2 = calc.min(x1 - xa, y1 - ya)
    draw.line(P(xa, ya), P(xa + l2, ya + l2), stroke: (paint: col, thickness: 0.35pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上部：剖面图 =================
  // 磁铁铁芯（带剖面线）—— 上方块与下方块
  draw.rect(P(10, 28), P(650, 82), fill: rgb("#f2f2f2"), stroke: 1pt)
  draw.rect(P(10, 160), P(650, 205), fill: rgb("#f2f2f2"), stroke: 1pt)
  for i in range(0, 62) {
    let xx = 14 + i * 10.5
    draw.line(P(xx, 32), P(xx + 18, 80), stroke: (paint: blk, thickness: 0.4pt))
    draw.line(P(xx, 164), P(xx + 18, 203), stroke: (paint: blk, thickness: 0.4pt))
  }
  // 左右磁极端部（白色小块）
  draw.rect(P(10, 82), P(62, 160), fill: rgb("#fafafa"), stroke: 1pt)
  draw.rect(P(600, 82), P(650, 110), fill: rgb("#fafafa"), stroke: 1pt)
  draw.rect(P(600, 142), P(650, 160), fill: rgb("#fafafa"), stroke: 1pt)
  // 左端线圈（X 形框）
  draw.rect(P(14, 88), P(58, 154), fill: white, stroke: 1pt)
  draw.line(P(14, 88), P(58, 154), stroke: 0.7pt)
  draw.line(P(58, 88), P(14, 154), stroke: 0.7pt)
  // 右端谐振器（加速腔）与线圈
  draw.line(P(540, 95), P(590, 95), P(590, 148), P(540, 148), stroke: 1pt)
  draw.line(P(560, 82), P(600, 95), stroke: 0.8pt)
  draw.line(P(560, 160), P(600, 148), stroke: 0.8pt)
  // 真空室（中央长管，虚线上下壁与中心轨道）
  draw.line(P(62, 94), P(650, 94), stroke: 0.8pt)
  draw.line(P(62, 148), P(650, 148), stroke: 0.8pt)
  for i in range(0, 38) {
    let xx = 128 + i * 10.4
    draw.circle(P(xx, 121), radius: 2.0 * u, fill: blk, stroke: none)
  }
  // 上下线圈截面（圆 + 十字）
  for (cx, cy) in ((168, 45), (482, 45), (76, 121)) {
    draw.line(P(cx - 22, cy), P(cx + 22, cy), stroke: 0.8pt)
    draw.line(P(cx, cy - 22), P(cx, cy + 22), stroke: 0.8pt)
    draw.circle(P(cx, cy), radius: 13 * u, stroke: 1pt)
  }
  // 右端：波导 4 / 铁氧体 5 / 磁控管 6
  draw.line(P(650, 110), P(770, 110), stroke: 1pt)
  draw.line(P(650, 132), P(770, 132), stroke: 1pt)
  draw.rect(P(772, 88), P(852, 158), fill: white, stroke: 1pt)
  draw.line(P(852, 110), P(940, 110), stroke: 1pt)
  draw.line(P(852, 132), P(940, 132), stroke: 1pt)
  draw.circle(P(990, 121), radius: 40 * u, fill: white, stroke: 1pt)
  draw.line(P(950, 121), P(1030, 121), stroke: 0.4pt, dash: "dotted")
  draw.line(P(990, 80), P(990, 160), stroke: 0.4pt, dash: "dotted")
  // 磁铁中心轴线
  draw.line(P(340, 5), P(340, 232), stroke: (paint: blk, thickness: 0.5pt, dash: "dash-dotted"))
  // 顶部编号 1、2 及引线
  draw.content(P(92, 18), anchor: "center", text(size: 9pt)[1])
  draw.line(P(96, 32), P(64, 88), stroke: 0.5pt)
  draw.content(P(292, 10), anchor: "center", text(size: 9pt)[2])
  draw.line(P(300, 26), P(310, 34), stroke: 0.5pt)
  // 3 加速谐振器
  draw.content(P(510, 240), anchor: "center", text(size: 9pt)[3])
  draw.line(P(512, 224), P(550, 150), stroke: 0.5pt)
  // 4 波导
  draw.content(P(696, 240), anchor: "center", text(size: 9pt)[4])
  draw.line(P(690, 224), P(672, 128), stroke: 0.5pt)
  // 5 铁氧体
  draw.content(P(812, 240), anchor: "center", text(size: 9pt)[5])
  draw.line(P(812, 224), P(812, 160), stroke: 0.5pt)
  // 6 磁控管
  draw.content(P(1000, 240), anchor: "center", text(size: 9pt)[6])
  draw.line(P(996, 224), P(986, 164), stroke: 0.5pt)

  // ================= 下部：平面图 =================
  let CX = 340
  let CY = 700
  // 外真空室虚线中心线与外圆
  draw.line(P(CX, 320), P(CX, 1050), stroke: (paint: blk, thickness: 0.5pt, dash: "dash-dotted"))
  draw.line(P(20, CY), P(1040, CY), stroke: (paint: blk, thickness: 0.5pt, dash: "dash-dotted"))
  // 外壁环（双圆 + 径向短线表示剖面）
  draw.line(..circ(CX, CY, 318), stroke: 1pt)
  draw.line(..circ(CX, CY, 300), stroke: 1pt)
  for i in range(0, 140) {
    let a = i / 140 * 2 * calc.pi
    // 在左上/右下开两个缺口（波导与泵管）
    let dx = calc.cos(a)
    let dy = calc.sin(a)
    let skip = (calc.abs(dy) > 0.97 and dx < 0) or (dx > 0.9 and calc.abs(dy) < 0.12)
    if not skip {
      draw.line(P(CX + 300 * dx, CY + 300 * dy), P(CX + 318 * dx, CY + 318 * dy),
        stroke: (paint: blk, thickness: 0.35pt))
    }
  }
  // 内部真空室（双圆，右侧加粗阴影）
  draw.line(..circ(CX, CY, 208), stroke: 1pt)
  draw.line(..circ(CX, CY, 200), stroke: 0.8pt)
  for i in range(0, 90) {
    let a = i / 90 * 2 * calc.pi
    draw.line(P(CX + 200 * calc.cos(a), CY + 200 * calc.sin(a)),
      P(CX + 208 * calc.cos(a), CY + 208 * calc.sin(a)), stroke: (paint: blk, thickness: 0.35pt))
  }
  // 中央电极/高频间隙（水平直径，D 形电极间隙）
  draw.line(P(132, CY), P(CX, CY), stroke: 1.2pt)
  // 螺旋加速轨道：自中心向外扩展的偏心圆族
  for i in range(0, 15) {
    let cx = 500 - i * 5.2
    let r = 9 + i * 9.2
    draw.line(..circ(cx, CY, r), stroke: (paint: blk, thickness: 0.55pt))
  }
  // 发射器（中心小方块）
  draw.rect(P(492, CY - 7), P(512, CY + 7), fill: blk, stroke: none)
  // 引出通道（右侧水平管）
  draw.line(P(540, CY - 14), P(630, CY - 14), stroke: 1pt)
  draw.line(P(540, CY + 14), P(630, CY + 14), stroke: 1pt)
  draw.line(P(630, CY - 14), P(700, CY - 14), stroke: 1pt)
  draw.line(P(630, CY + 14), P(700, CY + 14), stroke: 1pt)
  // 波导 4、铁氧体 5、磁控管 6（右）
  draw.rect(P(710, CY - 20), P(730, CY + 20), fill: white, stroke: 1pt)
  draw.rect(P(770, CY - 52), P(850, CY + 52), fill: white, stroke: 1pt)
  draw.line(P(850, CY - 12), P(945, CY - 12), stroke: 1pt)
  draw.line(P(850, CY + 12), P(945, CY + 12), stroke: 1pt)
  draw.rect(P(938, CY - 20), P(955, CY + 20), fill: white, stroke: 1pt)
  draw.circle(P(1000, CY), radius: 44 * u, fill: white, stroke: 1pt)
  draw.line(P(956, CY), P(1044, CY), stroke: 0.4pt, dash: "dotted")
  draw.line(P(1000, CY - 44), P(1000, CY + 44), stroke: 0.4pt, dash: "dotted")
  // 7 发射器引线
  draw.content(P(690, 790), anchor: "center", text(size: 9pt)[7])
  draw.line(P(676, 782), P(514, 716), stroke: 0.5pt)
  // 8 高真空泵（下方）
  draw.rect(P(322, 1004), P(358, 1084), fill: white, stroke: 1pt)
  draw.circle(P(340, 1118), radius: 42 * u, fill: white, stroke: 1pt)
  draw.circle(P(340, 1118), radius: 30 * u, fill: white, stroke: 1pt)
  draw.line(P(340, 1056), P(340, 1180), stroke: 0.4pt, dash: "dotted")
  draw.content(P(468, 1128), anchor: "center", text(size: 9pt)[8])
  draw.line(P(456, 1124), P(384, 1110), stroke: 0.5pt)
  // 9 波导（左上方竖直管道，弯入腔体）
  draw.line(P(126, 318), P(170, 318), stroke: 1pt)
  draw.line(P(126, 318), P(126, 650), stroke: 1pt)
  draw.line(P(170, 318), P(170, 500), stroke: 1pt)
  draw.line(P(126, 650), P(148, 650), stroke: 1pt)
  draw.line(P(148, 490), P(170, 500), stroke: 1pt)
  draw.rect(P(120, 338), P(176, 352), fill: white, stroke: 1pt)
  draw.line(P(148, 330), P(148, 660), stroke: 0.5pt, dash: "dotted")
  draw.content(P(232, 316), anchor: "center", text(size: 9pt)[9])
  draw.line(P(218, 322), P(176, 342), stroke: 0.5pt)
})
