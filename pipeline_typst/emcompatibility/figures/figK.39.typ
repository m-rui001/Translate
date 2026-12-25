// 图 K.39 IEC 61000-4-8 磁场抗扰度测试装置：(a) 小 EUT 三种取向；(b) 大 EUT 测试布置
// CeTZ 手绘：上方三个小立方体与感应线圈/H 场箭头，下方大 EUT、线圈、接地参考平面。
#import "./_kit.typ": *

#fig(357, 391, 9.5, u => {
  let bl = rgb("#1f5fa8")
  // ---------- 小立方体（示意三正交方向） ----------
  let cube(x, y, s) = {
    // 正面
    draw.line(P(u, x, y), P(u, x + s, y), P(u, x + s, y + s), P(u, x, y + s), close: true, stroke: 1.3pt + bl)
    // 顶面与侧面
    let d = 12.0
    draw.line(P(u, x, y), P(u, x + d, y - d), P(u, x + s + d, y - d), P(u, x + s, y), stroke: 1.2pt + bl)
    draw.line(P(u, x + s, y), P(u, x + s + d, y - d), P(u, x + s + d, y + s - d), P(u, x + s, y + s), stroke: 1.2pt + bl)
  }
  let cubeEut(x, y, s, hx, hy) = {
    cube(x, y, s)
    txt(u, x + 12, y + 16, [EUT], size: 7pt, fill: bl, anchor: "left")
    draw.line(P(u, x + s / 2, y + s / 2 + 8), P(u, hx, hy), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
    txt(u, (x + s / 2 + hx) / 2 + 8, (y + s / 2 + 8 + hy) / 2 + 8, [H], size: 9pt)
  }
  // (a) 左：环绕方向
  ln(u, (18, 42), (18, 112), stroke: 0.8pt + ink)
  ln(u, (18, 43), (12, 36), stroke: 0.8pt + ink)
  ln(u, (18, 43), (24, 36), stroke: 0.8pt + ink)
  draw.line(P(u, 58, 66), P(u, 10, 66), P(u, 10, 118), P(u, 58, 118), stroke: 1.1pt + ink)
  cubeEut(45, 35, 38, 80, 15)
  // 中：竖直平面
  draw.line(P(u, 177, 10), P(u, 177, 135), P(u, 195, 150), stroke: 1.1pt + ink)
  cubeEut(148, 38, 36, 190, 72)
  // 右：水平平面
  draw.line(P(u, 232, 78), P(u, 330, 46), stroke: 1.1pt + ink)
  draw.line(P(u, 232, 78), P(u, 290, 78), stroke: 1.1pt + ink)
  cubeEut(248, 32, 35, 285, 66)
  ln(u, (247, 72), (235, 72), stroke: 0.8pt + ink)

  // ---------- (b) 大 EUT 测试布置 ----------
  // 接地参考平面（透视平行四边形）
  draw.line(P(u, 8, 380), P(u, 60, 305), P(u, 342, 305), P(u, 300, 380), close: true, stroke: 1.1pt + ink, fill: rgb("#f4f4f4"))
  // 大 EUT 立方体（正面 + 顶 + 侧）
  let x = 90.0
  let y = 205.0
  let s = 120.0
  let dx = 38.0
  let dy = 32.0
  draw.line(P(u, x, y), P(u, x + s, y), P(u, x + s, y + 130), P(u, x, y + 130), close: true, stroke: 1.4pt + bl, fill: rgb("#f7fbff"))
  draw.line(P(u, x, y), P(u, x + dx, y - dy), P(u, x + s + dx, y - dy), P(u, x + s, y), stroke: 1.3pt + bl)
  draw.line(P(u, x + s, y), P(u, x + s + dx, y - dy), P(u, x + s + dx, y + 130 - dy), P(u, x + s, y + 130), stroke: 1.3pt + bl)
  txt(u, x + 10, y + 18, [EUT], size: 8pt, fill: bl, anchor: "left")
  // 大线圈回路（外框实线 + 虚线透视）
  draw.line(P(u, 68, 298), P(u, 68, 82), P(u, 285, 82), P(u, 285, 298), stroke: 1.1pt + ink)
  draw.line(P(u, 170, 108), P(u, 170, 328), P(u, 277, 328), stroke: (paint: ink, thickness: 0.8pt, dash: (4pt, 3pt)))
  // 线圈底部支撑与接地
  rect(u, 88, 322, 255, 337, fill: rgb("#eeeeee"), stroke: 1pt + ink)
  for k in range(8) {
    ln(u, (98 + k * 20, 322), (98 + k * 20, 337), stroke: 0.7pt + ink)
  }
  draw.line(P(u, 150, 337), P(u, 150, 352), stroke: 0.8pt + ink)
  draw.line(P(u, 142, 352), P(u, 158, 352), stroke: 0.8pt + ink)
  draw.line(P(u, 145, 357), P(u, 155, 357), stroke: 0.8pt + ink)
  // 中央 H 场方向箭头（H 及三个正交箭头）
  draw.line(P(u, 150, 225), P(u, 150, 190), stroke: 1.1pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(u, 150, 225), P(u, 195, 195), stroke: 1.1pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(u, 150, 225), P(u, 190, 225), stroke: 1.1pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(u, 150, 240, [H], size: 10pt)
  // 底部层与 ~ 源标记
  ln(u, (62, 300), (275, 300), stroke: (paint: ink, thickness: 0.6pt, dash: (2pt, 2pt)))
  draw.line(P(u, 40, 330), P(u, 55, 330), stroke: 0.8pt + ink)
  txt(u, 48, 342, [~], size: 8pt)
  // 接地符号（右）
  draw.line(P(u, 292, 330), P(u, 292, 345), stroke: 0.8pt + ink)
  draw.line(P(u, 284, 345), P(u, 300, 345), stroke: 0.8pt + ink)
  draw.line(P(u, 287, 350), P(u, 297, 350), stroke: 0.8pt + ink)
  txt(u, 28, 372, [地面参考平面], size: 10pt, anchor: "left")
})
