// =====================================================================
// fsm_blanked —— 抓取-搬运-放置有限状态机（含黄色待填标注 1–4）
// 原图：pipeline_typst/manipulation/figures/fsm_blanked.png（919×365 px）
// 状态：Find Ball → Approach Ball → Pick Ball → Move To Bin → Place Ball，
// 底部 Failure / Wait for Help / Success；黄色矩形为原图 1–4 号高亮块。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17
#let u = W / 919
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 365 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#let arrow(x1, y1, x2, y2, th: 0.9pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: th)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - 7 * ux + 3 * uy, y2 - 7 * uy - 3 * ux), stroke: th)
  draw.line(P(x2, y2), P(x2 - 7 * ux - 3 * uy, y2 - 7 * uy + 3 * ux), stroke: th)
}
// 弧线（用若干折线点近似）并带箭头
#let arc-arrow(pts, th: 0.9pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: th)
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(b.at(0), b.at(1)), P(b.at(0) - 7 * ux + 3 * uy, b.at(1) - 7 * uy - 3 * ux), stroke: th)
  draw.line(P(b.at(0), b.at(1)), P(b.at(0) - 7 * ux - 3 * uy, b.at(1) - 7 * uy + 3 * ux), stroke: th)
}
// 二次曲线采样
#let curve(p0, p1, bow, n: 16) = {
  range(n + 1).map(i => {
    let t = i / n
    let x = p0.at(0) * (1 - t) + p1.at(0) * t
    let y = p0.at(1) * (1 - t) + p1.at(1) * t
    // 在中点加垂直方向弓高 bow
    let nx = -(p1.at(1) - p0.at(1))
    let ny = p1.at(0) - p0.at(0)
    let l = calc.sqrt(nx * nx + ny * ny)
    let s = 4 * t * (1 - t)
    (x + bow * nx / l * s, y + bow * ny / l * s)
  })
}
#let state(x1, y1, x2, y2, label) = {
  draw.rect(P(x1, y1), P(x2, y2), stroke: 0.9pt, fill: white)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 5pt)[#label], anchor: "center")
}
#let lbl(x, y, s, sz: 5pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(919, 365), fill: white, stroke: none)

  // ---- 主干状态 ----
  state(0, 125, 57, 148, [找球])
  state(198, 125, 270, 148, [接近球])
  state(430, 125, 478, 148, [取球])
  state(643, 125, 710, 148, [移至箱])
  state(868, 125, 919, 148, [放球])
  state(225, 345, 275, 365, [失败])
  state(428, 345, 495, 365, [等待帮助])
  state(657, 345, 708, 365, [成功])

  // ---- 前向转移 ----
  arrow(57, 136, 198, 136)
  arrow(270, 136, 430, 136); lbl(340, 131, [球靠近])
  arrow(478, 136, 643, 136); lbl(560, 131, [球已抓取])
  arrow(710, 136, 868, 136); lbl(790, 131, [到达箱])
  arrow(893, 148, 683, 343); lbl(800, 252, [球已放置])
  arrow(495, 355, 657, 355); lbl(575, 351, [帮助成功])
  arrow(428, 355, 275, 355); lbl(350, 351, [帮助失败])

  // ---- 故障转移（五个状态 → Wait for Help） ----
  for (x1, x2, fx) in ((30, 445, 176), (232, 455, 230), (452, 462, 462), (675, 470, 562), (890, 482, 650)) {
    arrow(x1, 148, x2, 345)
    lbl(fx, 260, [故障])
  }

  // ---- 返回 Find Ball 的 "Ball Lost" 弧 ----
  // Approach → Find
  arc-arrow(curve((198, 125), (57, 125), -55))
  lbl(112, 74, [球丢失])
  // Pick → Find
  arc-arrow(curve((430, 125), (40, 125), -70))
  lbl(210, 44, [球丢失])
  // Move To Bin → Find（标签被 2 号黄色块覆盖）
  arc-arrow(curve((643, 125), (30, 125), -88))
  // Place Ball → Find（最外侧大弧）
  arc-arrow(curve((880, 125), (25, 125), -112))
  lbl(375, 9, [球丢失])

  // ---- 中间回退弧 ----
  // Pick → Approach（Ball Found ∧ Ball Far）
  arc-arrow(curve((430, 148), (270, 148), 33))
  lbl(300, 178, [找到球 ∧ 球远])
  // Move To Bin → Approach
  arc-arrow(curve((643, 148), (270, 148), 65))
  lbl(420, 212, [找到球 ∧ 球远])
  // Move To Bin → Pick Ball
  arc-arrow(curve((643, 125), (478, 125), -22))
  lbl(515, 96, [找到球 ∧ 球近 ∧ 未抓球])
  // Place Ball → Pick Ball
  arc-arrow(curve((868, 125), (478, 125), -45))
  lbl(590, 72, [找到球 ∧ 球近 ∧ 未抓球])
  // Place Ball → Move To Bin
  arc-arrow(curve((868, 148), (710, 148), 40))
  lbl(700, 170, [找到球 ∧ 球近 ∧ 球已抓取 ∧ 未到达箱])

  // ---- 黄色高亮块与编号 1–4 ----
  let yel = rgb("#ffff00")
  draw.rect(P(95, 127), P(150, 141), fill: yel, stroke: none)
  draw.content(P(83, 133), text(size: 5pt)[1], anchor: "center")
  draw.rect(P(326, 34), P(377, 48), fill: yel, stroke: none)
  draw.content(P(314, 41), text(size: 5pt)[2], anchor: "center")
  draw.rect(P(431, 126), P(478, 145), fill: yel, stroke: none)
  draw.content(P(421, 135), text(size: 5pt)[3], anchor: "center")
  draw.rect(P(518, 238), P(608, 251), fill: yel, stroke: none)
  draw.content(P(506, 244), text(size: 5pt)[4], anchor: "center")
})
