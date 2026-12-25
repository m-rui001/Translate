// 图 3.66 —— A. 隔离→迁移→祖先群体的群体模型 B. 交叉合并速率随时间的阶梯变化
// 原图 795×328 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 795
#let H = 328
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#3a5ad8")
  let red = rgb("#e84a3a")
  let grn = rgb("#3ab84a")
  let hd = ("Segoe Print", "Comic Sans MS")
  txt(10, 22, "A. POPULATION", size: 11.8pt, anchor: "west", font: hd)
  txt(40, 55, "模型", size: 11.8pt, anchor: "west", font: hd)
  // 时间轴
  ln((260, 20), (770, 20), stroke: st(o, 2.4pt))
  arr((770, 20), (785, 20), col: o, t: 2.4pt, scale: 0.7); arr((260, 20), (250, 20), col: o, t: 2.4pt, scale: 0.7)
  txt(500, 15, "时间", size: 11.1pt, font: hd)
  // 阶段分隔竖线（绿）
  ln((410, 65), (410, 245), stroke: st(grn, 2pt))
  ln((550, 65), (550, 245), stroke: st(grn, 2pt))
  txt(300, 60, "ISOLATED", size: 11.1pt, font: hd, fill: grn)
  txt(440, 60, "迁移", size: 11.1pt, font: hd, fill: grn)
  txt(600, 100, "祖先", size: 11.1pt, font: hd, fill: grn); txt(620, 125, "群体", size: 11.1pt, font: hd, fill: grn)
  // 群体轮廓（左宽右窄楔形）
  ln((260, 70), (550, 115), stroke: st(o, 2pt))
  ln((260, 120), (550, 170), stroke: st(o, 2pt))
  ln((260, 200), (550, 155), stroke: st(o, 2pt))
  ln((260, 245), (550, 205), stroke: st(o, 2pt))
  // 中间虚线
  ln((260, 165), (650, 150), stroke: st(o, 1.6pt), dash: "dashed")
  // 右侧祖先横线
  ln((550, 150), (770, 150), stroke: st(o, 2.4pt))
  ln((550, 205), (770, 205), stroke: st(o, 2.4pt))
  // 蓝色谱系
  for j in range(5) {
    let y0 = 90 + j * 12
    let pts = ()
    for i in range(0, 60) {
      let t = i / 59.0
      let x = 270 + t * 280
      let y = y0 + 20 * t + 4 * calc.sin(t * 30 + j * 2) * (1 - t)
      pts.push((x, y))
    }
    curve(pts, stroke: st(blue, 2pt))
  }
  // 蓝色跨阶段合并线
  curve(((410, 155), (470, 158), (540, 160), (560, 150), (650, 150)), stroke: st(blue, 2pt))
  // 红色谱系
  for j in range(4) {
    let y0 = 190 + j * 14
    let pts = ()
    for i in range(0, 60) {
      let t = i / 59.0
      let x = 270 + t * 270
      let y = y0 + 20 * t + 4 * calc.sin(t * 30 + j * 2 + 1) * (1 - t)
      pts.push((x, y))
    }
    curve(pts, stroke: st(red, 2pt))
  }
  curve(((410, 188), (470, 190), (540, 180), (560, 150), (690, 150)), stroke: st(red, 2pt))
  // 左侧叶
  for j in range(5) { circle(262, 90 + j * 12, 5, fill: blue, stroke: none) }
  for j in range(4) { circle(262, 190 + j * 14, 5, fill: red, stroke: none) }
  // B 面板
  txt(8, 285, "B. CROSS", size: 11.8pt, anchor: "west", font: hd)
  txt(15, 315, "溯祖", size: 11.8pt, anchor: "west", font: hd)
  txt(10, 345, "RATE", size: 11.8pt, anchor: "west", font: hd)
  ln((195, 285), (195, 355), stroke: st(o, 1.6pt))
  ln((195, 355), (600, 355), stroke: st(o, 1.6pt))
  txt(188, 292, "1", size: 9.7pt, anchor: "east")
  txt(188, 355, "0", size: 9.7pt, anchor: "east")
  // 阶梯绿线
  pl(((195, 355), (410, 355), (410, 330), (550, 330), (550, 290), (760, 290)), stroke: st(grn, 4pt))
  // 灰色竖虚线阶段
  ln((410, 280), (410, 360), stroke: st(rgb("#aaaaaa"), 1pt), dash: "dashed")
  ln((550, 280), (550, 360), stroke: st(rgb("#aaaaaa"), 1pt), dash: "dashed")
})
