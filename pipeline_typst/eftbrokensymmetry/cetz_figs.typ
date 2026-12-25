#import "@preview/cetz:0.5.3": canvas, draw

#let fig_1_1() = canvas({
  import draw: *
  // 左:低温有序,自旋同向排列
  rect((-2.2, -1.2), (0.9, 0.55), stroke: 0.5pt + luma(170), radius: 0.05)
  for i in range(0, 3) {
    for j in range(0, 2) {
      let x = -1.8 + i * 0.85
      let y = -0.85 + j * 0.85
      line((x, y), (x, y + 0.48), stroke: 1.2pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.45))
    }
  }
  content((-0.65, -1.48), text(size: 8pt)[低于 $T_C$])
  // 右:高温无序,自旋杂乱
  rect((1.35, -1.2), (4.45, 0.55), stroke: 0.5pt + luma(170), radius: 0.05)
  let angs = (0.2, 1.1, 2.4, 0.8, 1.8, 2.9, 0.5, 2.0, 1.3, 2.6, 0.9, 1.6)
  let k = 0
  for i in range(0, 3) {
    for j in range(0, 2) {
      let x = 1.75 + i * 0.95
      let y = -0.85 + j * 0.85
      let a = angs.at(k)
      line((x, y), (x + 0.40 * calc.cos(a), y + 0.40 * calc.sin(a)), stroke: 1.2pt + rgb("#b04a2f"), mark: (end: "stealth", scale: 0.45))
      k += 1
    }
  }
  content((2.9, -1.48), text(size: 8pt)[高于 $T_C$])
})

#let fig_2_1() = canvas({
  import draw: *
  let l = 3.2
  // 四条外线,箭头向内(初态)或向外(末态),标注 p1..p4
  line((0, 1.5), (1.1, 1.5), stroke: 1pt, mark: (end: "stealth", scale: 0.6))
  line((0.9, 0.2), (1.8, 0.9), stroke: 1pt, mark: (end: "stealth", scale: 0.6))
  line((3.6, 1.5), (2.7, 1.5), stroke: 1pt, mark: (end: "stealth", scale: 0.6))
  line((3.6, 0.2), (2.9, 0.9), stroke: 1pt, mark: (end: "stealth", scale: 0.6))
  circle((2.35, 1.1), radius: 0.35, fill: rgb("#eef3f8"), stroke: 0.8pt + rgb("#1f4e79"))
  content((2.35, 1.1), text(size: 8pt)[$cal(A)$])
  content((-0.25, 1.55), text(size: 8pt)[$p_1$])
  content((0.25, -0.05), text(size: 8pt)[$p_2$])
  content((3.85, 1.55), text(size: 8pt)[$p_3$])
  content((3.75, -0.05), text(size: 8pt)[$p_4$])
})

#let fig_4_1() = canvas({
  import draw: *
  // 左面板:内部对称性(场空间)
  rect((-2.6, -1.1), (0.0, 1.5), stroke: 0.5pt + luma(180), radius: 0.05)
  circle((-1.3, 0.55), radius: 0.5, stroke: 0.7pt + rgb("#1f4e79"), fill: rgb("#eef3f8"))
  content((-1.3, 0.55), text(size: 8pt)[$cal(M)$])
  for a in range(0, 8) {
    let ang = a * 45deg
    line((-1.3 + 0.58 * calc.cos(ang), 0.55 + 0.58 * calc.sin(ang)), (-1.3 + 0.82 * calc.cos(ang + 15deg), 0.55 + 0.82 * calc.sin(ang + 15deg)), stroke: 0.7pt + rgb("#b04a2f"), mark: (end: "stealth", scale: 0.4))
  }
  content((-1.3, -0.75), text(size: 8pt)[内部对称性])
  // 右面板:时空对称性(坐标空间)
  rect((0.6, -1.1), (3.2, 1.5), stroke: 0.5pt + luma(180), radius: 0.05)
  rect((0.9, -0.6), (2.9, 1.2), stroke: 0.7pt + rgb("#1f4e79"))
  for i in range(1, 4) {
    line((0.9 + i * 0.5, -0.6), (0.9 + i * 0.5, 1.2), stroke: 0.3pt + luma(180))
  }
  for j in range(1, 3) {
    line((0.9, -0.6 + j * 0.6), (2.9, -0.6 + j * 0.6), stroke: 0.3pt + luma(180))
  }
  line((0.9, -0.6), (1.5, -0.05), stroke: 0.8pt + rgb("#b04a2f"), mark: (end: "stealth", scale: 0.4))
  content((1.9, -0.9), text(size: 8pt)[时空对称性])
})

#let fig_5_1() = canvas({
  import draw: *
  // 左:铁磁体,箭头一致
  rect((-2.5, -1.1), (-0.2, 0.9), stroke: 0.5pt + luma(175), radius: 0.05)
  for i in range(0, 3) {
    for j in range(0, 2) {
      let x = -2.05 + i * 0.65
      let y = -0.65 + j * 0.75
      line((x, y), (x, y + 0.5), stroke: 1.1pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.45))
    }
  }
  content((-1.35, -0.85), text(size: 8pt)[铁磁体])
  // 右:向列相,无向棒沿同一轴
  rect((0.7, -1.1), (3.0, 0.9), stroke: 0.5pt + luma(175), radius: 0.05)
  for i in range(0, 3) {
    for j in range(0, 2) {
      let x = 1.15 + i * 0.65
      let y = -0.62 + j * 0.75
      let ang = 65deg
      line((x - 0.26 * calc.cos(ang), y - 0.26 * calc.sin(ang)), (x + 0.26 * calc.cos(ang), y + 0.26 * calc.sin(ang)), stroke: 1.8pt + rgb("#b04a2f"), line-cap: "round")
    }
  }
  content((1.85, -0.85), text(size: 8pt)[向列相液晶])
})

#let fig_5_2() = canvas({
  import draw: *
  // 坐标轴
  line((-2.7, -1.0), (2.8, -1.0), stroke: 0.5pt + luma(80), mark: (end: "stealth", scale: 0.45))
  line((-1.3, -1.15), (-1.3, 1.3), stroke: 0.5pt + luma(80), mark: (end: "stealth", scale: 0.45))
  content((2.55, -1.35), text(size: 8pt)[$lambda_i$])
  content((-1.05, 1.25), text(size: 8pt)[$cal(F)$])
  // 左:解析
  let pts = ((-2.4, 0.9), (-1.9, 0.3), (-1.55, -0.1), (-1.3, -0.35), (-1.05, -0.1), (-0.65, 0.35), (-0.1, 0.85))
  for k in range(0, pts.len() - 1) {
    line(pts.at(k), pts.at(k + 1), stroke: 0.9pt + rgb("#1f4e79"))
  }
  // 右:非解析(尖点分叉)
  let q = ((0.3, 0.9), (0.85, 0.35), (1.25, 0.0))
  for k in range(0, q.len() - 1) { line(q.at(k), q.at(k + 1), stroke: 0.9pt + rgb("#b04a2f")) }
  line((1.25, 0.0), (1.75, -0.35), stroke: 0.9pt + rgb("#b04a2f"))
  line((1.25, 0.0), (1.75, 0.55), stroke: 0.9pt + rgb("#b04a2f"))
  line((1.25, 0.0), (2.15, 0.85), stroke: 0.9pt + rgb("#b04a2f"))
  content((0.75, -0.75), text(size: 8pt)[解析])
  content((1.65, -0.75), text(size: 8pt)[非解析])
})

#let fig_5_3() = canvas({
  import draw: *
  line((-2.6, -1.0), (2.7, -1.0), stroke: 0.5pt + luma(80), mark: (end: "stealth", scale: 0.45))
  line((-2.2, -1.1), (-2.2, 1.25), stroke: 0.5pt + luma(80), mark: (end: "stealth", scale: 0.45))
  content((2.45, -1.35), text(size: 8pt)[$theta$])
  content((-1.95, 1.2), text(size: 8pt)[$E$])
  // 抛物线能带,由小 theta 的抛物线族组成
  for k in range(0, 4) {
    let y0 = -0.45 + k * 0.45
    let pts = ()
    for t in range(0, 25) {
      let x = -2.1 + t * 0.17
      let y = y0 + 0.15 * (x - 0.2) * (x - 0.2)
      pts.push((x, y))
    }
    for kk in range(0, pts.len() - 1) {
      line(pts.at(kk), pts.at(kk + 1), stroke: 0.55pt + rgb("#1f4e79"))
    }
  }
  line((-2.1, -0.1), (2.45, -0.1), stroke: 0.45pt + luma(140), dash: "dashed")
  content((-2.25, -0.25), text(size: 7pt)[$-mu$])
})

#let fig_6_1() = canvas({
  import draw: *
  // 框:破缺生成元 -> 序参量涨落 -> 物理 NG 模式
  rect((-2.8, 0.35), (-1.1, 1.1), stroke: 0.6pt + rgb("#1f4e79"), fill: rgb("#eef3f8"), radius: 0.05)
  content((-1.95, 0.72), text(size: 8pt)[破缺生成元])
  rect((-0.55, 0.35), (1.1, 1.1), stroke: 0.6pt + rgb("#1f4e79"), fill: rgb("#eef3f8"), radius: 0.05)
  content((0.28, 0.72), text(size: 8pt)[序参量涨落])
  rect((1.55, 0.35), (2.9, 1.1), stroke: 0.6pt + rgb("#1f4e79"), fill: rgb("#eef3f8"), radius: 0.05)
  content((2.22, 0.72), text(size: 8pt)[物理 NG 模式])
  line((-1.1, 0.72), (-0.55, 0.72), stroke: 0.7pt, mark: (end: "stealth", scale: 0.45))
  line((1.1, 0.72), (1.55, 0.72), stroke: 0.7pt, mark: (end: "stealth", scale: 0.45))
  // 多对一收缩
  line((-1.9, 0.25), (0.1, -0.5), stroke: 0.6pt + rgb("#b04a2f"))
  line((-1.3, 0.25), (0.1, -0.5), stroke: 0.6pt + rgb("#b04a2f"))
  line((0.1, 0.25), (0.1, -0.5), stroke: 0.6pt + rgb("#b04a2f"))
  content((0.15, -0.8), text(size: 8pt)[冗余/正则共轭导致数目减少])
})

#let fig_6_2() = canvas({
  import draw: *
  // 左:倾斜铁磁体
  rect((-2.6, -1.0), (-0.3, 0.9), stroke: 0.5pt + luma(175), radius: 0.05)
  for i in range(0, 3) {
    let x = -2.15 + i * 0.65
    line((x, -0.5), (x + 0.28, 0.35), stroke: 1.1pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.45))
  }
  content((-1.45, -0.8), text(size: 8pt)[倾斜铁磁体])
  // 右:反铁磁体,交错倾斜
  rect((0.55, -1.0), (2.9, 0.9), stroke: 0.5pt + luma(175), radius: 0.05)
  for i in range(0, 4) {
    let x = 1.0 + i * 0.5
    if calc.even(i) {
      line((x, 0.35), (x + 0.25, -0.4), stroke: 1.1pt + rgb("#b04a2f"), mark: (end: "stealth", scale: 0.45))
    } else {
      line((x, -0.45), (x + 0.25, 0.3), stroke: 1.1pt + rgb("#2f7a4f"), mark: (end: "stealth", scale: 0.45))
    }
  }
  content((1.75, -0.8), text(size: 8pt)[倾斜反铁磁体])
})

#let fig_7_1() = canvas({
  import draw: *
  circle((0, 0), radius: 1.15, stroke: 0.7pt + luma(100))
  line((-1.45, 0), (1.45, 0), stroke: 0.4pt + luma(150), mark: (end: "stealth", scale: 0.4))
  line((0, -1.45), (0, 1.45), stroke: 0.4pt + luma(150), mark: (end: "stealth", scale: 0.4))
  // 同心轨道
  for r in (0.25, 0.55, 0.85) {
    circle((0, 0), radius: r, stroke: 0.45pt + rgb("#1f4e79"), dash: "dashed")
  }
  // 箭头表示旋转
  line((1.15, 0.0), (0.9, 0.72), stroke: 0.8pt + rgb("#b04a2f"), mark: (end: "stealth", scale: 0.45))
  content((1.55, 0.45), text(size: 8pt)[$S O(2)$])
  content((-1.55, -0.2), text(size: 8pt)[各向同性稳定子])
})

#let fig_7_2() = canvas({
  import draw: *
  // 原点与曲线轨道
  line((-2.4, -0.9), (2.4, -0.9), stroke: 0.4pt + luma(120))
  circle((0, 0), radius: 0.08, fill: rgb("#111111"))
  content((0, 0.25), text(size: 8pt)[$x$])
  // 粗实线轨道
  line((-2.2, -0.5), (-1.2, 0.5), stroke: 1.0pt + rgb("#1f4e79"))
  line((-1.2, 0.5), (0.0, 0.9), stroke: 1.0pt + rgb("#1f4e79"))
  line((0.0, 0.9), (1.1, 0.25), stroke: 1.0pt + rgb("#1f4e79"))
  // 虚线其他轨道
  line((-2.0, -0.2), (-0.8, -0.6), stroke: 0.6pt + rgb("#b04a2f"), dash: "dashed")
  line((-0.8, -0.6), (0.5, -0.35), stroke: 0.6pt + rgb("#b04a2f"), dash: "dashed")
  circle((1.6, 0.4), radius: 0.06, fill: rgb("#1f4e79"))
  content((1.65, 0.6), text(size: 8pt)[$H_x$])
  content((-2.05, 0.75), text(size: 8pt)[$G$])
})

#let fig_9_1() = canvas({
  import draw: *
  // 简单质量谱柱状图
  line((-2.4, -1.0), (2.4, -1.0), stroke: 0.5pt + luma(80), mark: (end: "stealth", scale: 0.45))
  line((-2.0, -1.1), (-2.0, 1.2), stroke: 0.5pt + luma(80), mark: (end: "stealth", scale: 0.45))
  content((-1.8, 1.15), text(size: 8pt)[$m$])
  let bars = (( -1.5, 0.15, 0.15, "π"), (-0.8, 0.28, 0.28, "K"), (-0.1, 0.55, 0.55, "η"), (0.65, 0.78, 0.78, "ρ"), (1.4, 0.95, 0.95, "p"))
  for (x, h1, h2, lab) in bars {
    rect((x, -1.0), (x + 0.32, -1.0 + h1), fill: rgb("#1f4e79"), stroke: none)
    content((x + 0.16, -1.28), text(size: 7pt, lab))
  }
  content((1.7, 1.0), text(size: 7pt)[质量谱示意])
})

#let fig_9_2() = canvas({
  import draw: *
  // 考恩图:pi+ -> W+ -> 轻子
  line((-2.2, 0.2), (-0.8, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((-2.35, 0.35), text(size: 8pt)[$pi^+$])
  circle((-0.5, 0.2), radius: 0.08, fill: rgb("#1f4e79"))
  line((-0.5, 0.2), (0.4, 0.85), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  line((0.4, 0.85), (1.8, 0.85), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((1.95, 0.9), text(size: 8pt)[$e^+$])
  content((0.15, 1.05), text(size: 8pt)[$W^+$])
  line((0.4, 0.85), (1.0, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  line((1.0, 0.2), (1.9, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((2.0, 0.25), text(size: 8pt)[$nu_e$])
})

#let fig_9_3() = canvas({
  import draw: *
  // 球面与自旋矢量场
  circle((0, 0), radius: 1.2, stroke: 0.7pt + luma(120), fill: rgb("#eef3f8"))
  // 表面小矢量箭头
  for a in range(0, 12) {
    let ang = a * 30deg
    let x = 1.2 * calc.cos(ang)
    let y = 1.2 * calc.sin(ang)
    let tx = -calc.sin(ang)
    let ty = calc.cos(ang)
    line((x - 0.12 * tx, y - 0.12 * ty), (x + 0.12 * tx, y + 0.12 * ty), stroke: 0.7pt + rgb("#b04a2f"), mark: (end: "stealth", scale: 0.35))
  }
  line((0, 0), (0.55, 0.65), stroke: 1.1pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.5))
  content((0.72, 0.78), text(size: 8pt)[$bold(n)$])
  content((0.0, -1.6), text(size: 8pt)[$bold(n)$ 在时间中扫过的球面])
})

#let fig_10_1() = canvas({
  import draw: *
  line((-2.2, 0.2), (-1.0, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((-2.4, 0.35), text(size: 8pt)[$J^mu$])
  circle((-0.7, 0.2), radius: 0.08, fill: rgb("#1f4e79"))
  line((-0.7, 0.2), (0.3, 0.2), stroke: 0.8pt, dash: "dashed")
  line((0.3, 0.2), (1.6, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((1.75, 0.35), text(size: 8pt)[$|pi(bold(p)) chevron.r$])
  content((-0.2, 0.35), text(size: 7pt)[中间态])
})

#let fig_10_2() = canvas({
  import draw: *
  line((-2.2, 0.2), (-1.2, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((-2.4, 0.35), text(size: 8pt)[$J_a^mu$])
  circle((-0.9, 0.2), radius: 0.07, fill: rgb("#1f4e79"))
  circle((-0.1, 0.2), radius: 0.07, fill: rgb("#b04a2f"))
  line((-0.9, 0.2), (-0.1, 0.2), stroke: 0.7pt + rgb("#b04a2f"))
  line((-0.1, 0.2), (1.2, 0.75), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  line((-0.1, 0.2), (1.2, -0.35), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  line((1.2, 0.75), (2.1, 0.75), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  line((1.2, -0.35), (2.1, -0.35), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((1.75, 0.95), text(size: 7pt)[软])
  content((1.75, -0.6), text(size: 7pt)[软])
})

// ---------- 辅助:简单顶点与散射图 ----------
#let _vertex_diagram(labels: ()) = canvas({
  import draw: *
  circle((0,0), radius: 0.07, fill: black)
  let n = labels.len()
  for k in range(0, n) {
    let a = 90deg - k * 360deg / n
    let x2 = 0.9 * calc.cos(a)
    let y2 = 0.9 * calc.sin(a)
    line((0,0), (x2, y2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.45))
  }
})

#let feyn_2_15() = canvas({
  import draw: *
  // 三个顶点类别示意:标量立方、标量四次、费米子-标量
  circle((-2.0, 0.2), radius: 0.08, fill: black)
  line((-2.0, 0.2), (-2.5, 0.8), stroke: 0.7pt + rgb("#1f4e79"))
  line((-2.0, 0.2), (-1.5, 0.8), stroke: 0.7pt + rgb("#1f4e79"))
  line((-2.0, 0.2), (-2.0, -0.5), stroke: 0.7pt + rgb("#b04a2f"), dash: "dashed")
  content((-2.0, -0.8), text(size: 7pt)[$chi chi^2$, $chi pi^2$])
  circle((0, 0.2), radius: 0.08, fill: black)
  for p in ((-0.5, 0.7), (0.5, 0.7), (-0.5, -0.3), (0.5, -0.3)) {
    line((0,0.2), p, stroke: 0.7pt + rgb("#1f4e79"))
  }
  content((0.0, -0.7), text(size: 7pt)[$chi^4$])
  circle((2.0, 0.2), radius: 0.08, fill: black)
  line((1.3, 0.2), (2.0, 0.2), stroke: 0.8pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.45))
  line((2.0, 0.2), (2.7, 0.2), stroke: 0.8pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.45))
  line((2.0, 0.2), (2.0, 0.85), stroke: 0.7pt + rgb("#b04a2f"), dash: "dashed")
  content((2.0, -0.6), text(size: 7pt)[$chi overline(psi) psi$, $pi overline(psi) gamma^5 psi$])
})

#let feyn_2_16() = canvas({
  import draw: *
  let centers = ((-2.0, 0), (0, 0), (2.0, 0))
  for (cx, cy) in centers {
    // 四外线
    line((cx - 0.9, cy + 0.5), (cx - 0.2, cy + 0.1), stroke: 0.7pt)
    line((cx - 0.9, cy - 0.5), (cx - 0.2, cy - 0.1), stroke: 0.7pt)
    line((cx + 0.2, cy + 0.1), (cx + 0.9, cy + 0.5), stroke: 0.7pt)
    line((cx + 0.2, cy - 0.1), (cx + 0.9, cy - 0.5), stroke: 0.7pt)
    if cx == 0 {
      line((cx - 0.2, cy + 0.1), (cx + 0.2, cy - 0.1), stroke: 0.6pt + rgb("#b04a2f"))
      line((cx - 0.2, cy - 0.1), (cx + 0.2, cy + 0.1), stroke: 0.6pt + rgb("#b04a2f"))
    } else {
      line((cx - 0.2, cy + 0.1), (cx + 0.2, cy + 0.1), stroke: 0.6pt + rgb("#1f4e79"))
      line((cx - 0.2, cy - 0.1), (cx + 0.2, cy - 0.1), stroke: 0.6pt + rgb("#1f4e79"))
      line((cx, cy + 0.1), (cx, cy - 0.1), stroke: 0.5pt + rgb("#1f4e79"))
    }
  }
  content((-2.0, -0.95), text(size: 7pt)[$s,t,u$])
})

#let feyn_2_19() = canvas({
  import draw: *
  // 两图:接触项与交换项
  circle((-1.6, 0), radius: 0.07, fill: black)
  for p in ((-2.2,0.4), (-2.2,-0.4), (-1.0,0.4), (-1.0,-0.4)) { line((p), (-1.6 + if p.at(0) < -1.6 {0.35} else {-0.35}, 0), stroke: 0.7pt) }
  content((-1.6, -0.8), text(size: 7pt)[接触])
  circle((0.7, 0.35), radius: 0.06, fill: black)
  circle((1.7, 0.35), radius: 0.06, fill: black)
  line((0.1,0.8), (0.7,0.35), stroke: 0.7pt)
  line((0.1,-0.05), (0.7,0.35), stroke: 0.7pt)
  line((0.7,0.35), (1.7,0.35), stroke: 0.7pt + rgb("#1f4e79"))
  line((1.7,0.35), (2.3,0.8), stroke: 0.7pt)
  line((1.7,0.35), (2.3,-0.05), stroke: 0.7pt)
  content((1.2, -0.8), text(size: 7pt)[交换])
})

#let feyn_2_21() = canvas({
  import draw: *
  // 费米子线 + 两条NG外线
  line((-2.2, 0.3), (-0.6, 0.3), stroke: 0.9pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.5))
  line((-0.6, 0.3), (0.5, 0.3), stroke: 0.9pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.5))
  line((0.5, 0.3), (2.2, 0.3), stroke: 0.9pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.5))
  circle((-0.6, 0.3), radius: 0.06, fill: black)
  circle((0.5, 0.3), radius: 0.06, fill: black)
  line((-0.6, 0.3), (-1.2, 0.95), stroke: 0.7pt + rgb("#b04a2f"), dash: "dashed")
  line((0.5, 0.3), (1.1, 0.95), stroke: 0.7pt + rgb("#b04a2f"), dash: "dashed")
  content((-1.35, 1.15), text(size: 7pt)[$p_2$])
  content((1.3, 1.15), text(size: 7pt)[$p_4$])
})

#let feyn_2_28() = canvas({
  import draw: *
  // 三个顶点:chi chi chi, chi psi psi, chi pi pi
  circle((-2.0, 0.2), radius: 0.07, fill: black)
  line((-2.0,0.2), (-2.55,0.7), stroke: 0.7pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.4))
  line((-2.0,0.2), (-1.45,0.7), stroke: 0.7pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.4))
  line((-2.0,0.2), (-2.0,-0.45), stroke: 0.7pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.4))
  content((-2.0, -0.85), text(size: 7pt)[$chi^3$])
  circle((0.0, 0.2), radius: 0.07, fill: black)
  line((0.0,0.2), (0.65,0.2), stroke: 0.8pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.4))
  line((0.0,0.2), (-0.65,0.2), stroke: 0.8pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.4))
  line((0.0,0.2), (0.0,0.85), stroke: 0.7pt + rgb("#b04a2f"), dash: "dashed")
  content((0.0, -0.85), text(size: 7pt)[$chi overline(psi) psi$])
  circle((2.0, 0.2), radius: 0.07, fill: black)
  line((2.0,0.2), (1.4,0.2), stroke: 0.7pt + rgb("#1f4e79"))
  line((2.0,0.2), (2.6,0.2), stroke: 0.7pt + rgb("#1f4e79"))
  line((2.0,0.2), (2.0,0.85), stroke: 0.7pt + rgb("#b04a2f"), dash: "dashed")
  content((2.0, -0.85), text(size: 7pt)[$chi pi pi$])
})

#let feyn_10_4() = canvas({
  import draw: *
  // 流插入方块,后接交换图
  rect((-2.0, 0.05), (-1.7, 0.35), fill: black, stroke: none)
  line((-2.4, 0.2), (-2.0, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.4))
  line((-1.7, 0.2), (-0.8, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.4))
  circle((-0.6, 0.2), radius: 0.06, fill: black)
  circle((0.6, 0.2), radius: 0.06, fill: black)
  line((-0.6,0.2), (0.6,0.2), stroke: 0.8pt + rgb("#b04a2f"))
  line((-0.6,0.2), (-1.0,0.8), stroke: 0.7pt + rgb("#1f4e79"))
  line((0.6,0.2), (1.0,0.8), stroke: 0.7pt + rgb("#1f4e79"))
  line((-0.6,0.2), (-1.0,-0.4), stroke: 0.7pt + rgb("#1f4e79"))
  line((0.6,0.2), (1.0,-0.4), stroke: 0.7pt + rgb("#1f4e79"))
  content((0.0, -0.8), text(size: 7pt)[$R_(beta alpha)^mu$])
})

#let feyn_10_7() = canvas({
  import draw: *
  // 三次顶点插入流
  circle((-1.5, 0.2), radius: 0.06, fill: black)
  line((-2.2, 0.2), (-1.5, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.4))
  line((-1.5,0.2), (-0.7,0.8), stroke: 0.7pt + rgb("#1f4e79"))
  line((-1.5,0.2), (-0.7,-0.4), stroke: 0.7pt + rgb("#1f4e79"))
  rect((-0.68, 0.68), (-0.45, 0.92), fill: black, stroke: none)
  content((-1.6, -0.55), text(size: 7pt)[$chi pi$])
  line((-0.7,0.6), (0.8,0.2), stroke: 0.7pt + rgb("#b04a2f"))
  line((0.8,0.2), (1.6,0.7), stroke: 0.7pt)
  line((0.8,0.2), (1.6,-0.3), stroke: 0.7pt)
  circle((0.8,0.2), radius: 0.06, fill: black)
})

// ---------- 第12–14章与附录图 ----------
#let fig_12_1() = canvas({
  import draw: *
  circle((-1.8, 0.3), radius: 0.85, stroke: 0.7pt + rgb("#1f4e79"), fill: rgb("#eef3f8"))
  content((-1.8, 0.3), text(size: 8pt)[$cal(M)$])
  circle((1.8, 0.3), radius: 0.85, stroke: 0.7pt + rgb("#1f4e79"), fill: rgb("#f8efe8"))
  content((1.8, 0.3), text(size: 8pt)[$cal(M)$])
  circle((-1.95, 0.45), radius: 0.05, fill: rgb("#b04a2f"))
  circle((1.95, 0.45), radius: 0.05, fill: rgb("#b04a2f"))
  line((-1.3, 0.65), (1.3, 0.65), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((0, 0.95), text(size: 8pt)[$T_g$])
  content((-2.2, -0.9), text(size: 8pt)[$(psi^i)$])
  content((1.55, -0.9), text(size: 8pt)[$(psi'^i, x'^mu)$])
})

#let fig_12_2() = canvas({
  import draw: *
  rect((-2.6, -0.9), (0.6, 0.9), fill: rgb("#eef3f8"), stroke: 0.6pt + rgb("#1f4e79"))
  rect((0.6, -0.9), (2.6, 0.9), fill: rgb("#fafafa"), stroke: 0.6pt + luma(170))
  line((0.6, -0.9), (0.6, 0.9), stroke: 0.8pt + rgb("#b04a2f"))
  content((-1.0, 0.0), text(size: 8pt)[$Omega_(psi_0) times cal(M)$])
  content((1.6, 0.0), text(size: 8pt)[$cal(M) times cal(M)$])
})

#let fig_12_3() = canvas({
  import draw: *
  rect((-2.4, -0.9), (-0.2, 0.9), stroke: 0.6pt + rgb("#1f4e79"), fill: rgb("#eef3f8"), radius: 0.05)
  content((-1.3, 0.45), text(size: 8pt)[$H_0\/H_((psi_0,0))$])
  content((-1.3, -0.15), text(size: 7pt)[目标流形])
  rect((0.2, -0.9), (2.4, 0.9), stroke: 0.6pt + rgb("#1f4e79"), fill: rgb("#f8efe8"), radius: 0.05)
  content((1.3, 0.45), text(size: 8pt)[$cal(M)$])
  content((1.3, -0.15), text(size: 7pt)[时空])
  line((-0.2, 0.2), (0.2, 0.2), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((0, -0.6), text(size: 8pt)[$g$])
})

#let fig_13_1() = canvas({
  import draw: *
  // 左:向列相（棒与底部标签留出空隙）
  rect((-2.8, -1.2), (-0.2, 1.0), stroke: 0.5pt + luma(175), radius: 0.05)
  for i in range(0, 3) {
    for j in range(0, 2) {
      let x = -2.35 + i * 0.7
      let y = -0.42 + j * 0.8
      line((x - 0.17, y - 0.23), (x + 0.17, y + 0.23), stroke: 1.6pt + rgb("#1f4e79"), line-cap: "round")
    }
  }
  content((-1.5, -0.96), anchor: "center", text(size: 8pt)[向列相])
  // 右:近晶-A 层（层线与棒、标签均不接触）
  rect((0.5, -1.2), (3.0, 1.0), stroke: 0.5pt + luma(175), radius: 0.05)
  for j in range(0, 3) {
    let y = -0.5 + j * 0.55
    line((0.65, y), (2.85, y), stroke: 0.4pt + luma(185))
    for i in range(0, 3) {
      let x = 1.1 + i * 0.6
      line((x - 0.11, y - 0.14), (x + 0.11, y + 0.14), stroke: 1.3pt + rgb("#b04a2f"), line-cap: "round")
    }
  }
  content((1.75, -0.96), anchor: "center", text(size: 8pt)[近晶-A])
})

#let fig_13_2() = canvas({
  import draw: *
  let items = ("破缺生成元", "对称性冗余", "序参量涨落冗余", "次级序参量（有能隙）", "物理 NG 场")
  for (k, txt) in items.enumerate() {
    let y = 1.34 - k * 0.68
    if k == 0 or k == 4 {
      rect((-2.25, y - 0.21), (2.25, y + 0.21), stroke: 0.6pt + rgb("#1f4e79"), fill: rgb("#eef3f8"), radius: 0.05)
    } else {
      rect((-2.25, y - 0.21), (2.25, y + 0.21), stroke: 0.5pt + luma(150), radius: 0.05)
    }
    content((0, y), anchor: "center", text(size: 8pt, txt))
    if k > 0 { line((0, y + 0.46), (0, y + 0.24), stroke: 0.55pt + luma(100), mark: (end: "stealth", scale: 0.4)) }
  }
})

#let fig_13_3() = canvas({
  import draw: *
  line((-2.5, -1.25), (2.5, -1.25), stroke: 0.5pt + luma(80), mark: (end: "stealth", scale: 0.45))
  line((-1.9, -1.38), (-1.9, 1.0), stroke: 0.5pt + luma(80), mark: (end: "stealth", scale: 0.45))
  content((2.3, -1.52), anchor: "center", text(size: 8pt)[$z$])
  content((-1.65, 0.86), anchor: "center", text(size: 8pt)[$phi$])
  let pts = ()
  let pts2 = ()
  for t in range(0, 40) {
    let z = -1.9 + t * 0.1
    let y = -0.6 + 0.45 * z + 0.10 * z * z
    pts.push((z, y))
    let y2 = -0.6 + 0.45 * (z - 0.5) + 0.10 * (z - 0.5) * (z - 0.5)
    pts2.push((z, y2))
  }
  for k in range(0, pts.len() - 1) {
    line(pts.at(k), pts.at(k + 1), stroke: 0.9pt + rgb("#1f4e79"))
    line(pts2.at(k), pts2.at(k + 1), stroke: 0.8pt + rgb("#b04a2f"), dash: "dashed")
  }
  line((1.25, 0.09), (1.25, -0.23), stroke: 0.6pt + luma(70), mark: (end: "stealth", scale: 0.4))
  content((1.73, -0.12), anchor: "center", text(size: 8pt)[$pi(z)$])
})

#let fig_14_1() = canvas({
  import draw: *
  line((-2.6, 0), (2.6, 0), stroke: 0.5pt + luma(120))
  for i in range(0, 5) {
    let x = -2.0 + i * 1.0
    circle((x, 0), radius: 0.13, fill: rgb("#1f4e79"))
    if i < 4 {
      for k in range(0, 6) {
        line((x + 0.15 + k * 0.11, 0), (x + 0.15 + (k + 0.5) * 0.11, 0.14), stroke: 0.45pt + rgb("#b04a2f"))
        line((x + 0.15 + (k + 0.5) * 0.11, 0.14), (x + 0.15 + (k + 1) * 0.11, 0), stroke: 0.45pt + rgb("#b04a2f"))
      }
    }
  }
  content((0, -0.55), text(size: 8pt)[线性弹簧链])
})

#let fig_14_2() = canvas({
  import draw: *
  for i in range(0, 4) {
    for j in range(0, 3) {
      let x = -1.5 + i * 1.0
      let y = -0.8 + j * 0.8
      circle((x, y), radius: 0.11, fill: rgb("#1f4e79"))
      if i < 3 { line((x + 0.12, y), (x + 0.88, y), stroke: 0.45pt + rgb("#b04a2f")) }
      if j < 2 { line((x, y + 0.12), (x, y + 0.68), stroke: 0.45pt + rgb("#b04a2f")) }
    }
  }
  content((0, -1.25), text(size: 8pt)[二维弹簧网络])
})

#let fig_14_3() = canvas({
  import draw: *
  rect((-2.6, -0.9), (-0.4, 0.9), stroke: 0.6pt + rgb("#1f4e79"), fill: rgb("#eef3f8"))
  content((-1.5, 0.6), text(size: 8pt)[时空 $cal(M)$])
  content((-1.5, 0.15), text(size: 7pt)[$x^mu$])
  rect((0.4, -0.9), (2.6, 0.9), stroke: 0.6pt + rgb("#b04a2f"), fill: rgb("#f8efe8"))
  content((1.5, 0.6), text(size: 8pt)[体空间 $cal(M)$])
  content((1.5, 0.15), text(size: 7pt)[$X^i$])
  line((-0.4, 0.1), (0.4, 0.1), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((0, -0.55), text(size: 7pt)[$X^i(x)$])
})

#let fig_A_1() = canvas({
  import draw: *
  circle((0, 0), radius: 1.0, stroke: 0.8pt + rgb("#1f4e79"))
  line((-1.3, 0.0), (1.3, 0.0), stroke: 0.4pt + luma(150))
  line((0, -1.35), (0, 1.5), stroke: 0.4pt + luma(150))
  content((0, 1.65), text(size: 8pt)[$N$])
  content((0, -1.45), text(size: 8pt)[$S$])
  line((0, 1.0), (1.5, -0.5), stroke: 0.6pt + rgb("#b04a2f"), dash: "dashed")
  circle((0.55, 0.55), radius: 0.05, fill: rgb("#111111"))
  content((0.7, 0.65), text(size: 8pt)[$P$])
  line((-0.3, 0.0), (1.2, 0.0), stroke: 0.4pt + luma(120), mark: (end: "stealth", scale: 0.35))
  content((1.35, -0.2), text(size: 8pt)[$RR^n$])
})

#let fig_A_2() = canvas({
  import draw: *
  circle((-1.6, 0.0), radius: 0.8, stroke: 0.7pt + rgb("#1f4e79"), fill: rgb("#eef3f8"))
  content((-1.6, 0.0), text(size: 8pt)[$cal(M)$])
  circle((1.6, 0.0), radius: 0.8, stroke: 0.7pt + rgb("#b04a2f"), fill: rgb("#f8efe8"))
  content((1.6, 0.0), text(size: 8pt)[$cal(N)$])
  circle((-1.85, 0.2), radius: 0.06, fill: rgb("#111111"))
  content((-2.1, 0.42), text(size: 8pt)[$x$])
  circle((1.85, 0.2), radius: 0.06, fill: rgb("#111111"))
  content((2.05, 0.42), text(size: 8pt)[$f(x)$])
  line((-1.3, 0.3), (1.3, 0.3), stroke: 0.8pt, mark: (end: "stealth", scale: 0.5))
  content((0, 0.55), text(size: 8pt)[$f$])
})

#let fig_A_3() = canvas({
  import draw: *
  line((-1.8, 0), (1.8, 0), stroke: 0.4pt + luma(150), mark: (end: "stealth", scale: 0.4))
  line((0, -1.8), (0, 1.8), stroke: 0.4pt + luma(150), mark: (end: "stealth", scale: 0.4))
  circle((0, 0), radius: 1.2, stroke: 0.6pt + rgb("#b04a2f"), dash: "dashed")
  circle((1.2, 0.0), radius: 0.07, fill: rgb("#111111"))
  content((1.3, -0.25), text(size: 8pt)[$P_0$])
  let a = 45deg
  circle((1.2 * calc.cos(a), 1.2 * calc.sin(a)), radius: 0.07, fill: rgb("#1f4e79"))
  content((0.95, 1.05), text(size: 8pt)[$P$])
  line((1.2, 0.0), (0.85, 0.85), stroke: 0.7pt, mark: (end: "stealth", scale: 0.4))
})

#let fig_A_4() = canvas({
  import draw: *
  // 二维中嵌入的一维曲线
  line((-2.3, 0.2), (-1.3, -0.2), stroke: 0.8pt + luma(130))
  line((-1.3, -0.2), (-0.2, 0.35), stroke: 0.8pt + luma(130))
  line((-0.2, 0.35), (0.9, -0.15), stroke: 0.8pt + luma(130))
  line((0.9, -0.15), (2.2, 0.25), stroke: 0.8pt + luma(130))
  circle((-0.9, 0.05), radius: 0.06, fill: rgb("#111111"))
  circle((0.4, 0.12), radius: 0.06, fill: rgb("#b04a2f"))
  line((-0.9, 0.05), (-0.9, 0.65), stroke: 0.8pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.4))
  line((0.4, 0.12), (0.1, 0.78), stroke: 0.8pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.4))
  content((-1.05, -0.25), text(size: 8pt)[$P$])
  content((0.5, -0.2), text(size: 8pt)[$P'$])
  content((-0.25, 0.95), text(size: 7pt)[平直输运并投影])
})

#let fig_8_1() = canvas({
  import draw: *
  line((-2.2, -1.0), (2.6, -1.0), stroke: 0.5pt + luma(90), mark: (end: "stealth", scale: 0.45))
  line((-2.0, -1.2), (-2.0, 1.4), stroke: 0.5pt + luma(90), mark: (end: "stealth", scale: 0.45))
  content((2.35, -1.28), text(size: 8pt)[$u$])
  content((-1.75, 1.35), text(size: 8pt)[$v$])
  // 有向路径:从 (0,0) 沿折线到 (1.5,0.8)
  line((-1.2, -0.45), (-0.35, 0.35), stroke: 0.9pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.5))
  line((-0.35, 0.35), (0.55, 0.05), stroke: 0.9pt + rgb("#1f4e79"))
  line((0.55, 0.05), (1.35, 0.85), stroke: 0.9pt + rgb("#1f4e79"), mark: (end: "stealth", scale: 0.5))
  circle((-1.2, -0.45), radius: 0.05, fill: black)
  content((-1.35, -0.72), text(size: 8pt)[$0$])
  content((0.85, 0.45), text(size: 8pt)[参数空间])
})

#let fig_10_3() = canvas({
  import draw: *
  // 两个三粒子团块通过单传播子相连（因子化通道）；共 4+4 条外线
  let cL = (-1.3, 0.1)
  let cR = (1.3, 0.1)
  let rb = 0.65
  let ro = 1.42
  circle(cL, radius: rb, stroke: 0.7pt + rgb("#1f4e79"), fill: rgb("#eef3f8"))
  circle(cR, radius: rb, stroke: 0.7pt + rgb("#b04a2f"), fill: rgb("#f8efe8"))
  line((cL.at(0) + rb, cL.at(1)), (cR.at(0) - rb, cR.at(1)), stroke: 0.8pt + luma(80))
  let left-labs = ([$p_1$], [$p_2$], [$p_3$], [$p_4$])
  let right-labs = ([$p_5$], [$p_6$], [$p_7$], [$p_8$])
  for (k, a) in (125deg, 152deg, 208deg, 235deg).enumerate() {
    let u = (calc.cos(a), calc.sin(a))
    let q = (cL.at(0) + rb * u.at(0), cL.at(1) + rb * u.at(1))
    let p = (cL.at(0) + ro * u.at(0), cL.at(1) + ro * u.at(1))
    line(p, q, stroke: 0.65pt + luma(45))
    content((p.at(0) - 0.12, p.at(1)), text(size: 8pt, left-labs.at(k)), anchor: "east")
  }
  for (k, a) in (55deg, 28deg, -28deg, -55deg).enumerate() {
    let u = (calc.cos(a), calc.sin(a))
    let q = (cR.at(0) + rb * u.at(0), cR.at(1) + rb * u.at(1))
    let p = (cR.at(0) + ro * u.at(0), cR.at(1) + ro * u.at(1))
    line(p, q, stroke: 0.65pt + luma(45))
    content((p.at(0) + 0.12, p.at(1)), text(size: 8pt, right-labs.at(k)), anchor: "west")
  }
  content((0.0, -0.92), text(size: 8.4pt)[因子化通道 $I$])
})

#let fig_15_1() = canvas({
  import draw: *
  // 左:点缺陷(单极子)与包围球面 Σ2
  circle((-1.6, 0), radius: 0.9, stroke: 0.7pt + rgb("#1f4e79"), fill: rgb("#eef3f8"))
  circle((-1.6, 0), radius: 0.07, fill: rgb("#111111"))
  content((-1.45, 0.0), text(size: 7pt)[$Sigma_2$])
  content((-1.6, -1.15), text(size: 8pt)[点缺陷])
  // 右:线缺陷(涡旋)与包围圈 Σ1
  line((0.5, -0.8), (0.5, 0.9), stroke: 1.1pt + rgb("#b04a2f"))
  circle((0.5, 0.0), radius: 0.6, stroke: 0.7pt + rgb("#b04a2f"), dash: "dashed")
  content((1.35, 0.2), text(size: 7pt)[$Sigma_1$])
  content((0.5, -1.15), text(size: 8pt)[线缺陷])
})
