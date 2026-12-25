// 图 11.5  两种拓扑的 100 节点网络图（原图 1358×494）
// 语义：左右两幅由 100 个带编号节点组成的网络（浅青边 + 粉红节点），
//       左图为均匀矩形分布，右图为左侧密集、向右侧收束的三角形分布，无坐标轴与图例。
#import "_kit.typ": *

#fig(1358, 494, wcm: 14.0, h => {
  let (P, rect, circle, ln, txt) = (h.P, h.rect, h.circle, h.ln, h.txt)
  rect(0, 0, 1358, 494, fill: white)
  let edgec = rgb("#9cc7c3")
  let nodec = rgb("#f0b6b2")
  let edged = rgb("#555555")

  // 确定性伪随机（手写线性同余，仅用于排布节点与连边）
  let rnd(state) = {
    let s = calc.rem(state * 1103515245 + 12345, 2147483648)
    if s < 0 { s = -s }
    (s, s / 2147483648.0)
  }
  // 左图：矩形区域内均匀铺开 0–99 号节点
  let posL = ()
  let s = 7
  for i in range(0, 100) {
    let (ns, u1) = rnd(s)
    let (ns2, u2) = rnd(ns)
    s = ns2
    posL.push((44 + u1 * 590, 26 + u2 * 438))
  }
  // 边：每节点连 2 条（确定性）
  for i in range(0, 100) {
    let (ns3, u3) = rnd(s + i * 37 + 11)
    let (ns4, u4) = rnd(ns3 + 19)
    for k in range(0, 2) {
      let j = calc.rem(int(u3 * 10000) + k * 17 + i * 7, 100)
      ln(posL.at(i), posL.at(j), stroke: st(edgec, 0.5pt))
    }
  }
  for i in range(0, 100) {
    let p = posL.at(i)
    circle(p.at(0), p.at(1), 12, fill: nodec, stroke: st(edged, 0.9pt))
    txt(p.at(0), p.at(1), str(i), size: 4.6pt, fill: rgb("#111111"), font: "Arial")
  }

  // 右图：左侧密集、向右收束的三角形
  let posR = ()
  let s2 = 13
  for i in range(0, 100) {
    let (ns, u1) = rnd(s2)
    let (ns2, u2) = rnd(ns)
    s2 = ns2
    let t = u1 // 0 左 → 1 右
    let x = 720 + 600 * (1 - (1 - t) * (1 - t))
    let span = 420 * (1 - t * 0.9)
    let y = 244 + (u2 - 0.5) * span
    posR.push((x, y))
  }
  for i in range(0, 100) {
    let (ns3, u3) = rnd(s2 + i * 41 + 3)
    for k in range(0, 2) {
      let j = calc.rem(int(u3 * 10000) + k * 23 + i * 5, 100)
      ln(posR.at(i), posR.at(j), stroke: st(rgb("#a9cfcb"), 0.5pt))
    }
  }
  for i in range(0, 100) {
    let p = posR.at(i)
    circle(p.at(0), p.at(1), 12, fill: nodec, stroke: st(edged, 0.9pt))
    txt(p.at(0), p.at(1), str(i), size: 4.6pt, fill: rgb("#111111"), font: "Arial")
  }
})
