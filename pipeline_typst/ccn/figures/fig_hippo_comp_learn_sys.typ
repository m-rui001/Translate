// 互补学习系统 (Complementary Learning Systems) 对比表：海马 vs 新皮层
#set page(width: 15cm, height: 11.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1122
#let H = 873
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, rect, ln, circle) = (K.P, K.txt, K.rect, K.ln, K.circle)
#let red = rgb("#c62828")
#let blue = rgb("#1565c0")
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 标题
  txt(560, 36, [互补学习系统], size: 18pt, fill: rgb("#c2185b"))
  // 两列彩色标题
  txt(310, 84, [记住具体细节], size: 14pt, fill: red)
  txt(800, 84, [提取一般规律], size: 14pt, fill: blue)
  // 左侧行标题
  txt(40, 84, [Goals:], size: 10pt, anchor: "start")
  txt(40, 132, [Example:], size: 10pt, anchor: "start")
  txt(40, 162, [Need to:], size: 10pt, anchor: "start")
  // 表头横线
  ln((20, 104), (1100, 104), stroke: st(ink, 1.0pt))
  ln((20, 220), (1100, 220), stroke: st(ink, 1.0pt))
  ln((20, 248), (1100, 248), stroke: st(ink, 1.0pt))
  // 第一行
  txt(310, 132, [车停在哪里？], size: 10pt, fill: red)
  txt(800, 132, [最佳停车策略？], size: 10pt, fill: blue)
  txt(280, 162, [避免干扰], size: 10pt, fill: red)
  txt(750, 162, [积累经验], size: 10pt, fill: blue)
  txt(40, 200, [解决方案：], size: 10pt, anchor: "start")
  ln((228, 106), (228, 840), stroke: st(ink, 0.7pt))
  ln((600, 106), (600, 840), stroke: st(ink, 0.7pt))
  // 1. Separate reps / Overlapping reps
  txt(60, 282, [1.], size: 10pt)
  txt(280, 282, [分离表征], size: 11pt, fill: red)
  txt(280, 312, [（分开保存每天）], size: 9pt)
  txt(760, 282, [重叠表征], size: 11pt, fill: blue)
  txt(760, 312, [（跨天整合）], size: 9pt)
  // 海马示意：三列 D1/D2/D3 圆点，间隔排列
  for c in range(3) {
    let bx = 250 + c * 100
    for r in range(2) {
      for j in range(2) {
        let cx = bx + j * 34
        let cy = 360 + r * 42
        circle(cx, cy, 13, fill: white, stroke: st(ink, 1.2pt))
        txt(cx, cy, [D#(c + 1)], size: 6pt)
      }
    }
  }
  txt(390, 446, [.......], size: 12pt)
  // 皮层示意：重叠的圆点（D3 出现在两处）
  for c in range(3) {
    let bx = 730 + c * 100
    for r in range(2) {
      for j in range(2) {
        let cx = bx + j * 34
        let cy = 360 + r * 42
        circle(cx, cy, 13, fill: white, stroke: st(ink, 1.2pt))
        txt(cx, cy, [D#(c + 1)], size: 6pt)
      }
    }
  }
  txt(870, 446, [.......], size: 12pt)
  ln((20, 472), (1100, 472), stroke: st(ink, 0.8pt))
  // 2. Fast learning / Slow learning
  txt(60, 512, [2.], size: 10pt)
  txt(280, 512, [快速学习], size: 11pt, fill: red)
  txt(280, 542, [（即时编码）], size: 9pt)
  txt(760, 512, [慢速学习], size: 11pt, fill: blue)
  txt(760, 542, [（跨天整合）], size: 9pt)
  // 3. Learn automatically / Task-driven learning
  txt(60, 602, [3.], size: 10pt)
  txt(280, 602, [自动学习], size: 11pt, fill: red)
  txt(280, 632, [（全部编码）], size: 9pt)
  txt(760, 602, [任务驱动学习], size: 11pt, fill: blue)
  txt(760, 632, [（提取相关信息）], size: 9pt)
  ln((20, 664), (1100, 664), stroke: st(ink, 0.8pt))
  // 总结行
  txt(560, 692, [二者互不相容，需要两套不同系统：], size: 10pt)
  ln((20, 710), (1100, 710), stroke: st(ink, 0.8pt))
  txt(40, 734, [系统：], size: 10pt, anchor: "start")
  txt(310, 734, [海马], size: 12pt, fill: red)
  txt(800, 734, [新皮层], size: 12pt, fill: blue)
})
