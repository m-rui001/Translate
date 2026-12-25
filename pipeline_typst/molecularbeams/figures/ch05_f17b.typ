// 图 5.17b：奥托·施特恩（Otto Stern）肖像（右）与实验光路示意图残片（左）
// 原图 601×459 px；肖像为灰阶矢量示意近似，左侧保留原图被裁切后的线条与 D 标注。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 601
#let H = 459
#let w-cm = 9
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

// 灰阶
#let g1 = rgb("#eeeeee")
#let g2 = rgb("#c9c9c9")
#let g3 = rgb("#9a9a9a")
#let g4 = rgb("#6a6a6a")
#let g5 = rgb("#3c3c3c")
#let g6 = rgb("#1e1e1e")

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧示意图残片 ============
  // 上方浅灰框边
  draw.line(P(0, 62), P(212, 62), stroke: 0.7pt + g3)
  // 左侧折线
  draw.line(P(0, 88), P(30, 88), stroke: 1.0pt + black)
  draw.line(P(30, 88), P(30, 122), stroke: 1.0pt + black)
  draw.line(P(30, 122), P(0, 122), stroke: 1.0pt + black)
  // 水平虚线（束流中心）
  draw.line(P(0, 260), P(160, 260), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  // 斜虚线与斜实线
  draw.line(P(0, 260), P(160, 182), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(0, 300), P(160, 250), stroke: 0.9pt + black)
  draw.line(P(0, 345), P(160, 262), stroke: 0.9pt + black)
  draw.content(P(156, 252), text(size: 8pt)[D])
  // 左下角折线
  draw.line(P(0, 388), P(30, 388), stroke: 1.0pt + black)
  draw.line(P(30, 388), P(30, 420), stroke: 1.0pt + black)
  draw.line(P(30, 420), P(0, 420), stroke: 1.0pt + black)

  // ============ 右侧肖像（灰阶示意） ============
  let px0 = 322
  let py0 = 8
  let pw = 268
  let ph = 400
  // 肖像矩形底
  draw.rect(P(px0, py0), P(px0 + pw, py0 + ph), fill: g2, stroke: none)
  // 背景两侧略暗
  draw.rect(P(px0, py0), P(px0 + pw, py0 + 80), fill: g3, stroke: none)
  ell(P(px0 + 60, py0 + 150), 70 * u, 90 * u, fill: g3, stroke: none)
  ell(P(px0 + pw - 40, py0 + 130), 55 * u, 75 * u, fill: g3, stroke: none)

  // 西装肩部与外套
  ell(P(px0 + 138, py0 + 360), 145 * u, 110 * u, fill: g4, stroke: none)
  ell(P(px0 + 150, py0 + 390), 120 * u, 80 * u, fill: g5, stroke: none)
  // 衬衣领口与领带
  draw.line(P(px0 + 120, py0 + 290), P(px0 + 148, py0 + 398), stroke: 38pt + g2)
  draw.line(P(px0 + 150, py0 + 300), P(px0 + 130, py0 + 398), stroke: 16pt + g5)
  // 颈部
  draw.rect(P(px0 + 104, py0 + 235), P(px0 + 168, py0 + 305), fill: g3, stroke: none)
  // 头部：椭圆 + 两颊
  ell(P(px0 + 136, py0 + 168), 58 * u, 82 * u, fill: g3, stroke: none)
  // 额头高光
  ell(P(px0 + 136, py0 + 118), 38 * u, 22 * u, fill: g2, stroke: none)
  // 头发：深色顶发
  ell(P(px0 + 134, py0 + 94), 66 * u, 42 * u, fill: g6, stroke: none)
  ell(P(px0 + 80, py0 + 90), 28 * u, 30 * u, fill: g6, stroke: none)
  ell(P(px0 + 190, py0 + 80), 30 * u, 28 * u, fill: g6, stroke: none)
  // 耳朵
  ell(P(px0 + 78, py0 + 168), 12 * u, 22 * u, fill: g4, stroke: none)
  ell(P(px0 + 196, py0 + 162), 11 * u, 20 * u, fill: g4, stroke: none)
  // 眉毛
  draw.line(P(px0 + 98, py0 + 140), P(px0 + 128, py0 + 136), stroke: 3.2pt + g6)
  draw.line(P(px0 + 148, py0 + 134), P(px0 + 180, py0 + 140), stroke: 3.2pt + g6)
  // 眼睛
  ell(P(px0 + 114, py0 + 154), 9 * u, 5 * u, fill: g6, stroke: none)
  ell(P(px0 + 164, py0 + 152), 9 * u, 5 * u, fill: g6, stroke: none)
  // 眼镜（细框）
  draw.circle(P(px0 + 114, py0 + 156), radius: 15 * u, stroke: 1.0pt + g5, fill: none)
  draw.circle(P(px0 + 164, py0 + 154), radius: 15 * u, stroke: 1.0pt + g5, fill: none)
  draw.line(P(px0 + 129, py0 + 156), P(px0 + 149, py0 + 154), stroke: 1.0pt + g5)
  // 鼻子与嘴
  draw.line(P(px0 + 140, py0 + 160), P(px0 + 136, py0 + 200), stroke: 2.0pt + g4)
  draw.line(P(px0 + 122, py0 + 222), P(px0 + 158, py0 + 220), stroke: 2.4pt + g6)
  draw.line(P(px0 + 128, py0 + 230), P(px0 + 152, py0 + 228), stroke: 1.4pt + g5)
  // 下巴与法令纹
  draw.line(P(px0 + 110, py0 + 205), P(px0 + 116, py0 + 230), stroke: 1.2pt + g4)
  draw.line(P(px0 + 168, py0 + 203), P(px0 + 162, py0 + 228), stroke: 1.2pt + g4)
  // 肖像边界
  draw.rect(P(px0, py0), P(px0 + pw, py0 + ph), stroke: 0.8pt + g5)
})
