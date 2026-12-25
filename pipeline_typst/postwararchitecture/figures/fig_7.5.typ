// ============================================================
// 图 7.5 《全球工具》公报创刊号封面（1974，矢量重绘）
// 原图：postwararchitecture/figures/fig_7.5.png（510×702）
// 说明：重绘米色圆点网格封面、深色标题条“GLOBAL TOOLS”与中央金属锤子（灰阶矢量近似）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0
#let H = W * 702 / 510
#let u = W / 510
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "en")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  // 满幅底板（浅蓝灰背景）
  draw.rect(P(0, 0), P(510, 702), fill: rgb("#c9d0d6"), stroke: none)
  // 米色纸面（带柔和边缘阴影）
  draw.rect(P(20, 24), P(492, 696), fill: rgb("#d9d2be"), stroke: none)
  draw.rect(P(26, 30), P(486, 692), fill: rgb("#eae3cf"), stroke: none)
  draw.rect(P(29, 33), P(483, 689), fill: rgb("#efe8d3"), stroke: none)

  // 圆点网格：17 列 × 24 行
  for i in range(17) {
    for j in range(24) {
      let dx = 47 + i * 26.4
      let dy = 49 + j * 27.1
      // 圆点略带手印的不均匀深浅
      let c = if calc.even(i + j) { rgb("#4d4a44") } else { rgb("#5a564e") }
      draw.circle(P(dx, dy), radius: 2.6 * u, fill: c, stroke: none)
    }
  }

  // 深色标题条
  draw.rect(P(128, 108), P(411, 139), fill: rgb("#2e2d29"), stroke: none)
  // 标题文字（宽字距）
  let title = "全球工具"
  let tx = 206
  for ch in title.clusters() {
    if ch != " " {
      draw.content(P(tx, 123.5), anchor: "west", text(size: 8.0pt, weight: "bold", fill: rgb("#e9e3d2"), tracking: 0.06em)[#ch])
      tx += 38.0
    } else {
      tx += 8.2
    }
  }
  // 让“GLOBAL”与“TOOLS”之间的间距更大
  // （上方逐字排布已按视觉位置留出词间距）

  // 锤子：金属灰阶质感（顶部锤头 + 细长木柄）
  let ink = rgb("#353431")
  // 柄身（上宽下略窄，倒角）
  draw.line(P(262, 246), P(298, 246), P(294, 548), P(289, 640), P(276, 640), P(272, 548), close: true, fill: rgb("#6b6a66"), stroke: 0.6pt + rgb("#4a4844"))
  // 柄身亮面与阴影条
  draw.line(P(268, 252), P(277, 634), stroke: 4.6pt + rgb("#a8a6a0"))
  draw.line(P(284, 252), P(286, 634), stroke: 3.0pt + rgb("#4a4844"))
  // 锤头：右侧平头、左侧拔钉爪
  draw.line(P(248, 192), P(280, 192), P(280, 207), P(312, 214), P(314, 246), P(278, 252), P(248, 252), P(248, 236), P(228, 236), P(200, 242), P(180, 238), P(212, 224), P(248, 222), close: true, fill: rgb("#555450"), stroke: 0.6pt + rgb("#3a3936"))
  // 锤头顶面高光
  draw.line(P(252, 197), P(278, 197), stroke: 2.4pt + rgb("#9a9892"))
  draw.line(P(282, 218), P(310, 222), stroke: 2.6pt + rgb("#8e8c86"))
  // 锤头与柄连接处深色箍
  draw.rect(P(265, 240), P(293, 258), fill: rgb("#4a4945"), stroke: none)
  // 阴影（右下方淡影）
  draw.line(P(292, 254), P(296, 630), stroke: 3.0pt + rgb("#d6cfba"))
})
