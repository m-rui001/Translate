// =====================================================================
// 图 8.5 —— 商图（收缩图）示意（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig8.5.png（935×417 px）
//
// 内容：上行为 $cal(G)=cal(G)_1$、消去顶点 1 后的 $cal(G)_2$ 以及消去
// 顶点 2 后的 $cal(G)_3$；红色虚线是填充边（$cal(G)_2$ 中的 2–3）。
// 下行给出两步消去后的商图 $cal(G)^((2))$ 与 $cal(G)^((3))$：圆代表
// snode（原顶点或已消去顶点构成的超节点），方形（矩形）代表 enode。
// 左下图的方形 1 是消去顶点 1 后得到的超节点；右下图矩形 “1, 2”
// 是合并超节点，圆圈 “3, 4” 是进一步收缩得到的超节点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 935
#let H = 417
#let u = 17 / W
#set page(width: 17cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")
#let red = rgb("#D6271E")
#let es = 1.2pt + ink
#let fill-st = (paint: red, thickness: 1.2pt, dash: (5pt, 3pt))

// 圆形顶点绘制
#let vnode(x, y, r, lab, fs: 16pt) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: es)
  draw.content(P(x, y), anchor: "center", text(size: fs, fill: ink, font: "Times New Roman", lab))
}

#let edge(a, b, r1, r2, st: es) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let pa = (a.at(0) + dx / d * r1, a.at(1) + dy / d * r1)
  let pb = (b.at(0) - dx / d * r2, b.at(1) - dy / d * r2)
  draw.line(P(..pa), P(..pb), stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上行左：G = G1 ----------
  let p1 = ("2": (46, 42), "4": (158, 42), "5": (270, 98), "1": (46, 154), "3": (158, 154))
  for (a, b) in (("2", "4"), ("4", "5"), ("2", "1"), ("1", "3"), ("4", "3"), ("3", "5")) {
    edge(p1.at(a), p1.at(b), 26, 26)
  }
  for (k, p) in p1 { vnode(p.at(0), p.at(1), 26, str(k)) }

  // ---------- 上行中：G2（消去 1） ----------
  let p2 = ("2": (410, 42), "4": (524, 42), "5": (636, 98), "3": (524, 154))
  for (a, b) in (("2", "4"), ("4", "5"), ("4", "3"), ("3", "5")) {
    edge(p2.at(a), p2.at(b), 26, 26)
  }
  edge(p2.at("2"), p2.at("3"), 26, 26, st: fill-st) // 填充边 2–3
  for (k, p) in p2 { vnode(p.at(0), p.at(1), 26, str(k)) }

  // ---------- 上行右：G3（消去 2） ----------
  let p3 = ("4": (776, 42), "5": (888, 98), "3": (776, 154))
  for (a, b) in (("4", "5"), ("4", "3"), ("3", "5")) {
    edge(p3.at(a), p3.at(b), 26, 26)
  }
  for (k, p) in p3 { vnode(p.at(0), p.at(1), 26, str(k)) }

  // ---------- 下行左：G^(2) ----------
  let p4c = ("2": (124, 256), "4": (238, 256), "5": (350, 312), "3": (238, 370))
  // 方形超节点 1（snode 的 enode 表示）
  let sq1 = (124, 370)
  let sq = 72 // 方形边长（像素）
  // 边：先画到方形中心的连线，随后方形用白色填充遮住内部
  for (a, b) in (("2", "4"), ("4", "3"), ("3", "5"), ("4", "5"), ("2", sq1), (sq1, "3")) {
    let pa = if type(a) == str { p4c.at(a) } else { a }
    let pb = if type(b) == str { p4c.at(b) } else { b }
    draw.line(P(..pa), P(..pb), stroke: es)
  }
  // 再画白色方形与圆形节点覆盖连线端点
  draw.rect(P(124 - sq / 2, 370 - sq / 2), P(124 + sq / 2, 370 + sq / 2), fill: white, stroke: es)
  draw.content(P(124, 370), anchor: "center", text(size: 16pt, fill: ink, font: "Times New Roman")[1])
  for (k, p) in p4c {
    draw.circle(P(..p), radius: 26 * u, fill: white, stroke: es)
    draw.content(P(..p), anchor: "center", text(size: 16pt, fill: ink, font: "Times New Roman")[#k])
  }

  // ---------- 下行右：G^(3) ----------
  // 矩形超节点 “1, 2”：中心 (521, 352)，宽 82、高 100
  let rect-c = (521, 352)
  let c34 = (682, 352)
  let c5 = (816, 352)
  draw.line(P(..rect-c), P(..c34), stroke: es)
  draw.line(P(..c34), P(..c5), stroke: es)
  draw.rect(P(521 - 41, 352 - 50), P(521 + 41, 352 + 50), fill: white, stroke: es)
  draw.content(P(521, 352), anchor: "center", text(size: 16pt, fill: ink, font: "Times New Roman")[1, 2])
  draw.circle(P(..c34), radius: 38 * u, fill: white, stroke: es)
  draw.content(P(..c34), anchor: "center", text(size: 16pt, fill: ink, font: "Times New Roman")[3, 4])
  draw.circle(P(..c5), radius: 24 * u, fill: white, stroke: es)
  draw.content(P(..c5), anchor: "center", text(size: 16pt, fill: ink, font: "Times New Roman")[5])
})
