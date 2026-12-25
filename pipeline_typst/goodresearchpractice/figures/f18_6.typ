// 图 18.6  以戴明循环（计划—执行—检查—处理）表示的成熟质量体系关键特征
#set page(width: 15cm, height: 9cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let H = 9
#let c-navy = rgb("#233e82")
#let c-green = rgb("#7ad246")
#let c-bg = rgb("#e9e9e9")
#let c-ink = rgb("#1a1a1a")

#let quadrant(cx, cy, r, a0, a1) = {
  let pts = ((cx, cy),)
  for k in range(0, 21) {
    let a = a0 + (a1 - a0) * k / 20
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: c-navy, stroke: none)
}

#context canvas({
  import draw: *
  rect((0, 0), (W, H), fill: white, stroke: none)
  rect((0.2, 0.2), (W - 0.2, H - 0.2), fill: c-bg, stroke: none, radius: 0.12)

  // 中心四象限圆盘
  let cx = 7.5
  let cy = 4.5
  let R = 1.9
  quadrant(cx, cy, R, 0deg, 90deg)
  quadrant(cx, cy, R, 90deg, 180deg)
  quadrant(cx, cy, R, 180deg, 270deg)
  quadrant(cx, cy, R, 270deg, 360deg)
  line((cx - R, cy), (cx + R, cy), stroke: 2.0pt + c-bg)
  line((cx, cy - R), (cx, cy + R), stroke: 2.0pt + c-bg)
  circle((cx, cy), radius: 0.27, stroke: (paint: white, thickness: 1.8pt), fill: c-bg)

  let qt(x, y, title, sub) = {
    content((x, y), anchor: "center", text(size: 8.2pt, fill: c-green, weight: "bold", title))
    content((x, y - 0.2), anchor: "north", box(width: 1.34cm, par(first-line-indent: 0pt, justify: false, leading: 0.5em, align(center, text(size: 5.5pt, fill: white, sub)))))
  }
  qt(6.72, 5.55, [计划], [高层支持])
  qt(8.28, 5.55, [执行], [质量持续融入\
工作方式])
  qt(6.72, 3.98, [处理], [问题与威胁\
响应决策机制])
  qt(8.28, 3.98, [检查], [监测是否保持\
绿色区间])

  // 四个说明框（与圆盘保持间距，文字不压图）
  let qbox(x0, y0, x1, y1, items, fs: 6.25pt) = {
    rect((x0, y0), (x1, y1), fill: white, stroke: (paint: c-navy, thickness: 1.2pt), radius: 0.14)
    content((x0 + 0.18, y1 - 0.16), anchor: "north-west",
      box(width: (x1 - x0 - 0.34) * 1cm, {
        set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.28em)
        for it in items {
          par(hanging-indent: 0.62em, text(size: fs, fill: c-ink)[• #it])
        }
      }))
  }

  qbox(0.45, 6.75, 5.38, 8.50, (
    [持续沟通质量的重要性],
    [高层领导以身作则、言行一致],
    [更新流程/最佳实践并传达变更的机制],
  ))
  qbox(9.62, 6.75, 14.55, 8.50, (
    [明确质量期望],
    [为新老员工提供培训与复训机制],
    [科研人员内部践行最佳实践],
    [对外部合作传达期望并监督落实],
  ))
  qbox(0.45, 0.50, 5.38, 2.25, (
    [沟通检查活动得到的监测结果],
    [明确质量监测发现相关决策与行动的责任人及决策方式],
  ))
  qbox(9.62, 0.50, 14.55, 2.25, (
    [建立质量期望变更建议机制],
    [数据抽查],
    [最佳实践合规性],
    [仪表板/指标],
  ))
})
