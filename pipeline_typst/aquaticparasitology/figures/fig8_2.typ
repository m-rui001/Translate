// ── 图 8.2  同域端足类种群中寄生虫介导的竞争释放（1989—1992 丹麦瓦登海）──
// 原图 1250×1067：双纵轴时间序列。左轴为优势种 Corophium volutator 密度
// （ind./m²×1000，青绿圆点，0–140）；右轴为劣势种 C. arenarium 密度
// （ind./m²×100，珊瑚红圆点，0–10）。横轴 1989-08 至 1992-08，每 4 个月主刻度。
// 顶部深蓝粗箭头标出 1990 年春季 C. volutator 大量死亡事件的时间。
// 数据点按原图像素逐点量取；坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 13.1cm, height: 11.27cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1067
#let u = 12.5cm / W
#let P(x, y) = (x * u, -(y * u))

// 配色：青绿（C. volutator）、珊瑚红（C. arenarium）、深蓝箭头、误差棒深色
#let cTeal = rgb("#59c9c3")
#let cRed = rgb("#eb6e6c")
#let cTealLine = rgb("#88d6d6")
#let cRedLine = rgb("#f98c89")
#let cNavy = rgb("#444875")   // 青绿数据误差棒颜色
#let cMaroon = rgb("#652622") // 红色数据误差棒颜色
#let cArrow = rgb("#464d79")  // 死亡事件箭头

#let T(x, y, body, size: 10pt, weight: "regular", style: "normal", ang: 0deg, fill: black) = draw.content(
  P(x, y),
  text(size: size, weight: weight, style: style, fill: fill, rotate(ang, reflow: true, body)),
  anchor: "center",
)

// 误差棒：竖直细线 + 上下横帽（横帽半宽 13.5px），颜色按数据系列区分
#let errbar(x, ytop, ybot, col) = {
  draw.line(P(x, ytop), P(x, ybot), stroke: (paint: col, thickness: 1.5pt))
  draw.line(P(x - 13.5, ytop), P(x + 13.5, ytop), stroke: (paint: col, thickness: 1.5pt))
  draw.line(P(x - 13.5, ybot), P(x + 13.5, ybot), stroke: (paint: col, thickness: 1.5pt))
}

// 时间序列折线（按给定像素点顺序连接）
#let series-line(pts, col) = draw.line(
  ..pts.map(p => P(p.at(0), p.at(1))),
  stroke: (paint: col, thickness: 1.1pt),
)

#context canvas({
  draw.rect((0pt, 0pt), (12.5cm, -10.67cm), fill: white, stroke: none)

  // ── 坐标轴框架 ───────────────────────────────────────────────
  // 左纵轴（C. volutator，0–140）与右纵轴（C. arenarium，0–10）
  draw.line(P(139.5, 14), P(139.5, 914), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(1121, 14), P(1121, 914), stroke: (paint: black, thickness: 1.3pt))
  // 横轴（向两侧略伸出）
  draw.line(P(83, 914), P(1174, 914), stroke: (paint: black, thickness: 1.3pt))

  // 左轴刻度与数值：0–140，每 20 一格
  for k in range(8) {
    let y = 914 - k * 128.43
    draw.line(P(115, y), P(139.5, y), stroke: (paint: black, thickness: 1.2pt))
    T(92, y, str(k * 20), size: 11pt, weight: "bold")
  }
  // 右轴刻度与数值：0–10，每 2 一格
  for k in range(6) {
    let y = 914 - k * 178.8
    draw.line(P(1121, y), P(1145, y), stroke: (paint: black, thickness: 1.2pt))
    T(1170, y, str(k * 2), size: 11pt, weight: "bold")
  }

  // 横轴时间刻度：主刻度每 4 个月（Aug-89 … Aug-92），次刻度位于两主刻度中点
  let xmaj = (139, 248.1, 357.2, 466.3, 575.4, 684.5, 793.6, 902.7, 1011.8, 1120.9)
  let xlabels = ("1989年8月", "1989年12月", "1990年4月", "1990年8月", "1990年12月", "1991年4月", "1991年8月", "1991年12月", "1992年4月", "1992年8月")
  for (i, x) in xmaj.enumerate() {
    draw.line(P(x, 914), P(x, 928), stroke: (paint: black, thickness: 1.2pt))
    T(x, 984, xlabels.at(i), size: 8.5pt, weight: "bold", ang: -90deg)
    if i < 9 {
      let xm = x + 54.55
      draw.line(P(xm, 914), P(xm, 924), stroke: (paint: black, thickness: 1.1pt))
    }
  }

  // 纵轴标题（逆时针旋转 90°，自下而上阅读）
  T(24, 480, [C. volutator 密度（个/m²×1000）], size: 10.5pt, weight: "bold", ang: -90deg)
  T(1206, 480, [C. arenarium 密度（个/m²×100）], size: 10.5pt, weight: "bold", ang: -90deg)

  // ── 数据点（原图像素坐标）────────────────────────────────────
  // 青绿：C. volutator（左轴），每项 (x, y 中心, 误差棒顶, 误差棒底)
  let teal = (
    (186, 157.5, 149.5, 171.5),
    (224, 649.3, 622.5, 684.5),
    (251, 790.8, 782.5, 804.5),
    (389, 820.7, 799.5, 850.5),
    (423, 909.3, 0, 0),
    (455, 909.3, 0, 0),
    (487, 909.3, 0, 0),
    (531, 908.9, 0, 0),
    (687, 908.7, 0, 0),
    (726, 808.6, 793.5, 829.5),
    (765, 596.9, 573.5, 629.5),
    (856, 646.0, 628.5, 674.5),
    (937, 827.4, 820.0, 841.5),
    (981, 871.5, 862.0, 884.0),
    (1017, 888.8, 878.0, 888.0),
    (1080, 449.3, 425.5, 477.5),
  )
  // 珊瑚红：C. arenarium（右轴），每项 (x, y 中心, 误差棒顶, 误差棒底)
  let red = (
    (186, 910.3, 0, 0),
    (224, 910.3, 0, 0),
    (251, 910.3, 0, 0),
    (389, 910.3, 0, 0),
    (423, 769.0, 696.5, 846.5),
    (455, 858.1, 824.5, 898.5),
    (487, 607.8, 483.5, 739.5),
    (531, 768.9, 713.5, 829.5),
    (687, 304.9, 170.0, 447.0),
    (726, 413.2, 296.5, 533.5),
    (765, 913.8, 0, 0),
    (856, 913.7, 0, 0),
    (937, 895.5, 880.5, 902.5),
    (981, 825.6, 772.5, 857.5),
    (1017, 861.4, 836.0, 881.5),
    (1080, 913.7, 0, 0),
  )

  // 先画连线，再画误差棒与数据点（误差棒压在圆点之上，与原图一致）
  series-line(teal.map(d => (d.at(0), d.at(1))), cTealLine)
  series-line(red.map(d => (d.at(0), d.at(1))), cRedLine)

  // 数据点圆（半径 14px）
  for d in teal {
    draw.circle(P(d.at(0), d.at(1)), radius: 14 * u, fill: cTeal, stroke: none)
  }
  for d in red {
    draw.circle(P(d.at(0), d.at(1)), radius: 14 * u, fill: cRed, stroke: none)
  }
  // 误差棒（仅在原图存在时绘制）
  for d in teal {
    if d.at(2) > 0 { errbar(d.at(0), d.at(2), d.at(3), cNavy) }
  }
  for d in red {
    if d.at(2) > 0 { errbar(d.at(0), d.at(2), d.at(3), cMaroon) }
  }

  // ── C. volutator 大量死亡事件箭头（深蓝实心向下箭头）────────
  // 箭杆 x 394–413、y 59–232；三角箭头 (378,232)–(429,232)–(403.5,259)
  draw.line(
    P(394, 59), P(413, 59), P(413, 232), P(394, 232),
    close: true, fill: cArrow, stroke: none,
  )
  draw.line(
    P(378, 232), P(429, 232), P(403.5, 259),
    close: true, fill: cArrow, stroke: none,
  )

  // ── 图例（右上角）────────────────────────────────────────────
  draw.line(P(815, 111), P(908, 111), stroke: (paint: cTeal, thickness: 1.6pt))
  draw.circle(P(861, 111), radius: 14 * u, fill: cTeal, stroke: none)
  T(1006, 111, [C.volutator], size: 11pt, style: "italic")
  draw.line(P(815, 156), P(908, 156), stroke: (paint: cRed, thickness: 1.6pt))
  draw.circle(P(861, 156), radius: 14 * u, fill: cRed, stroke: none)
  T(1010, 156, [C.arenarium], size: 11pt, style: "italic")
})
