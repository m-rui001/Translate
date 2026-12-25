// 图 J.8 左：印度 TEC（Telecommunication Engineering Centre）标志；右：ISI 认证标志
#import "./_kit.typ": *
#fig(414, 115, 11.0, u => {
  let blue = rgb("#1f6fa8")
  let dk = rgb("#1a1a1a")
  // TEC 蓝色斜体块字
  pl(u, ((14, 22), (60, 22), (54, 38), (38, 38), (24, 96), (6, 96)), close: true, fill: blue, stroke: none)
  // E 形
  pl(u, ((70, 38), (102, 38), (96, 52), (82, 52), (80, 58), (92, 58), (88, 70), (76, 70), (74, 78), (88, 78), (84, 92), (60, 92)), close: true, fill: blue, stroke: none)
  // C 形弧缺口
  draw.arc(P(u, 114, 62), anchor: "origin", start: 60deg, stop: 300deg, radius: 28 * u, stroke: 11pt + blue)
  pl(u, ((90, 60), (104, 60), (104, 92), (86, 92)), close: true, fill: blue, stroke: none)
  // ISI 圆角方框
  draw.rect(P(u, 146, 20), P(u, 254, 96), fill: white, stroke: (paint: dk, thickness: 4.0pt), radius: 8pt)
  // 内部字符式图形
  pl(u, ((160, 30), (170, 30), (170, 84), (160, 84)), close: true, fill: dk, stroke: none)
  pl(u, ((176, 32), (176, 42), (224, 42), (232, 50), (232, 42), (224, 32)), close: true, fill: dk, stroke: none)
  pl(u, ((188, 44), (200, 44), (200, 82), (242, 82), (242, 92), (188, 92)), close: true, fill: dk, stroke: none)
  pl(u, ((210, 56), (242, 56), (242, 72), (210, 72)), close: true, fill: dk, stroke: none)
  pl(u, ((226, 56), (238, 56), (238, 78), (226, 78)), close: true, fill: dk, stroke: none)
})
