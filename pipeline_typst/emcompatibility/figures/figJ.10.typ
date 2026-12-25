// 图 J.10 韩国认证 KC 标志
#import "./_kit.typ": *
#fig(440, 520, 10.0, u => {
  let dk = rgb("#1a1a1a")
  // 左侧 K 竖笔与斜笔
  pl(u, ((60, 60), (70, 60), (70, 460), (60, 460)), close: true, fill: dk, stroke: none)
  pl(u, ((70, 220), (130, 60), (144, 60), (84, 220)), close: true, fill: dk, stroke: none)
  pl(u, ((70, 220), (132, 460), (118, 460), (70, 250), (70, 220)), close: true, fill: dk, stroke: none)
  // 右侧 C 形大圆弧
  draw.arc(P(u, 250, 260), anchor: "origin", start: 55deg, stop: 305deg, radius: 190 * u, stroke: 16pt + dk)
  draw.arc(P(u, 250, 260), anchor: "origin", start: 55deg, stop: 305deg, radius: 105 * u, stroke: 14pt + dk)
  // 右侧小 "C" 形内部
  pl(u, ((280, 160), (280, 360)), stroke: 12pt + dk)
})
