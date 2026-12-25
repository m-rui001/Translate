// =====================================================================
// 表 6.1 —— 电池技术比较中最有价值的特性/KPI（CeTZ 手工重绘）
// 原图：figures/tab6.1.png（1296×1142 px）
// 行为应用场景（8 行），列为电池技术（10 列）；色块与符号表示适用性：
// ++ 极好（绿）、+ 好（绿）、o 一般（黄）、- 差（橙）、-- 很差（红）。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1296
#let H = 1142
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 评级配色（取自原图）
#let c-green = rgb("#94d253")
#let c-yellow = rgb("#ede333")
#let c-orange = rgb("#fabe1d")
#let c-red = rgb("#e03323")

// 评级符号 → 颜色
#let color-of(s) = if s == "++" or s == "+" { c-green } else if s == "o" { c-yellow } else if s == "-" { c-orange } else { c-red }

// 网格几何（原图像素）
#let gx0 = 362
#let gy0 = 402
#let cw = 93.2
#let rh = 85.25

// 列标题（竖排，自下向上读）
#let col-titles = (
  [NMC 811 / 石墨], [NCA / 石墨], [LFP / 石墨], [LCO / 石墨],
  [高压 LNMO], [锂金属（高镍-锂）], [硅（高镍-高硅）],
  [钠离子（NaMOx）], [锂硫], [固态],
)
// 行标题
#let row-titles = (
  [微出行], [摩托车], [轿车], [跑车],
  [SUV], [皮卡], [重型卡车], [飞机],
)
// 评级矩阵：行 = 应用场景，列 = 电池技术
#let data = (
  ("o", "o", "o", "o", "+", "-", "-", "+", "+", "-"),
  ("o", "o", "-", "-", "--", "o", "+", "--", "-", "o"),
  ("-", "-", "o", "-", "o", "--", "--", "o", "-", "--"),
  ("+", "+", "o", "o", "-", "--", "o", "--", "--", "-"),
  ("o", "o", "o", "o", "-", "--", "-", "--", "-", "--"),
  ("-", "-", "-", "--", "--", "--", "o", "--", "o", "+"),
  ("-", "-", "-", "--", "--", "--", "-", "--", "+", "--"),
  ("o", "--", "--", "--", "--", "--", "o", "--", "+", "+"),
)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 表头竖排文字（旋转 -90°，自下而上阅读）
  for i in range(10) {
    let cx = gx0 + cw * (i + 0.5)
    draw.content(P(cx, 228), text(size: 9.5pt, rotate(-90deg, reflow: true, col-titles.at(i))), anchor: "center")
  }

  // 顶部粗横线
  draw.line(P(0, 395), P(W, 395), stroke: 1.6pt + black)

  // 彩色评级网格 + 居中符号
  for r in range(8) {
    let y = gy0 + rh * r
    draw.content(P(14, y + rh / 2), text(size: 10pt, row-titles.at(r)), anchor: "west")
    for c in range(10) {
      let x = gx0 + cw * c
      let s = data.at(r).at(c)
      draw.rect(P(x, y), P(x + cw, y + rh), fill: color-of(s), stroke: none)
      draw.content(P(x + cw / 2, y + rh / 2), text(size: 12pt, s), anchor: "center")
    }
  }

  // 底部图例
  draw.content(P(8, 1112), text(size: 9pt)[图例：-- 差，- 较差，o 一般，+ 好，++ 很好], anchor: "west")
})
