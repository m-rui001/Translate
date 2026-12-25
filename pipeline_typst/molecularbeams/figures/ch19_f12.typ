// 图 19.12　两态布居随时间的演化：上图为末态（final state）布居（线性轴 0–1），
// 下图为中间态（intermediate state）布居（对数轴，10⁻²–10⁻⁴，标出 10⁻³）；
// 横轴为 TIME [ns] 或 Z [µm]，范围 −250…+150（刻度 −200、−100、0、100）。
// 两面板之间以带“//”断轴符号的分隔线相连；曲线数据由原图像素逐点量取。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 946
#let H = 906
#let w-cm = 11
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// Catmull-Rom 插值：稀疏测点 → 平滑折线
#let sample(pts, sub: 10) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= n { pts.at(n - 1) } else { pts.at(i + 2) }
    for k in range(sub) {
      let t = k / sub
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(n - 1))
  out
}

#context canvas({
  // 白色满幅底板固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let curve = rgb("#1e1e1e")

  // 坐标映射（实测像素）：面板上 y: population=0 → 637，1.0 → 19（0.1 = 61.8 px）
  let Yu(p) = 637 - 618 * p
  // 面板下 y 仅为曲线/刻度像素坐标：10⁻² → 637，10⁻³ → 713.5，10⁻⁴ → 792
  // x 轴刻度位置（每 50 单位一格）
  let xticks = (248.5, 345.5, 443.5, 539.5, 638, 734, 830.5)

  // ================= 外框与面板分隔线 =================
  draw.rect(P(152.5, 19), P(929.5, 792), stroke: 1.5pt + ink, fill: none)
  draw.line(P(152.5, 636.5), P(929.5, 636.5), stroke: 1.5pt + ink)

  // 断轴符号“//”：左右两侧各两条平行斜线，跨过分隔线
  draw.line(P(137, 667), P(160, 645), stroke: 1.4pt + ink)
  draw.line(P(143, 675), P(166, 653), stroke: 1.4pt + ink)
  draw.line(P(912, 668), P(935, 646), stroke: 1.4pt + ink)
  draw.line(P(918, 676), P(941, 654), stroke: 1.4pt + ink)

  // ================= 上图 y 轴：0–1.0，每 0.1 小刻度，0.5/1.0 长刻度 =================
  for k in range(1, 10) {
    let y = Yu(k * 0.1)
    let long = k == 5
    draw.line(P(152.5, y), P(if long { 171 } else { 162 }, y), stroke: 1.2pt + ink)
  }
  draw.content(P(140, 22), anchor: "east", text(size: 14.5pt)[1.0])
  draw.content(P(140, 329), anchor: "east", text(size: 14.5pt)[0.5])
  draw.content(P(140, 634), anchor: "east", text(size: 14.5pt)[0])

  // ================= 下图 y 轴：对数刻度，标出 10⁻³ =================
  draw.line(P(152.5, 713.5), P(172, 713.5), stroke: 1.2pt + ink)
  draw.content(P(140, 707), anchor: "east", text(size: 15.5pt)[10#super[−3]])
  // y 轴标题（竖排，自下而上阅读）
  draw.content(P(26, 391), text(size: 16pt, rotate(-90deg, reflow: true)[布居数]))

  // ================= x 轴刻度：分隔线与底边内侧向上的刻度 =================
  for x in xticks {
    draw.line(P(x, 636.5), P(x, 625), stroke: 1.2pt + ink)
    draw.line(P(x, 792), P(x, 780), stroke: 1.2pt + ink)
  }
  // x 轴数字标签（位置按原图）
  draw.content(P(240, 820), text(size: 14.5pt)[−200])
  draw.content(P(438.5, 820), text(size: 14.5pt)[−100])
  draw.content(P(638, 820), text(size: 14.5pt)[0])
  draw.content(P(833.5, 820), text(size: 14.5pt)[100])
  // x 轴标题
  draw.content(P(544, 884), text(size: 17pt)[时间 [ns] 或 Z [µm]])

  // ================= 面板内文字 =================
  draw.content(P(447, 110), text(size: 16.5pt)[末态])
  draw.content(P(375, 682), text(size: 16.5pt)[中间态])
  draw.content(P(385, 733), text(size: 16.5pt)[])

  // ================= 上图曲线：末态布居的 S 形上升 =================
  let curve-u = (
    (300, 635), (340, 634.5), (360, 633.5), (380, 633), (395, 631.5), (410, 630),
    (425, 626.5), (440, 620.5), (455, 609.5), (470, 592.5), (485, 570), (500, 536),
    (515, 485), (530, 414), (545, 331.5), (560, 258), (575, 194), (590, 142),
    (605, 101), (620, 72), (635, 55), (650, 44.5), (665, 37), (680, 31.5),
    (695, 29.5), (710, 27.5), (730, 25.5), (760, 24.5), (820, 23.5), (880, 23.5),
    (930, 23.5),
  )
  let pts-u = ()
  for p in sample(curve-u, sub: 8) { pts-u.push(P(p.at(0), p.at(1))) }
  draw.line(..pts-u, stroke: 1.6pt + curve)

  // ================= 下图曲线：中间态布居的脉冲（峰值约 10⁻³·¹） =================
  let curve-l = (
    (405, 785.5), (420, 785), (435, 784), (450, 781), (465, 777), (480, 768),
    (495, 760), (510, 748), (520, 736), (530, 727), (540, 722), (550, 722),
    (560, 727), (570, 733), (580, 739), (590, 748), (600, 756), (610, 763),
    (620, 769), (630, 776), (640, 779), (655, 781.5), (675, 783.5), (700, 784.5),
    (750, 785), (850, 785.5), (930, 785.5),
  )
  let pts-l = ()
  for p in sample(curve-l, sub: 8) { pts-l.push(P(p.at(0), p.at(1))) }
  draw.line(..pts-l, stroke: 1.6pt + curve)
})
