// =====================================================================
// 图 5.14 —— 批量沉降实验装置、界面曲线、图注与实验/模拟对照照片
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_14.png（1061×1044 px）
//
// 上半部分与图 5.13 相同：左为带夹套的搅拌沉降器剖面示意图（三层液相、
//   搅拌系统、内窥镜及引出线标注），右为 4 种工况的界面高度–时间曲线；
// 中部为图注文字（Figure 5.13: ... 7 行，左对齐）；
// 下部：左为带刻度的玻璃容器实验照片（矢量示意近似），
//       右为模拟沉降杯剖面云图（红/绿/蓝三层 + 过渡细带）。
// 坐标采用原图像素（左上原点、y 向下），经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布尺寸按原图比例 1061 : 376，宽 18 cm
#let W = 1061
#let H = 1044 - 667
#let u = 18 / W
#set page(width: 18cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -(y - 667) * u)

// ---------------------------------------------------------------------
// 颜色与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#231F20") // 轮廓、文字、坐标框
#let c-yellow = rgb("#FDBD29") // 有机相（黄色）
#let c-grey   = rgb("#BBBCC0") // 中间灰色层
#let c-cyan   = rgb("#0EAEE5") // 水相（蓝色）
#let c-red    = rgb("#ED1C24") // 红色方框 / case 1
#let c-green  = rgb("#89C763") // case 2
#let c-blue   = rgb("#0EAEE5") // case 3
#let c-yel2   = rgb("#FDBD29") // case 4
#let c-grid   = rgb("#C6C7C9") // 图表网格线
#let line-st  = stroke(paint: c-ink, thickness: 1.8pt) // 设备轮廓粗细

// 椭圆弧点集：自左端点 (cx-rx, cy) 经底部到右端点 (cx+rx, cy)（屏幕 y 向下）
#let bowl-pts(cx, cy, rx, ry, n: 40) = range(n + 1).map(k => {
  let th = 180deg - k * 180deg / n
  P(cx + rx * calc.cos(th), cy + ry * calc.sin(th))
})

// 水平/竖直折线（像素坐标）辅助
#let poly(st, ..pts) = draw.line(..pts, stroke: st)

// ---------------------------------------------------------------------
// 图表几何：绘图区 x 517..1047、y 36..315
//   x: Time 0..110 s（每 10 s 一条竖向网格线，48.18 px）
//   y: Position 0..180 mm（每 20 mm 一条横向网格线，31 px）
// ---------------------------------------------------------------------
#let gx0 = 517
#let gx1 = 1047
#let gy0 = 36
#let gy1 = 315
#let px-x(t) = gx0 + t * (gx1 - gx0) / 110
#let px-y(v) = gy1 - v * (gy1 - gy0) / 180

// 四条曲线（原图像素坐标逐点量取；折线依次连接）
// 每条曲线由「上支（自顶部下降）」「下支（自底部上升）」「平台」组成；
// 绿线与黄线在汇合后与红线/蓝线重合（原图中被覆盖），平台只画红线与蓝线。
#let curve-red-upper = ((517, 58), (537, 63), (557, 69), (577, 76), (597, 83), (617, 90), (637, 98), (657, 106), (677, 114), (697, 123), (717, 133), (735, 143))
#let curve-red-lower = ((517, 315), (537, 304), (557, 291), (577, 277), (597, 263), (617, 249), (637, 234), (657, 218), (677, 202), (697, 184), (717, 164), (735, 143))
#let curve-green-upper = ((517, 58), (537, 61), (557, 66), (577, 71), (597, 77), (617, 82), (637, 89), (657, 96), (677, 102), (697, 110), (717, 119), (737, 129), (752, 143))
#let curve-green-lower = ((517, 315), (537, 305), (557, 295), (577, 284), (597, 273), (617, 261), (637, 249), (657, 237), (677, 223), (697, 209), (717, 191), (737, 171), (757, 150), (763, 143))
#let curve-blue-upper = ((517, 62), (537, 64), (557, 67), (577, 72), (597, 78), (617, 83), (637, 89), (657, 95), (677, 100), (697, 106), (717, 112), (737, 118), (757, 125), (777, 131), (797, 138), (817, 143), (837, 149), (853, 154))
#let curve-blue-lower = ((517, 315), (537, 311), (557, 301), (577, 292), (597, 283), (617, 274), (637, 265), (657, 255), (677, 245), (697, 234), (717, 223), (737, 211), (757, 200), (777, 189), (797, 178), (817, 168), (837, 158), (847, 154))
#let curve-yellow-upper = ((517, 58), (537, 60), (557, 64), (577, 67), (597, 71), (617, 74), (637, 78), (657, 82), (677, 85), (697, 89), (717, 93), (737, 97), (757, 101), (777, 105), (797, 109), (817, 113), (837, 117), (857, 122), (880, 127), (900, 132), (917, 136), (940, 141), (960, 145), (980, 150), (1000, 154))
#let curve-yellow-lower = ((517, 315), (537, 312), (557, 307), (577, 301), (597, 295), (617, 289), (637, 283), (657, 277), (677, 270), (697, 263), (717, 256), (737, 249), (757, 242), (777, 235), (797, 228), (817, 221), (837, 214), (857, 206), (880, 198), (900, 190), (917, 184), (940, 174), (960, 165), (975, 158), (986, 154))

// 把像素点列转为折线
#let draw-polyline(pts, st) = {
  for i in range(1, pts.len()) {
    draw.line(P(..pts.at(i - 1)), P(..pts.at(i)), stroke: st)
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 667), P(W, 1044), fill: white, stroke: none)

  // =================== 四、底部左：实验照片（矢量示意近似） ===================
  // 照片范围 x 12..403、y 675..1031
  draw.rect(P(12, 675), P(403, 1031), fill: rgb("#E9E8E6"), stroke: none)
  // 左侧背景玻璃器壁（浅蓝灰曲线）
  draw.rect(P(12, 675), P(62, 1031), fill: rgb("#E3E9EC"), stroke: none)
  draw.line(P(16, 840), P(22, 760), P(32, 700), stroke: stroke(paint: rgb("#8FB4D2"), thickness: 1.6pt))
  draw.line(P(20, 900), P(34, 980), P(48, 1030), stroke: stroke(paint: rgb("#8FB4D2"), thickness: 1.6pt))
  // 玻璃圆筒（灰度竖向条带模拟柱面反光）
  let cylinder-shades = (206, 214, 222, 214, 205, 196, 205, 218, 226, 212, 200, 210, 220, 228, 216, 204, 212, 222, 230, 220, 208, 214, 224, 232, 222, 210, 216, 226, 234, 224, 212)
  for (k, sh) in cylinder-shades.enumerate() {
    let x0 = 155 + k * 8.1
    draw.rect(P(x0, 675), P(x0 + 8.4, 1020), fill: rgb(sh, sh, sh + 2), stroke: none)
  }
  // 容器弧形底部（深色玻璃边缘）
  draw.line(P(30, 990), P(90, 1018), P(200, 1030), P(320, 1026), P(392, 1004), P(403, 985), stroke: stroke(paint: rgb("#6F6C68"), thickness: 2.6pt))
  draw.line(P(60, 1004), P(210, 1030), P(370, 1016), stroke: stroke(paint: rgb("#B9B6B0"), thickness: 1.6pt))
  // 液相界面（原图约在 y≈918–922，略向右下倾斜）与界面下方略暗区
  draw.rect(P(160, 920), P(400, 1018), fill: rgb(201, 203, 208).transparentize(65%), stroke: none)
  draw.line(P(160, 916), P(400, 922), stroke: stroke(paint: rgb("#3B3B3B"), thickness: 2.2pt))
  // 搅拌轴（原图为较宽的灰褐色圆杆，近竖直、略向左下倾，宽约 80 px）
  draw.line(P(212, 675), P(198, 892), stroke: stroke(paint: rgb("#7A7268"), thickness: 38pt))
  draw.line(P(203, 675), P(189, 892), stroke: stroke(paint: rgb("#A39D92"), thickness: 10pt))
  // 界面处搅拌桨（金褐色叶片 + 右端深色块，位于 y≈890–916）
  draw.rect(P(150, 891), P(224, 914), fill: rgb("#7A622E"), stroke: none)
  draw.rect(P(225, 889), P(287, 916), fill: rgb("#2C2C2C"), stroke: none)
  draw.rect(P(152, 891), P(224, 895), fill: rgb("#A8894A"), stroke: none)
  // 标尺（米色长条 + 刻度线 + 旋转的数字 5..13；数字中心 y=706+33.5k）
  draw.rect(P(68, 675), P(143, 1031), fill: rgb("#C9C1AE"), stroke: none)
  for k in range(0, 106) {
    let d = k - 9
    let y = 706 + d * 3.35
    let long = calc.rem(d, 10) == 0
    let mid = calc.rem(d, 5) == 0
    draw.line(P(141, y), P(if long { 113 } else if mid { 120 } else { 126 }, y), stroke: stroke(paint: rgb("#4A463C"), thickness: 0.7pt))
  }
  for (k, num) in ("5", "6", "7", "8", "9", "10", "11", "12", "13").enumerate() {
    draw.content(P(110, 706 + k * 33.5), rotate(-90deg, reflow: true, text(size: 8pt, fill: rgb("#4A463C"), num)), anchor: "center")
  }
  // 右上角蓝色手写记号（原图为倒置的 250）与蓝色胶带条
  draw.rect(P(345, 700), P(380, 707), fill: rgb("#3B7BD0"), stroke: none)
  draw.content(P(374, 686), rotate(180deg, reflow: true, text(size: 11pt, fill: rgb("#3B7BD0"))[250]), anchor: "center")
  // 右下角深色背景角
  draw.line(P(386, 1000), P(403, 990), P(403, 1031), P(392, 1031), close: true, fill: rgb("#3F3B36"), stroke: none)

  // =================== 五、底部右：模拟沉降杯剖面云图 ===================
  // 杯体边界：左右直壁 x=424/779（至 y≈915），随后曲壁收拢到平底
  // （原图底边 y=1030、x 486..718；半宽 ≈ 177.5 − 30.75·t^1.5，t 为 915→1030 归一化）
  let scx = 601.5
  let s-top = 915
  let s-bot = 1030
  let sbottom(y) = 177.5 - 30.75 * calc.pow(calc.min(1, calc.max(0, (y - s-top) / (s-bot - s-top))), 1.5)
  // 边界多边形（左直壁 → 底部曲线 → 平底 → 右直壁）
  let cup = (P(424, 675),)
  for k in range(0, 33) {
    let y = s-top + k * (s-bot - s-top) / 32
    cup.push(P(scx - sbottom(y), y))
  }
  for k in range(1, 33) {
    let y = s-bot - k * (s-bot - s-top) / 32
    cup.push(P(scx + sbottom(y), y))
  }
  cup.push(P(779, 675))
  draw.line(..cup, close: true, fill: rgb(36, 68, 153), stroke: none)
  // 各层色带（水平矩形）
  draw.rect(P(424, 675), P(779, 781), fill: rgb(158, 66, 56), stroke: none)
  draw.rect(P(424, 781), P(779, 786), fill: rgb(110, 22, 20), stroke: none)
  draw.rect(P(424, 786), P(779, 791), fill: rgb(215, 168, 50), stroke: none)
  draw.rect(P(424, 791), P(779, 859), fill: rgb(21, 107, 70), stroke: none)
  draw.rect(P(424, 859), P(779, 862), fill: rgb(15, 111, 139), stroke: none)
  draw.rect(P(424, 862), P(779, 867), fill: rgb(30, 32, 85), stroke: none)
})
