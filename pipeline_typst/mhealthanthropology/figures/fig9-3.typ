// ============================================================
// 图 9.3 “Chef-it-up”竞赛的健康小贴士（Facebook 贴文截图，矢量重绘）
// 原图：mhealthanthropology/figures/fig9-3.jpg（380×295）
// 说明：重绘贴文头部、正文、“TIPS THURSDAY!”卡片、左侧文字与右侧青柠线稿。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.0
#let H = W * 295 / 380
#let u = W / 380
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "en")

#let P(x, y) = (x * u, -y * u)
#let arc-pts(cx, cy, r, a0, a1, n: 28) = {
  let pts = ()
  for i in range(n + 1) {
    let t = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  pts
}

#context canvas({
  import draw: *
  // 满幅白色底板
  draw.rect(P(0, 0), P(380, 295), fill: white, stroke: none)

  // 贴文头部：圆形头像（黄绿色底 + 厨师帽徽标）
  draw.circle(P(21, 18), radius: 13 * u, fill: rgb("#e9e4a5"), stroke: none)
  draw.circle(P(21, 18), radius: 10.5 * u, fill: rgb("#b5cc4c"), stroke: none)
  // 简化厨师帽与胡须
  draw.rect(P(15, 16), P(27, 22), fill: rgb("#f2efd0"), stroke: none, radius: 1.5 * u)
  draw.circle(P(15, 13), radius: 3.2 * u, fill: rgb("#f2efd0"), stroke: none)
  draw.circle(P(21, 11.5), radius: 3.6 * u, fill: rgb("#f2efd0"), stroke: none)
  draw.circle(P(27, 13), radius: 3.2 * u, fill: rgb("#f2efd0"), stroke: none)
  draw.line(P(15, 22), P(27, 22), stroke: 1.1pt + rgb("#5f6f24"))
  // 头像环形小字（以“· CHEF IT UP TT ·”沿圆弧示意）
  let ring = ("CHEF IT UP TT • CHEF IT UP TT •")
  for (k, ch) in ring.clusters().enumerate() {
    let t = (160 + k * 13) * 1deg
    let rx = 21 + 11.4 * calc.cos(t)
    let ry = 18 + 11.4 * calc.sin(t)
    draw.content(P(rx, ry), anchor: "center", text(size: 2.4pt, fill: rgb("#6d7c2c"))[#ch])
  }
  draw.content(P(40, 12), anchor: "west", text(size: 9.4pt, weight: "bold", fill: luma(20))[Chef It Up TT])
  draw.content(P(40, 26), anchor: "west", text(size: 7.0pt, fill: rgb("#7a7a7a"))[2022年6月9日 · ⚙])
  // 右上角省略号
  for k in range(3) {
    draw.circle(P(356 + k * 4, 11), radius: 1.2 * u, fill: rgb("#777777"), stroke: none)
  }

  // 贴文正文
  draw.content(P(8, 45), anchor: "west", text(size: 7.4pt, fill: luma(30))[又到“小贴士星期四”！])
  draw.content(P(8, 61), anchor: "west", text(size: 7.2pt, fill: luma(30))[本系列旨在分享经济实惠、轻松易行的小贴士，帮你改掉重口味习惯！])
  draw.content(P(8, 75), anchor: "west", text(size: 7.2pt, fill: luma(30))[])
  draw.content(P(8, 94), anchor: "west", text(size: 7.2pt, fill: luma(30))[本周聚焦青柠汁！...])
  draw.content(P(140, 94), anchor: "west", text(size: 7.2pt, weight: "bold", fill: luma(30))[查看更多])

  // 浅米色卡片背景
  draw.rect(P(0, 108), P(380, 295), fill: rgb("#fbf9ec"), stroke: none)
  // 卡片标题
  draw.content(P(194, 126), anchor: "center", text(size: 16.4pt, weight: "bold", fill: luma(20), tracking: 0.10em)[小贴士星期四！])

  // 左侧浅黄底文本框
  draw.rect(P(52, 174), P(216, 295), fill: rgb("#f3f1d8"), stroke: none)
  // 数字 1
  draw.content(P(68, 224), anchor: "west", text(size: 44pt, weight: "bold", fill: rgb("#9fbe3c"))[1])
  // LIME JUICE 标题
  draw.content(P(152, 188), anchor: "center", text(size: 9.6pt, weight: "bold", fill: rgb("#2f3d1e"), tracking: 0.05em)[青柠汁])
  // 四行说明
  let lines = (
    "青柠汁带来",
    "恰到好处的酸味",
    "无需",
    "过量食盐",
  )
  for (i, s) in lines.enumerate() {
    draw.content(P(152, 207 + i * 16.6), anchor: "center", text(size: 7.8pt, fill: rgb("#3a4726"))[#s])
  }

  // 右侧绿色方块 + 青柠线稿
  draw.rect(P(218, 174), P(344, 295), fill: rgb("#9dc73f"), stroke: none)
  // 整颗青柠（左后方大圆，带白色高光点）
  draw.circle(P(262, 218), radius: 35 * u, stroke: 1.8pt + rgb("#f7fbe8"), fill: none)
  // 顶部小叶与果蒂
  draw.line(P(255, 186), P(260, 192), stroke: 1.8pt + rgb("#f7fbe8"))
  draw.line(P(269, 186), P(264, 192), stroke: 1.8pt + rgb("#f7fbe8"))
  draw.line(..arc-pts(250, 196, 14, 195, 320, n: 14), stroke: 1.4pt + rgb("#f7fbe8"))
  for k in range(7) {
    let a = 20 + k * 28
    draw.circle(P(250 + 5 * calc.cos(a * 1deg), 228 + 5 * calc.sin(a * 1deg)), radius: 1.2 * u, fill: rgb("#f7fbe8"), stroke: none)
  }
  // 青柠切片（右前方圆，白色外圈 + 果肉分隔线）
  draw.circle(P(287, 254), radius: 31 * u, fill: rgb("#9dc73f"), stroke: 2.2pt + rgb("#f7fbe8"))
  draw.circle(P(287, 254), radius: 24 * u, stroke: 1.6pt + rgb("#f7fbe8"), fill: none)
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(287, 254), P(287 + 24 * calc.cos(a), 254 + 24 * calc.sin(a)), stroke: 1.5pt + rgb("#f7fbe8"))
  }
  draw.circle(P(287, 254), radius: 3.4 * u, fill: rgb("#f7fbe8"), stroke: none)
})
