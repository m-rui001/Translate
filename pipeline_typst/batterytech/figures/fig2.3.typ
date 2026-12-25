// =====================================================================
// 图 2.3 —— 火法冶金、湿法冶金与直接回收路线对比（CeTZ 手工重绘）
// 原图：figures/fig2.3.png（1380×1160 px）
// 上部为三条回收路线的工艺流程，下部为 10 项指标的评价（+ / 0 / −）。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1380
#let H = 1160
#let u = 13.68 / W
#set page(width: 13.68cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.8pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-green = rgb("#0d9a6a")
#let c-cyan = rgb("#19a7d4")
#let c-slate = rgb("#3d4a50")
#let c-grey = rgb("#818f94")
#let c-teal = rgb("#0d8a6a")
#let c-red = rgb("#e8205f")
#let c-neutral = rgb("#4a555b")

// 圆角流程条 + 白色居中文字
#let bar(x0, y0, x1, y1, fill, body, size: 6.8pt, radius: 8) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: radius * u, fill: fill, stroke: none)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, weight: "bold", fill: white, body), anchor: "center")
}

// 灰色下行箭头
#let garr(x, y0, y1) = draw.line(P(x, y0), P(x, y1), stroke: 1.6pt + c-grey, mark: (end: (symbol: ">", fill: c-grey, scale: 1.4)))

// 评价符号圆圈：kind = "plus" | "minus" | "zero"
#let mark(x, y, kind) = {
  let fill = if kind == "plus" { c-green } else if kind == "minus" { c-red } else { c-neutral }
  draw.circle(P(x, y), radius: 17 * u, fill: fill, stroke: none)
  let sym = if kind == "plus" { "+" } else if kind == "minus" { "−" } else { "0" }
  draw.content(P(x, y), text(size: 12pt, weight: "bold", fill: white, sym), anchor: "center")
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三条路线的外框与标题
  draw.rect(P(225, 2), P(590, 1157), radius: 28 * u, stroke: 1.1pt + c-teal, fill: none)
  draw.rect(P(615, 2), P(985, 1157), radius: 28 * u, stroke: 1.1pt + c-teal, fill: none)
  draw.rect(P(1010, 2), P(1378, 1157), radius: 28 * u, stroke: 1.1pt + c-teal, fill: none)
  draw.content(P(408, 26), text(size: 8.5pt, weight: "bold")[火法冶金路线], anchor: "center")
  draw.content(P(800, 26), text(size: 8.5pt, weight: "bold")[湿法冶金路线], anchor: "center")
  draw.content(P(1194, 26), text(size: 8.5pt, weight: "bold")[直接回收路线], anchor: "center")

  // 左侧阶段标签框
  draw.rect(P(2, 72), P(200, 208), stroke: 1.1pt + c-teal, fill: none)
  draw.content(P(101, 140), text(size: 7.5pt, align(center)[机械处理]), anchor: "center")
  draw.rect(P(5, 225), P(200, 295), stroke: 1.1pt + c-slate, fill: none)
  draw.content(P(102, 260), text(size: 7pt, align(center)[火法冶金 \ 过程]), anchor: "center")
  draw.rect(P(5, 325), P(200, 455), stroke: 1.1pt + c-cyan, fill: none)
  draw.content(P(102, 390), text(size: 7pt, align(center)[湿法冶金 \ 过程]), anchor: "center")
  draw.rect(P(5, 485), P(200, 615), stroke: 1.1pt + c-slate, fill: none)
  draw.content(P(102, 550), text(size: 7pt, align(center)[直接回收 \ 过程]), anchor: "center")

  // 共用预处理流程
  bar(240, 76, 1358, 122, c-green, [预处理与拆解], size: 7.2pt)
  bar(240, 146, 1358, 192, c-green, [破碎、电解液分离、机械分离], size: 7.2pt)
  garr(410, 122, 146)
  garr(800, 122, 146)
  garr(1194, 122, 146)

  // 火法冶金路线
  garr(410, 192, 230)
  bar(240, 230, 575, 278, c-slate, [冶炼], size: 7pt)
  garr(410, 278, 322)
  // 湿法冶金路线
  garr(800, 192, 322)
  // 共用浸出段
  bar(240, 322, 962, 368, c-cyan, [浸出], size: 7.2pt)
  garr(410, 368, 400)
  garr(800, 368, 400)
  bar(240, 400, 962, 447, c-cyan, [选择性沉淀与溶剂萃取], size: 7.2pt)

  // 直接回收路线
  garr(1194, 192, 480)
  bar(1025, 480, 1358, 532, c-grey, [正极活性材料分离], size: 6.8pt)
  garr(1194, 532, 568)
  bar(1025, 568, 1358, 620, c-grey, [再生], size: 7pt)

  // 指标评价表：横线与行标签
  let ys = (680, 728, 778, 828, 877, 927, 977, 1027, 1077, 1127)
  let labels = (
    [技术成熟度], [能耗],
    [回收材料质量], [回收成本],
    [钴回收率], [镍回收率], [铜回收率],
    [锰回收率], [铝回收率], [锂回收率],
  )
  // 横向分隔线（原图为细绿线）
  for y in (655, 703, 753, 803, 852, 902, 952, 1002, 1052, 1102, 1152) {
    draw.line(P(0, y), P(1378, y), stroke: 0.6pt + c-teal)
  }
  for i in range(10) {
    draw.content(P(18, ys.at(i)), text(size: 6.8pt, labels.at(i)), anchor: "west")
  }

  // 各单元格评价符号（按原图逐格对应）
  // 第 1 列（火法冶金）：x 385 / 430 双符号，或 387 单符号
  // 第 2 列（湿法冶金）：x 797 / 835 双符号，或 797 单符号
  // 第 3 列（直接回收）：x 1170 / 1215 双符号，或 1172 单符号
  let cells = (
    // (col1, col2, col3)，每项为符号字符串或双符号数组
    ("++", "+", "-"),
    ("--", "0", "0"),
    ("--", "0", "-"),
    ("0", "0", "-"),
    ("++", "++", "++"),
    ("++", "++", "++"),
    ("++", "+", "++"),
    ("-", "0", "++"),
    ("--", "++", "++"),
    ("--", "0", "++"),
  )
  let xs = ((385, 430), (795, 835), (1170, 1215))
  let singles = (387, 797, 1172)
  for i in range(10) {
    let y = ys.at(i)
    let row = cells.at(i)
    for c in range(3) {
      let spec = row.at(c)
      if spec.len() == 2 {
        mark(xs.at(c).at(0), y, if spec.at(0) == "+" { "plus" } else { "minus" })
        mark(xs.at(c).at(1), y, if spec.at(1) == "+" { "plus" } else { "minus" })
      } else {
        let kind = if spec == "+" { "plus" } else if spec == "-" { "minus" } else { "zero" }
        mark(singles.at(c), y, kind)
      }
    }
  }
})
