#import "../_vec_common.typ": *
// 马尔可夫链转移图：A、C、G、T 四个状态（紫圆节点，蓝色有向边及转移概率）
#fig(761, 652, 11.5 / 761, P => {
  draw.rect(P(0, 0), P(761, 652), fill: rgb("#4a6741"), stroke: none)
  let purple = rgb("#7b1fa2")
  let blue = rgb("#1565ff")
  let node(x, y, s) = {
    draw.circle(P(x, y), radius: 40pt, fill: purple, stroke: none)
    t(P, x, y - 2, s, size: 15pt, anchor: "center", fill: white)
  }
  // 节点位置（A 左中，C 上，G 右上，T 下）
  let G = (220, 370)
  let C = (620, 120)
  let A = (900, 400)
  let T = (620, 590)
  // 自环与弧形边（用贝塞尔近似）
  let edge(p0, p1, bendx, bendy, label, lx, ly) = {
    let mx = (p0.at(0) + p1.at(0)) / 2 + bendx
    let my = (p0.at(1) + p1.at(1)) / 2 + bendy
    // 二次贝塞尔采样 24 点
    let pts = ()
    for i in range(25) {
      let q = i / 24
      let x = (1 - q) * (1 - q) * p0.at(0) + 2 * (1 - q) * q * mx + q * q * p1.at(0)
      let y = (1 - q) * (1 - q) * p0.at(1) + 2 * (1 - q) * q * my + q * q * p1.at(1)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: blue, thickness: 2.2pt))
    t(P, lx, ly, label, size: 12pt, anchor: "center")
  }
  // G → C（0.2）、G → A（0.1）、G → T（0.8）
  edge(G, C, -40, -40, [0.2], 360, 210)
  edge(G, A, -30, 50, [0.1], 500, 350)
  edge(G, T, 60, 40, [0.8], 330, 530)
  // C → G、C → A（0.1）、C → T（0.1）
  edge(C, A, 60, 60, [0.1], 760, 250)
  edge(C, T, -30, 20, [0.1], 720, 330)
  // A → G、A → C、A → T
  edge(A, G, 20, 60, [0.1], 700, 450)
  edge(A, C, 60, 10, [0.3], 860, 360)
  edge(A, T, 60, 60, [0.1], 800, 530)
  // T → G（0.5）、T → A（0.3）
  edge(T, G, -40, 40, [0.5], 430, 520)
  edge(T, A, 40, 50, [0.3], 780, 610)
  // 节点
  node(G.at(0), G.at(1), [G])
  node(C.at(0), C.at(1), [C])
  node(A.at(0), A.at(1), [A])
  node(T.at(0), T.at(1), [T])
  // 自环（小椭圆 + 数值）
  draw.circle(P(140, 350), radius: 16pt, fill: none, stroke: (paint: blue, thickness: 2.2pt))
  t(P, 70, 372, [0.2], size: 12pt)
  draw.circle(P(570, 75), radius: 16pt, fill: none, stroke: (paint: blue, thickness: 2.2pt))
  t(P, 560, 125, [0.2], size: 12pt)
})
