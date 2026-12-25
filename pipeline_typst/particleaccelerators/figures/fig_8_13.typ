// 图 8.13  高频腔对横向轨迹与相空间的作用：左为有/无腔轨迹与动量矢量分解，右为相空间振幅衰减
// 原图 1358×515 px，蓝/黑线稿
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 17cm, height: 6.45cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 1358
#let H = 515
#let u = 17 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")
#let red = rgb("#d02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图：轨迹与动量矢量 =================
  let ox = 8
  let oy = 340
  draw.line(P(ox, oy + 5), P(870, oy + 5), stroke: 1.6pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.line(P(ox, oy + 5), P(ox, 195), stroke: 1.6pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.content(P(ox + 20, 218), anchor: "center", text(size: 10pt)[$u$])
  draw.content(P(838, oy - 22), anchor: "center", text(size: 10pt)[$s$])
  // 有腔轨迹（蓝色实线）：原点→驼峰→谷→驼峰→终点
  let traj = range(0, 220).map(i => {
    let x = ox + i / 219 * 855
    let y = oy - 92 * calc.sin((x - ox) / 430 * 2 * calc.pi) * 0.95 - 12 * calc.sin((x - ox) / 430 * 4 * calc.pi)
    P(x, y)
  })
  // 直接按原图关键点用平滑分段插值（避免公式偏差）
  let p1 = (P(ox, oy), P(215, 255))
  let p2 = (P(215, 255), P(390, oy), P(545, 470), P(715, oy), P(780, 252))
  let p3 = (P(780, 252), P(850, 340))
  // 用正弦族生成平滑曲线
  let solid = range(0, 241).map(i => {
    let x = ox + i / 240 * 855
    let base = oy - 90 * calc.sin((x - ox) / 432 * 2 * calc.pi) - 10 * calc.max(0, calc.sin((x - ox) / 216 * calc.pi))
    P(x, base)
  })
  draw.line(..solid, stroke: (paint: blue, thickness: 1.8pt))
  // 无腔轨迹（蓝色虚线）：从 255 处分叉后更深地下沉
  let dotted = range(0, 150).map(i => {
    let x = 250 + i / 149 * 610
    let y = 340 + 130 * calc.sin((x - 250) / 455 * calc.pi) - 45 * calc.sin((x - 250) / 455 * 2 * calc.pi) * 0.6
    P(x, calc.min(y, 505))
  })
  draw.line(..dotted, stroke: (paint: blue, thickness: 1.8pt, dash: "dotted"))
  // 腔位置（红色）
  draw.content(P(120, 418), anchor: "center", text(size: 10pt, fill: red)[谐振腔])
  draw.line(P(132, 404), P(132, 350), stroke: (paint: red, thickness: 1.4pt), mark: (end: "stealth", fill: red, scale: 0.45))
  // 动量矢量分解（在驼峰处 (215,255)）
  let cx = 215
  let cy = 255
  // 竖向 pu 箭头
  draw.line(P(cx, cy), P(cx, 190), stroke: (paint: blk, thickness: 1.5pt), mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(150, 220), anchor: "center", text(size: 9.3pt)[$p_u$])
  // p、p+Δp、p_s、p_s+Δp_s
  draw.line(P(cx, cy), P(320, 220), stroke: 1.5pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(300, 208), anchor: "center", text(size: 9.3pt)[$p$])
  draw.line(P(cx, cy), P(385, 208), stroke: 1.5pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(402, 206), anchor: "center", text(size: 9.3pt)[$p + Delta p$])
  draw.line(P(cx, cy), P(320, 268), stroke: (paint: blue, thickness: 1.5pt), mark: (end: "stealth", fill: blue, scale: 0.45))
  draw.content(P(300, 286), anchor: "center", text(size: 9.3pt, fill: blue)[$p_s$])
  draw.line(P(cx, cy), P(385, 276), stroke: (paint: blue, thickness: 1.5pt), mark: (end: "stealth", fill: blue, scale: 0.45))
  draw.content(P(440, 276), anchor: "center", text(size: 9.3pt, fill: blue)[$p_s + Delta p_s$])
  // 虚线矩形辅助线
  draw.line(P(cx, 190), P(385, 190), stroke: (paint: blk, thickness: 0.9pt, dash: "dotted"))
  draw.line(P(385, 190), P(385, 276), stroke: (paint: blk, thickness: 0.9pt, dash: "dotted"))
  draw.line(P(cx, 190), P(cx, cy), stroke: (paint: blk, thickness: 0.9pt, dash: "dotted"))
  draw.line(P(385, 276), P(330, 276), stroke: (paint: blk, thickness: 0.9pt, dash: "dotted"))
  draw.line(P(385, 276), P(385, 208), stroke: (paint: blk, thickness: 0.9pt, dash: "dotted"))
  // 轨迹文字标注
  draw.content(P(700, 190), anchor: "center", text(size: 10pt)[轨迹])
  draw.content(P(700, 218), anchor: "center", text(size: 10pt)[带腔])
  draw.line(P(690, 232), P(778, 250), stroke: 1.1pt)
  draw.content(P(740, 400), anchor: "center", text(size: 10pt)[轨迹])
  draw.content(P(740, 428), anchor: "center", text(size: 10pt)[无腔])
  draw.line(P(720, 382), P(655, 450), stroke: 1.1pt)

  // ================= 右图：相空间上的振幅衰减 =================
  let rx = 930
  let ry = 400
  draw.line(P(rx, ry + 5), P(1352, ry + 5), stroke: 1.6pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.line(P(rx, ry + 5), P(rx, 40), stroke: 1.6pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.content(P(1320, ry - 22), anchor: "center", text(size: 10pt)[$u$])
  draw.content(P(980, 22), anchor: "center", text(size: 9.3pt)[$R/v (d u)/(d s)$])
  // 实线弧（振幅减小）
  draw.line(..range(0, 90).map(i => {
    let t = 185 - i / 89 * 110
    let a = t * calc.pi / 180
    P(960 + 330 * calc.cos(a), 300 + 270 * calc.sin(a))
  }), stroke: (paint: blue, thickness: 1.8pt))
  // 下一圈虚线弧（不同半径）
  draw.line(..range(0, 70).map(i => {
    let t = 5 - i / 69 * 100
    let a = t * calc.pi / 180
    P(1000 + 300 * calc.cos(a), 250 + 290 * calc.sin(a))
  }), stroke: (paint: blue, thickness: 1.6pt, dash: "dotted"))
  // A、B 点与垂直箭头
  let ax = 1155
  let ay = 140
  let bx = 1170
  let by = 240
  draw.line(P(rx, ry), P(ax, ay), stroke: (paint: blk, thickness: 1.0pt, dash: "dotted"))
  draw.line(P(rx, ry), P(bx, by), stroke: (paint: blk, thickness: 1.0pt, dash: "dotted"))
  draw.line(P(ax, ay), P(bx, by), stroke: (paint: blue, thickness: 1.8pt), mark: (end: "stealth", fill: blue, scale: 0.5))
  draw.content(P(ax - 4, ay - 22), anchor: "center", text(size: 13pt)[A])
  draw.content(P(bx + 16, by + 8), anchor: "center", text(size: 13pt)[B])
  // 相位进动角弧
  draw.line(..range(0, 14).map(i => {
    let a = (6 - i * 0.9) * calc.pi / 180
    P(rx + 230 * calc.cos(a), ry - 230 * calc.sin(a))
  }), stroke: 1.2pt)
  draw.content(P(1010, 238), anchor: "center", text(size: 8.7pt)[相位推进])
  // 说明文字
  draw.content(P(1215, 342), anchor: "center", text(size: 9.3pt)[振幅减小])
  // 右上角 A/B 说明
  draw.content(P(1010, 28), anchor: "west", text(size: 9.9pt)[A : 谐振腔入口])
  draw.content(P(1010, 56), anchor: "west", text(size: 9.9pt)[B : 谐振腔出口])
})
