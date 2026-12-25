// 图 5.12　Frisch-Segrè 装置中间区域的磁力线
// D 为载流导线（黑色圆），P 为磁场消失点（鞍点），水平带箭头直线示钾束路径。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 711
#let H = 692
#let w-cm = 11
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(10, 10), P(700, 682), stroke: 1.2pt + black, fill: none)

  // 左侧与上方绕流磁力线（避开导线 D 的流线族）
  let st = 1.05pt + rgb("#111111")
  // 左边缘一列近乎竖直的磁力线
  draw.line(P(16, 690), P(20, 520), P(28, 350), P(46, 160), P(62, 8), stroke: st)
  draw.line(P(48, 690), P(54, 520), P(62, 360), P(78, 235), P(108, 135), P(152, 58), P(216, 8), stroke: st)
  draw.line(P(86, 690), P(90, 530), P(98, 390), P(112, 285), P(140, 195), P(182, 135), P(238, 108), P(292, 112), P(340, 146), P(378, 205), P(418, 275), P(470, 305), P(556, 288), P(632, 250), P(692, 215), stroke: st)
  draw.line(P(128, 690), P(132, 540), P(140, 420), P(154, 325), P(178, 255), P(214, 212), P(256, 196), P(302, 200), P(344, 222), P(380, 258), P(410, 290), stroke: st)
  // 绕过导线上方的流线
  draw.line(P(180, 690), P(184, 560), P(194, 450), P(212, 350), P(240, 275), P(280, 238), P(322, 232), P(356, 252), P(378, 285), stroke: st)
  // 右上方流线：从顶边弯向右边缘
  draw.line(P(360, 8), P(372, 82), P(424, 146), P(516, 160), P(616, 130), P(700, 62), stroke: st)
  draw.line(P(262, 8), P(282, 78), P(340, 146), P(424, 198), P(520, 216), P(620, 225), P(700, 214), stroke: st)
  draw.line(P(180, 8), P(206, 66), P(262, 120), P(340, 160), P(420, 180), P(500, 185), P(590, 175), P(700, 145), stroke: st)
  // 右下方镜像流线
  draw.line(P(360, 684), P(372, 610), P(424, 546), P(516, 532), P(616, 562), P(700, 630), stroke: st)
  draw.line(P(262, 684), P(282, 614), P(340, 546), P(424, 494), P(520, 476), P(620, 467), P(700, 478), stroke: st)
  draw.line(P(180, 684), P(206, 626), P(262, 572), P(340, 532), P(420, 512), P(500, 507), P(590, 517), P(700, 547), stroke: st)
  // 绕导线 D 的闭合环
  let ring(r, sx: 1) = {
    let pts = ()
    for k in range(0, 72) {
      let a = k / 72 * 2 * calc.pi
      pts.push(P(262 + r * sx * calc.cos(a), 345 + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: st, close: true)
  }
  ring(63)
  ring(86)
  ring(110)
  ring(136, sx: 1.05)

  // 鞍点 P 附近的分界线（虚线）：由左上/左下汇聚至 P，再向右上/右下张开
  let dash = (paint: rgb("#111111"), thickness: 1.1pt, dash: "dashed")
  draw.line(P(350, 248), P(410, 292), P(458, 318), P(496, 338), stroke: dash)
  draw.line(P(350, 442), P(410, 398), P(458, 372), P(496, 352), stroke: dash)
  draw.line(P(500, 342), P(540, 318), P(580, 275), P(612, 222), P(626, 172), stroke: dash)
  draw.line(P(500, 348), P(540, 372), P(580, 415), P(612, 468), P(626, 518), stroke: dash)

  // 载流导线 D：黑色实心圆
  draw.circle(P(262, 345), radius: 47 * u, fill: rgb("#111111"), stroke: none)
  draw.content(P(262, 345), text(size: 9.6pt, fill: white, style: "italic")[D])

  // 鞍点 P 标记与标签
  draw.circle(P(498, 345), radius: 3.2 * u, fill: rgb("#111111"), stroke: none)
  draw.content(P(520, 338), text(size: 10.4pt, style: "italic")[P])

  // 水平入射束流箭头（穿过 D 上方，指向右侧）
  draw.line(P(52, 278), P(668, 278), stroke: 1.15pt + black, mark: (end: "stealth", fill: black, scale: 0.75))
})
