// 图 9.9  一维机器人定位示例（三行：先验、预测、更新）
// 原图 1358×606
#import "_kit.typ": *
#fig(1358, 606, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, curve, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.curve, h.arr)
  let blue = rgb("#4472c4")
  let lblue = rgb("#8fa8d8")
  let orange = rgb("#ed7d31")
  let star = rgb("#ffc000")
  // 竖直虚线
  ln((196, 20), (196, 606), stroke: st(rgb("#4472c4"), 1.6pt, dash: "dashed"))
  ln((566, 20), (566, 606), stroke: st(rgb("#4472c4"), 1.6pt, dash: "dashed"))
  // 顶部标签
  txt(196, 20, [$x(k-1)$], size: 15pt)
  txt(566, 20, [$x(k)$], size: 15pt)
  txt(1160, 22, [$x_("星形")$], size: 15pt)
  // 三行水平浅灰线
  for y in (212, 358, 500) {
    ln((140, y), (1358, y), stroke: st(rgb("#d0d0d0"), 1.4pt))
  }
  // 机器人绘制：x 中心、y 基线、高斯峰位置与宽度
  let robot(x, y, peakx, s: 0.0) = {
    // 车身
    draw-rounded(h, x - 108, y - 46, x + 112, y + 2, radius: 22, fill: blue, stroke: st(rgb("#2f5597"), 1.2pt))
    // 顶部小凸起
    rect(x - 66, y - 55, x - 24, y - 44, fill: blue, stroke: none, radius: 2pt)
    rect(x + 26, y - 55, x + 56, y - 44, fill: blue, stroke: none, radius: 2pt)
    // 四个轮子
    for wx in (x - 78, x - 36, x + 44, x + 86) {
      circle(wx, y + 14, 16, fill: lblue, stroke: st(blue, 1.5pt))
      circle(wx, y + 14, 7, fill: white, stroke: st(blue, 1.2pt))
    }
    // 高斯分布曲线（中心 peakx）
    if s > 0 {
      let pts = ()
      for i in range(0, 41) {
        let dx = -100 + i * 5
        let val = 46 * calc.exp(-0.5 * (dx / s) * (dx / s))
        pts.push((peakx + dx, y - 54 - val))
      }
      curve(pts, stroke: st(blue, 2pt))
    }
  }
  // t=k-1 行
  txt(0, 190, [$t=k-1$], size: 13pt, anchor: "west")
  robot(196, 210, 196, s: 16)
  // t=k 行（预测后右移）
  txt(0, 336, [$t=k$], size: 13pt, anchor: "west")
  robot(566, 356, 566, s: 40)
  // t=k 行（测量更新后，更窄）
  txt(0, 478, [$t=k$], size: 13pt, anchor: "west")
  robot(566, 498, 566, s: 28)
  // 观测箭头 z(k)
  arr((690, 456), (1136, 456), col: orange, t: 2.4pt, scale: 0.6, dash: "dashed")
  txt(906, 430, [$z(k)$], size: 14pt)
  // 三颗黄色星标
  let star-node(cx, cy, r) = {
    let pts = ()
    for i in range(0, 10) {
      let a = (-90 + i * 36) * 1deg
      let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
      pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
    }
    pl(pts, fill: star, stroke: st(rgb("#e0a800"), 1.2pt), close: true)
  }
  star-node(1160, 182, 32)
  star-node(1160, 330, 32)
  star-node(1160, 466, 32)
})
