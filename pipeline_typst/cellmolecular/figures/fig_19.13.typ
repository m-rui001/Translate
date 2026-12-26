// 图 19.13 细胞周期检验点（G1、G2、M 与 G0）
#import "_kit.typ": *

// 三次贝塞尔采样为折线点（像素坐标），用于绘制光滑连接线
#let cubic_pts(p0, p1, p2, p3, n: 18) = {
  let out = ()
  for k in range(n + 1) {
    let t = k / n
    let a = (1 - t) * (1 - t) * (1 - t)
    let b = 3 * (1 - t) * (1 - t) * t
    let c = 3 * (1 - t) * t * t
    let d = t * t * t
    out.push((
      a * p0.at(0) + b * p1.at(0) + c * p2.at(0) + d * p3.at(0),
      a * p0.at(1) + b * p1.at(1) + c * p2.at(1) + d * p3.at(1),
    ))
  }
  out
}

// 曲线末端箭头：tip 为尖端像素坐标，dir 为指向方向向量
#let head(P, tip, dir, l: 14, w: 6.5, color: black) = {
  let n = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let ux = dir.at(0) / n
  let uy = dir.at(1) / n
  let bx = tip.at(0) - ux * l
  let by = tip.at(1) - uy * l
  poly((P(tip.at(0), tip.at(1)), P(bx - uy * w, by + ux * w), P(bx + uy * w, by - ux * w)), close: true, fill: color, color: color, lw: 0.1pt)
}

// 厚环形箭头：沿圆弧 a0→ab 的宽带，箭头尖端在 atip（整个箭头为单一闭合轮廓，无拼接缝）
#let ring_arrow(P, cx, cy, rin, rout, a0, ab, atip, col) = {
  let edge = rgb(70, 110, 150)
  let n = calc.max(8, int((ab - a0) / 6))
  let q = ()
  // 外缘：a0 → ab
  for k in range(n + 1) {
    let a = (a0 + (ab - a0) * k / n) * 1deg
    q.push((cx + rout * calc.cos(a), cy + rout * calc.sin(a)))
  }
  // 箭头外肩 → 尖端 → 内肩
  let abr = ab * 1deg
  let atr = atip * 1deg
  let rm = (rin + rout) / 2
  q.push((cx + (rout + 7) * calc.cos(abr), cy + (rout + 7) * calc.sin(abr)))
  q.push((cx + rm * calc.cos(atr), cy + rm * calc.sin(atr)))
  q.push((cx + (rin - 7) * calc.cos(abr), cy + (rin - 7) * calc.sin(abr)))
  // 内缘：ab → a0
  for k in range(n + 1) {
    let a = (ab + (a0 - ab) * k / n) * 1deg
    q.push((cx + rin * calc.cos(a), cy + rin * calc.sin(a)))
  }
  poly(q.map(t => P(t.at(0), t.at(1))), close: true, fill: col, color: edge, lw: 1.2pt)
}

#fig(768, 735, (u, P) => {
  let blue = rgb(150, 200, 245)
  let mag = rgb(235, 20, 220)
  let green = rgb(120, 60, 150)

  // 右侧黑色竖条（与原图一致）
  rect(P(748, 0), P(768, 735), fill: black, color: black, lw: 0.1pt)

  // 标题
  txt(P(360, 34), [细胞周期#text(fill: mag)[检查点]], size: 15pt, weight: "bold")

  // 环形三段粗箭头（顺时针：G2 → M/C → G1 → S）
  let cx = 315
  let cy = 430
  ring_arrow(P, cx, cy, 213, 287, 190, 248, 262, blue)
  ring_arrow(P, cx, cy, 213, 287, 282, 393, 409, blue)
  ring_arrow(P, cx, cy, 213, 287, 61, 169, 183, blue)

  // M / C 分界与灰色分隔条
  seg(P(315, 105), P(315, 195), lw: 3.2pt, color: rgb(160, 160, 160))
  txt(P(301, 180), "M", size: 11pt, weight: "bold")
  txt(P(345, 180), "C", size: 11pt, weight: "bold")

  // 各时期标签
  txt(P(316, 252), "M", size: 11pt, weight: "bold")
  txt(P(170, 378), "G₂", size: 10.5pt, weight: "bold")
  txt(P(447, 420), "G₁", size: 10.5pt, weight: "bold")
  txt(P(210, 668), "S", size: 11pt, weight: "bold")
  txt(P(716, 402), "G₀", size: 11.5pt, weight: "bold")

  // 粉色对勾
  let check(x, y) = {
    poly((P(x, y), P(x + 9, y + 13), P(x + 24, y - 18)), lw: 3.2pt, color: mag)
  }
  check(326, 248)
  check(200, 384)
  check(470, 428)

  // 检验点粗黑线
  seg(P(10, 315), P(150, 385), lw: 3.8pt, color: black)
  seg(P(512, 450), P(640, 465), lw: 3.8pt, color: black)

  // 有丝分裂出口：弯箭头指向两个子细胞
  let ex = cubic_pts((378, 158), (425, 130), (470, 120), (514, 117))
  poly(ex.map(q => P(q.at(0), q.at(1))), lw: 1.5pt, color: black)
  head(P, (532, 110), (1, -0.34), l: 17, w: 7.5)
  for cyc in (103, 148) {
    circ(P(548, cyc), 15, fill: white, stroke: (paint: black, thickness: 1.3pt))
    circ(P(548, cyc), 7, fill: green)
  }

  // G0 分支：去 G0 与回环的弯箭头
  let g0a = cubic_pts((568, 296), (620, 285), (660, 310), (674, 346))
  poly(g0a.map(q => P(q.at(0), q.at(1))), lw: 1.8pt, color: black)
  head(P, (681, 364), (13, 36), l: 18, w: 8)
  let g0b = cubic_pts((704, 450), (660, 490), (608, 512), (579, 507))
  poly(g0b.map(q => P(q.at(0), q.at(1))), lw: 1.8pt, color: black)
  head(P, (560, 505), (-30, -5), l: 18, w: 8)
})
