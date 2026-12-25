// =====================================================================
// 图 4.21 —— 应力集中是裂纹最容易产生的区域（台阶处层间残余应力）
// 原图：figures/fig4.21.jpg（677×353）
// 结构：两幅橄榄色台阶块：左：尖锐直角台阶，红色层间线在转角处
//       急剧折转（应力集中/裂纹源）；右：顶部为平缓圆弧过渡的台阶，
//       红色层间线顺势弯曲（应力较小）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 353
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let face1 = rgb("#8a8a6a")
#let face2 = rgb("#a4a480")
#let topc = rgb("#c8c8a8")
#let sidec = rgb("#6e6e52")
#let edge = rgb("#5a5a3a")
#let red = rgb("#b83a2a")

// 台阶块：kind=0 尖直角，kind=1 圆弧过渡
#let block(cx, kind: 0) = {
  let xL = cx
  let xM = cx + 148
  let xR = cx + 248
  let yTop = 40
  let yStep = 132
  let yBot = 310
  let dz = 26   // 轴测深度（顶面向右上偏移）
  let offx = 28

  // ---------- 顶面 ----------
  // 左高台顶面
  pl(((xL, yTop), (xM, yTop), (xM + offx, yTop - dz), (xL + offx, yTop - dz)), close: true, fill: topc, stroke: 0.6pt + edge)
  // 右低台顶面
  let rTop = if kind == 0 { yStep } else { yStep }
  if kind == 0 {
    // 尖角：右台面从 xM 垂直落下一段，再接水平
    pl(((xM, yStep), (xR, yStep), (xR + offx, yStep - dz), (xM + offx, yStep - dz)), close: true, fill: topc, stroke: 0.6pt + edge)
  } else {
    // 圆弧过渡：从高台经圆滑曲面降到低台
    let pts = (
      (xM, yTop), (xM + 6, yTop + 8), (xM + 16, yTop + 26), (xM + 28, yTop + 44),
      (xM + 42, yTop + 62), (xM + 58, yTop + 74), (xM + 76, yTop + 78), (xR, yStep),
    )
    let pts2 = ()
    for p in pts {
      pts2.push((p.at(0) + offx, p.at(1) - dz))
    }
    pl(((xM, yTop), (xM + offx, yTop - dz)) + pts2.slice(1) + pts.slice(1).rev(), close: true, fill: topc, stroke: 0.6pt + edge)
  }

  // ---------- 正立面：分层着色 + 红色层间线 ----------
  let n = 7
  let dy = (yBot - yStep) / n
  // 先填整体立面（左侧高块 + 右侧低块）
  pl(((xL, yTop), (xM, yTop), (xM, yStep), (xR, yStep), (xR, yBot), (xL, yBot)), close: true, fill: face1, stroke: 0.7pt + edge)
  // 右侧低块立面（较亮）
  pl(((xM, yStep), (xR, yStep), (xR, yBot), (xM, yBot)), close: true, fill: face2, stroke: 0.6pt + edge)
  // 分层（水平红线上边界，仅低块部分）
  for i in range(1, 9) {
    let y = yStep + i * dy
    if y < yBot {
      // 低块上的水平层线
      ln((xM, y), (xR, y), stroke: st(red, 2.0pt))
    }
  }
  // 高块上的水平层线（与低块层线错位，被台阶截断）
  for i in range(1, 6) {
    let y = yTop + 24 + i * 24
    if y < yStep {
      ln((xL, y), (xM, y), stroke: st(red, 2.0pt))
    }
  }
  // 尖角/圆角处的转折线
  if kind == 0 {
    ln((xM, yStep - 22), (xM, yStep), stroke: st(red, 2.2pt))
    ln((xM, yStep), (xM + 38, yStep), stroke: st(red, 2.2pt))
  } else {
    let pts = ()
    for i in range(0, 9) {
      let t = i / 8
      let px = xM + t * 76
      let py = yTop + 12 + 62 * t * t * (3 - 2 * t)
      pts.push((px, py))
    }
    pl(pts, stroke: st(red, 2.2pt))
    pl(pts.map(p => (p.at(0), p.at(1) + 24)), stroke: st(red, 2.0pt))
  }
  // 底部红线
  ln((xL, yBot), (xR, yBot), stroke: st(red, 2.2pt))

  // ---------- 侧面（右侧，深色） ----------
  pl(((xR, yStep), (xR + offx, yStep - dz), (xR + offx, yBot - dz), (xR, yBot)), close: true, fill: sidec, stroke: 0.6pt + edge)
  // ---------- 左侧面（高台左侧） ----------
  pl(((xL, yTop), (xL + offx, yTop - dz), (xL + offx, yBot - dz), (xL, yBot)), close: true, fill: sidec, stroke: 0.6pt + edge)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  block(40, kind: 0)
  block(360, kind: 1)
})
