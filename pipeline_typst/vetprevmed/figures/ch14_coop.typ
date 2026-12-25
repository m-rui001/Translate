// =====================================================================
// 图 ch14_coop —— 良好鸡舍的特征：三维红色鸡舍 + 8 条要点
// 原图：ch14_coop.png（1000 × 1000 px）
// =====================================================================
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let label-col = rgb("#7a0f22")
#let red-roof = rgb("#a8182f")
#let red-front = rgb("#9c1230")
#let red-side = rgb("#d23854")
#let red-door = rgb("#a5122c")
#let red-leg = rgb("#9c1230")
#let red-box = rgb("#b81e3a")
#let red-box-side = rgb("#d83e5c")
#let arrow-y = rgb("#f2c63a")
#let wheel = rgb("#1a1a1a")

// 黄色箭头折线
#let yarrow(pts) = draw.line(..pts.map(p => P(..p)), mark: (end: ">", fill: arrow-y, scale: 2.4), stroke: (paint: arrow-y, thickness: 2.4pt))
// 标注文字
#let lab(x, y, lines, anchor: "west", size: 9.4pt) = {
  let c = [#lines.at(0)]
  for l in lines.slice(1) { c = [#c#linebreak()#l] }
  draw.content(P(x, y), anchor: anchor, text(size: size, weight: "bold", fill: label-col)[#c])
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // ============ 标题 ============
  draw.content(P(510, 86), anchor: "center", text(size: 15pt, weight: "bold", fill: label-col)[良好鸡舍的特征])

  // ============ 鸡舍（三维透视） ============
  // 三条腿（柱子）+ 黑色轮脚
  draw.rect(P(238, 624), P(260, 690), fill: red-leg, stroke: none)
  draw.rect(P(468, 640), P(500, 742), fill: red-leg, stroke: none)
  draw.rect(P(708, 640), P(748, 690), fill: red-leg, stroke: none)
  draw.circle(P(248, 697), radius: 12 * u, fill: wheel, stroke: none)
  draw.circle(P(484, 748), radius: 13 * u, fill: wheel, stroke: none)
  draw.circle(P(728, 697), radius: 12 * u, fill: wheel, stroke: none)
  // 腿的侧面高光（粉红小条）
  draw.rect(P(468, 640), P(478, 738), fill: red-box-side, stroke: none)
  draw.rect(P(708, 640), P(718, 688), fill: red-box-side, stroke: none)

  // 右墙（粉红），带 X 形门框
  draw.line(P(500, 360), P(742, 300), P(760, 640), P(482, 648), close: true, fill: red-side, stroke: none)
  // 屋脊延伸的小尖角（右上）
  draw.line(P(650, 250), P(778, 300), P(742, 300), close: true, fill: red-side, stroke: none)
  // 右侧 X 形门
  draw.rect(P(532, 378), P(700, 608), fill: red-door, stroke: (paint: rgb("#e06078"), thickness: 3.0pt))
  draw.line(P(532, 378), P(700, 608), stroke: (paint: red-side, thickness: 6.0pt))
  draw.line(P(700, 378), P(532, 608), stroke: (paint: red-side, thickness: 6.0pt))

  // 前墙（深红）
  draw.line(P(234, 356), P(500, 360), P(482, 648), P(254, 628), close: true, fill: red-front, stroke: none)
  // 左侧山墙（更暗）
  draw.line(P(204, 356), P(352, 232), P(500, 360), close: true, fill: rgb("#8f1028"), stroke: none)

  // 屋顶（顶面）
  draw.line(P(352, 232), P(652, 250), P(778, 300), P(500, 360), P(204, 356), close: true, fill: red-roof, stroke: none)
  // 屋檐（左/右上沿）
  draw.line(P(204, 356), P(500, 360), P(742, 300), stroke: (paint: rgb("#c02a44"), thickness: 4.0pt))

  // ============ 前墙凸出的产蛋箱 ============
  // 顶面（浅红）
  draw.line(P(240, 494), P(434, 470), P(466, 500), P(266, 528), close: true, fill: rgb("#c04060"), stroke: none)
  // 前立面（深红）
  draw.line(P(262, 524), P(466, 498), P(466, 556), P(262, 582), close: true, fill: red-box, stroke: none)
  // 右侧面（粉红）
  draw.line(P(466, 498), P(490, 528), P(490, 586), P(466, 556), close: true, fill: red-box-side, stroke: none)

  // ============ 标注与黄色箭头 ============
  // 整体尺寸较小
  lab(130, 162, ("整体尺寸较小",))
  yarrow(((294, 184), (746, 184), (746, 285), (738, 300)))

  // 栖架沿内侧上墙布置
  lab(770, 188, ("栖架沿内侧", "上墙布置"))
  yarrow(((762, 208), (822, 208), (822, 348), (756, 356)))

  // 保温墙（冬季保温）
  lab(30, 386, ("保温墙", "(冬季保温)"))
  yarrow(((212, 420), (282, 420)))

  // 产蛋箱与栖架区分开
  lab(178, 700, ("产蛋箱与栖架区分开",))
  yarrow(((244, 690), (244, 528), (272, 528)))

  // 内侧地面为硬质，铺干草/松木刨花
  lab(788, 540, ("内侧地面为硬质,", "铺干草/松木刨花"))
  yarrow(((784, 512), (704, 512)))

  // 底部可打开，便于清洁
  lab(655, 722, ("底部可打开,", "便于清洁"))
  yarrow(((650, 696), (612, 696), (612, 648)))

  // 可移动（固定式也可以）
  lab(370, 850, ("可移动(固定式也可", "以)"))
  yarrow(((496, 820), (496, 760)))

  // 原图中被裁切的英文小字残片
  draw.content(P(302, 724), anchor: "center", text(size: 5.6pt, fill: rgb("#a03040"))[rated#linebreak()s])
  draw.content(P(606, 868), anchor: "center", text(size: 5.6pt, fill: rgb("#a03040"))[ent])
  draw.content(P(932, 208), anchor: "center", text(size: 5.6pt, fill: rgb("#a03040"))[s])
})
