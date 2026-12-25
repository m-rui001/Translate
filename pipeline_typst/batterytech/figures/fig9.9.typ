// =====================================================================
// 图 9.9 —— 通用回收循环（CeTZ 手工重绘）
// 原图：figures/fig9.9.png（1382×996 px）
// 紫色框为工艺过程，蓝色框为中间产品；黑色箭头表示物料流向，
// 构成从电池（Cells）到打印制造（Printing, Manufacture）的闭环。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 996
#let u = 15.96 / W
#set page(width: 15.96cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-blue = rgb("#5894c6")
#let c-purple = rgb("#bbb3e2")

// 圆角框 + 居中粗体文字
#let box(x0, y0, x1, y1, fill, body) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 45 * u, fill: fill, stroke: 0.8pt + rgb("#3d6f9e"))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(weight: "bold", size: 9pt, body), anchor: "center")
}

// 黑色箭头
#let arr(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: 1.7pt + black, mark: (end: (symbol: ">", fill: black, scale: 1.2)))

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 中间产品（蓝色）
  box(260, 2, 518, 142, c-blue, [电芯])
  box(1128, 298, 1378, 438, c-blue, [活性 \ 材料])
  box(2, 592, 260, 732, c-blue, [金属合金])
  box(518, 592, 772, 732, c-blue, [黑粉])
  box(1128, 850, 1378, 988, c-blue, [金属盐])

  // 工艺过程（紫色）
  box(1128, 8, 1378, 145, c-purple, [印刷、\ 制造])
  box(2, 298, 260, 438, c-purple, [火法 \ 冶金])
  box(518, 298, 772, 438, c-purple, [物理 \ 处理])
  box(1128, 592, 1378, 732, c-purple, [正极 \ 合成])
  box(260, 850, 518, 988, c-purple, [湿法 \ 冶金])

  // 物料流箭头
  arr(258, 142, 150, 296)      // Cells → 火法冶金
  arr(518, 144, 642, 296)      // Cells → 物理处理
  arr(1128, 72, 520, 72)       // 打印制造 → Cells
  arr(131, 438, 131, 590)      // 火法冶金 → 金属合金
  arr(645, 438, 645, 590)      // 物理处理 → 黑粉
  arr(772, 368, 1125, 368)     // 物理处理 → 活性材料（直接回收）
  arr(131, 732, 258, 850)      // 金属合金 → 湿法冶金
  arr(645, 732, 518, 850)      // 黑粉 → 湿法冶金
  arr(518, 592, 262, 438)      // 黑粉 → 火法冶金
  arr(518, 919, 1125, 919)     // 湿法冶金 → 金属盐
  arr(1253, 850, 1253, 734)    // 金属盐 → 正极合成
  arr(1253, 592, 1253, 440)    // 正极合成 → 活性材料
  arr(1253, 298, 1253, 147)    // 活性材料 → 打印制造

  // 直接回收标注
  draw.content(P(930, 338), text(size: 9pt)[直接], anchor: "center")
  draw.content(P(930, 394), text(size: 9pt)[回收], anchor: "center")
})
