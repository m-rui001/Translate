// 图 11.3 印度尼西亚社会史研究所（ISSI）的多媒体档案网页截图（矢量示意）
// 原图 1052×591：红色站点页眉、分类标题、四张“FOTO & VIDEO”卡片与“KOLEKSI OEY HAY DJOEN”条目。
// 网页中的历史照片以灰阶色块与简化人物剪影示意。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1052
#let H = 591
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(35)
#let red = rgb("#d23232")
#let graytxt = luma(120)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 简化照片：底色 + 若干深浅不一的几何人物/场景剪影
#let photo(x0, y0, x1, y1, kind) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#d9d7d2"), stroke: none)
  let w = x1 - x0
  let h = y1 - y0
  if kind == 0 {
    draw.rect(P(x0 + w * 0.05, y0 + h * 0.22), P(x0 + w * 0.95, y0 + h * 0.30), fill: rgb("#8f8d88"), stroke: none)
    for (i, fx) in (0.16, 0.34, 0.56, 0.78).enumerate() {
      draw.circle(P(x0 + w * fx, y0 + h * (0.42 + 0.04 * calc.rem(i, 2))), radius: 12 * u * 1cm, fill: luma(70), stroke: none)
      draw.rect(P(x0 + w * fx - 16, y0 + h * (0.50 + 0.04 * calc.rem(i, 2))), P(x0 + w * fx + 16, y0 + h * 0.95), fill: luma(95), stroke: none)
    }
  } else if kind == 1 {
    draw.rect(P(x0, y0 + h * 0.35), P(x1, y1), fill: rgb("#b8b5ae"), stroke: none)
    for (i, fx) in (0.14, 0.32, 0.5, 0.68, 0.86).enumerate() {
      draw.circle(P(x0 + w * fx, y0 + h * 0.45), radius: 9 * u * 1cm, fill: luma(65), stroke: none)
      draw.rect(P(x0 + w * fx - 12, y0 + h * 0.53), P(x0 + w * fx + 12, y0 + h * 0.92), fill: luma(90), stroke: none)
    }
  } else if kind == 2 {
    draw.rect(P(x0, y0), P(x1, y0 + h * 0.55), fill: rgb("#e4e1d8"), stroke: none)
    draw.rect(P(x0 + w * 0.1, y0 + h * 0.12), P(x0 + w * 0.55, y0 + h * 0.5), fill: luma(170), stroke: none)
    draw.circle(P(x0 + w * 0.62, y0 + h * 0.42), radius: 14 * u * 1cm, fill: luma(60), stroke: none)
    draw.rect(P(x0 + w * 0.52, y0 + h * 0.52), P(x0 + w * 0.72, y0 + h * 0.98), fill: luma(85), stroke: none)
    draw.circle(P(x0 + w * 0.3, y0 + h * 0.55), radius: 13 * u * 1cm, fill: luma(75), stroke: none)
    draw.rect(P(x0 + w * 0.2, y0 + h * 0.64), P(x0 + w * 0.4, y0 + h * 0.98), fill: luma(105), stroke: none)
  } else {
    draw.rect(P(x0, y0), P(x1, y0 + h * 0.5), fill: rgb("#e8e6df"), stroke: none)
    draw.rect(P(x0 + w * 0.1, y0 + h * 0.30), P(x0 + w * 0.9, y0 + h * 0.72), fill: luma(120), stroke: none)
    draw.rect(P(x0 + w * 0.2, y0 + h * 0.38), P(x0 + w * 0.7, y0 + h * 0.62), fill: luma(205), stroke: none)
    draw.rect(P(x0, y0 + h * 0.72), P(x1, y1), fill: luma(90), stroke: none)
  }
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.5pt + luma(200), fill: none)
}

#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)
  // 页面浅灰背景与白色内容区
  draw.rect(P(0, 84), P(W, H), fill: rgb("#eceef1"), stroke: none)
  draw.rect(P(45, 116), P(1000, H), fill: white, stroke: none)

  // 红色页眉
  draw.rect(P(0, 0), P(W, 84), fill: red, stroke: none)
  draw.circle(P(62, 44), radius: 22 * u * 1cm, fill: white, stroke: none)
  draw.content(P(62, 44), text(size: 7pt, fill: red, weight: "bold")[SS], anchor: "center")
  for (xx, lab) in ((540, "首页"), (628, "关于 ISSI"), (745, "图书馆 ⌄"), (859, "新闻与活动"), (979, "文章")) {
    draw.content(P(xx, 45), text(size: 4.0pt, fill: white)[#lab], anchor: "west")
  }

  // 分类标题与分隔红线
  draw.content(P(48, 131), text(size: 8.8pt, weight: "bold")[分类：数据可视化], anchor: "west")
  draw.rect(P(45, 152), P(1000, 156), fill: red, stroke: none)
  draw.content(P(60, 178), text(size: 4.3pt, weight: "bold", fill: red)[照片与视频], anchor: "west")
  draw.rect(P(45, 193), P(1000, 196), fill: red, stroke: none)

  // 四张照片卡片
  let cards = ((60, 282, 0), (292, 527, 1), (537, 761, 2), (771, 994, 3))
  for (a, b, k) in cards {
    photo(a, 214, b, 352, k)
  }
  draw.content(P(60, 369), text(size: 3.7pt, weight: "bold")[亚非运动], anchor: "west")
  draw.content(P(292, 369), text(size: 3.7pt, weight: "bold")[其他活动], anchor: "west")
  draw.content(P(537, 369), text(size: 3.7pt, weight: "bold")[Cidurian 19 的活动（1957—1965）], anchor: "west")
  draw.content(P(771, 369), text(size: 3.7pt, weight: "bold")[Lekra 中央秘书处成立，], anchor: "west")
  draw.content(P(771, 381), text(size: 3.7pt, weight: "bold")[Cidur...], anchor: "west")

  // 分隔线与“KOLEKSI OEY HAY DJOEN”
  draw.rect(P(45, 398), P(1000, 402), fill: red, stroke: none)
  draw.content(P(60, 422), text(size: 4.3pt, weight: "bold", fill: red)[Oey Hay Djoen 收藏], anchor: "west")
  draw.content(P(218, 422), text(size: 4.4pt, fill: graytxt)[阅读更多 >>], anchor: "west")
  draw.line(P(45, 440), P(1000, 440), stroke: 0.6pt + luma(210))

  // 下方大图与右侧条目
  photo(58, 448, 532, 590, 0)
  for (yy, title, sub) in ((462, "其他活动", "数据可视化，Oey Hay Djoen 收藏 | ★★★★☆"), (514, "Cidurian 19 的活动（1957—1965）", "数据可视化，Oey Hay Djoen 收藏 | ★★★★☆")) {
    photo(540, yy, 579, yy + 37, 1)
    draw.content(P(589, yy + 8), text(size: 3.7pt, weight: "bold")[#title], anchor: "west")
    draw.content(P(589, yy + 22), text(size: 4.0pt, fill: graytxt)[#sub], anchor: "west")
  }
})
