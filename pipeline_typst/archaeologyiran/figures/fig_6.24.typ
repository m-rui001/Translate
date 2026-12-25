// =====================================================================
// 图 6.24 —— 建筑基址地形平面图（墙体网格石砌 + 等高线）
// 原图：figures/fig_6.24.jpg（384×382）
// 说明：细灰线为地形等高线；粗灰带内填方格网为石砌墙体，围成主建筑
//       及向外延伸的墙段；中央偏上有一处深色凹坑/灶迹。无文字标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 384
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)

#let contourc = rgb("#9a9a9a")
#let wallc = rgb("#c9c9c9")
#let walld = rgb("#888888")

// 等高线：一条起伏的折线（y 由函数给出）
#let contour(y0, amp, freq, phase) = {
  let pts = ()
  for k in range(41) {
    let x = k * 9.6
    let y = y0 + amp * calc.sin(x * freq + phase) + 0.35 * amp * calc.sin(x * freq * 2.3 + phase * 1.7)
    pts.push(P(x, y))
  }
  draw.hobby(..pts, stroke: (paint: contourc, thickness: 0.4pt))
}

// 网格石砌墙：沿折线绘制粗灰带，再在带内画小方格（石砌块）
#let gridwall(pts, w: 13) = {
  for k in range(pts.len() - 1) {
    let a = pts.at(k)
    let b = pts.at(k + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: walld, thickness: w * 1pt + 1pt))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: wallc, thickness: w * 1pt))
    // 沿段均匀布置石块格
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let n = calc.max(1, int(len / (w * 0.85)))
    let nx = -dy / len
    let ny = dx / len
    for j in range(n + 1) {
      let t = j / n
      let cx = a.at(0) + dx * t
      let cy = a.at(1) + dy * t
      draw.line(P(cx - nx * w / 2, cy - ny * w / 2), P(cx + nx * w / 2, cy + ny * w / 2),
        stroke: (paint: rgb("#6f6f6f"), thickness: 0.45pt))
    }
  }
}

// 方形石墩（网格式）
#let block(cx, cy, sz: 20) = {
  draw.rect(P(cx - sz / 2, cy - sz / 2), P(cx + sz / 2, cy + sz / 2),
    fill: wallc, stroke: walld)
  for k in range(1, 3) {
    draw.line(P(cx - sz / 2, cy - sz / 2 + sz * k / 3), P(cx + sz / 2, cy - sz / 2 + sz * k / 3),
      stroke: rgb("#6f6f6f"), thickness: 0.45pt)
    draw.line(P(cx - sz / 2 + sz * k / 3, cy - sz / 2), P(cx - sz / 2 + sz * k / 3, cy + sz / 2),
      stroke: rgb("#6f6f6f"), thickness: 0.45pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 等高线背景 =================
  for i in range(0, 22) {
    let y0 = 8 + i * 17.5
    let amp = 7 + 3 * calc.sin(i * 0.9)
    let ph = i * 1.3
    let pts = ()
    for k in range(41) {
      let x = k * 9.6
      let y = y0 + amp * calc.sin(x * 0.045 + ph) + 2.5 * calc.sin(x * 0.11 + ph * 1.7)
      // 避开右下地形凸起区：整体仍连续
      pts.push(P(x, y))
    }
    draw.hobby(..pts, stroke: (paint: contourc, thickness: 0.35pt))
  }
  // 右下局部小丘（同心闭合等高线）
  for r in (44, 34, 24, 14) {
    let pts = ()
    for k in range(16) {
      let a = k * 360deg / 16
      pts.push(P(334 + r * calc.cos(a) * 1.15, 286 + r * calc.sin(a) * 0.85))
    }
    draw.hobby(..pts, close: true, stroke: (paint: contourc, thickness: 0.4pt))
  }
  // 左下角地形凹地
  for r in (40, 28, 16) {
    let pts = ()
    for k in range(14) {
      let a = k * 360deg / 14
      pts.push(P(64 + r * calc.cos(a), 320 + r * calc.sin(a) * 0.7))
    }
    draw.hobby(..pts, close: true, stroke: (paint: contourc, thickness: 0.4pt))
  }

  // ================= 墙体与建筑 =================
  // 左上延伸墙（斜向至主建筑西北角）
  gridwall(((26, 28), (86, 34), (150, 48)), w: 13)
  block(38, 30, sz: 22)
  block(84, 35, sz: 20)

  // 主建筑西北角石墩群
  block(120, 64, sz: 26); block(146, 60, sz: 22); block(124, 92, sz: 22); block(150, 88, sz: 26)

  // 北侧墙（自主建筑东北角向东北延伸，再折向右下）
  gridwall(((168, 74), (246, 48), (300, 28), (340, 46), (368, 56)), w: 14)
  block(214, 60, sz: 18)
  block(292, 38, sz: 22)
  block(330, 46, sz: 20)
  // 东侧长墙（自右上斜向右下）
  gridwall(((318, 46), (322, 110), (320, 190), (334, 262), (360, 306), (382, 330)), w: 14)
  block(322, 146, sz: 20); block(322, 230, sz: 18)

  // 主建筑西侧长墙（向西南斜下）
  gridwall(((120, 112), (108, 168), (72, 230), (40, 276), (18, 292)), w: 14)
  block(106, 176, sz: 18); block(70, 236, sz: 20)
  block(30, 284, sz: 22)

  // 内部隔墙（自西北向东南）
  gridwall(((176, 118), (192, 180), (208, 240), (226, 286), (250, 322)), w: 13)
  block(188, 190, sz: 16); block(242, 300, sz: 18)

  // 横向隔墙（西墙中段至内部纵墙）
  gridwall(((108, 160), (160, 150), (230, 152), (292, 168), (322, 176)), w: 12)
  block(214, 152, sz: 16)

  // 南侧外墙（自西南角向东南斜下，再折向右侧）
  gridwall(((32, 292), (96, 310), (160, 330), (232, 352), (318, 356), (380, 344)), w: 14)
  block(150, 328, sz: 18); block(286, 354, sz: 18)

  // 内部横墙（下部横穿）
  gridwall(((160, 242), (210, 262), (262, 280), (300, 290)), w: 12)

  // 主建筑内部轮廓线（细线，示意台基边界）
  draw.line(P(148, 104), P(300, 78), P(318, 258), P(228, 328), P(124, 280), close: true,
    stroke: (paint: rgb("#b0b0b0"), thickness: 0.5pt, dash: (4pt, 3pt)))

  // 中央偏上深色凹坑/灶迹
  draw.line(P(112, 158), P(122, 146), P(140, 144), P(150, 156), P(142, 170), P(122, 172), close: true,
    fill: rgb("#4a4a4a"), stroke: rgb("#333333"))
  draw.line(P(118, 160), P(132, 152), P(140, 164), P(126, 166), close: true, fill: rgb("#8a8a8a"), stroke: none)
  draw.circle(P(180, 140), radius: 3 * u, fill: rgb("#6a6a6a"), stroke: none)

  // 右侧与下部零散小石墩
  block(346, 292, sz: 16)
  block(362, 232, sz: 14)
  block(196, 322, sz: 12)
})
