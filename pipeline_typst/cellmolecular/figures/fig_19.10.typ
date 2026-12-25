// 图 19.10 成熟促进因子 MPF 是一种蛋白激酶（双亚基）
#import "_kit.typ": *

// 蛋白团（黑色轮廓，多叶）
#let blob(P, cx, cy, r) = {
  let pts = ()
  for k in range(13) {
    let a = (k * 27.7) * 1deg
    let rr = r * (0.78 + 0.22 * calc.sin(k * 1.7))
    pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  // 平滑闭合曲线用折线近似
  poly(pts.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: black, lw: 5pt)
  // 内部曲线
  let q = ()
  for k in range(11) {
    let a = (k * 33) * 1deg
    q.push(P(cx + r * 0.45 * calc.cos(a), cy + r * 0.5 * calc.sin(a)))
  }
  poly(q, lw: 4pt, color: black)
  let q2 = ((cx - r * 0.45, cy - r * 0.25), (cx - r * 0.1, cy - r * 0.45), (cx + r * 0.35, cy - r * 0.3))
  poly(q2.map(t => P(t.at(0), t.at(1))), lw: 4pt, color: black)
}

#fig(1219, 780, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4616
  let blu = rgb(20, 40, 220)
  let red = rgb(220, 20, 20)
  // 顶部文字
  txt(P(350, 78), "成熟促进因子", size: fs(52), weight: "bold", fill: blu, style: "italic")
  txt(P(885, 78), "（MPF）可能", size: fs(52), weight: "bold")
  txt(P(610, 150), "从减数分裂青蛙卵中纯化...", size: fs(52), weight: "bold")
  txt(P(280, 220), "MPF", size: fs(56), weight: "bold", fill: blu)
  txt(P(480, 220), "是一个", size: fs(56), weight: "bold")
  txt(P(650, 220), "蛋白激酶", size: fs(56), weight: "bold", fill: blu, style: "italic")
  // 左蛋白（未磷酸化）
  blob(P, 185, 355, 88)
  txt(P(370, 355), "+", size: fs(60), weight: "bold")
  txt(P(485, 355), "ATP", size: fs(60), weight: "bold", fill: red)
  // 反应箭头
  arrow(P(560, 345), P(880, 345), lw: 4pt, color: black, head: 16)
  // ADP 弧箭头
  bez((P(660, 340), P(690, 285), P(745, 270), P(790, 290)), lw: 4pt, color: black)
  arrow(P(775, 282), P(795, 292), lw: 4pt, color: black, head: 14)
  txt(P(745, 255), "ADP", size: fs(54), weight: "bold")
  // 右蛋白（磷酸化）
  blob(P, 1030, 355, 88)
  // P 标记（橙色）
  txt(P(1075, 430), "P", size: fs(52), weight: "bold", fill: rgb(240, 110, 20))
  seg(P(1065, 390), P(1072, 415), lw: 4pt, color: rgb(240, 110, 20))
  // 下方标签
  txtl(P(185, 475), ("未磷酸化", "（无活性）蛋白质"), size: fs(48), lh: 1.05, weight: "bold")
  txtl(P(1030, 475), ("磷酸化", "（活性）蛋白质"), size: fs(48), lh: 1.05, weight: "bold")
  // 中间 MPF 双亚基
  txt(P(720, 480), "MPF", size: fs(52), weight: "bold", fill: blu)
  // 两个五边形/箭头形状
  poly((P(640, 500), P(735, 500), P(760, 525), P(735, 555), P(640, 555)), close: true, fill: rgb(120, 170, 220), color: black, lw: 2pt)
  poly((P(760, 500), P(805, 500), P(835, 520), P(815, 545), P(760, 555)), close: true, fill: rgb(60, 110, 190), color: black, lw: 2pt)
  // 指向两个亚基的引线
  seg(P(640, 560), P(600, 600), lw: 4pt, color: black)
  seg(P(790, 560), P(815, 600), lw: 4pt, color: black)
  txtl(P(560, 605), ("调节性", "亚基"), size: fs(46), lh: 1.02, weight: "bold", fill: rgb(70, 130, 200))
  txtl(P(820, 605), ("激酶", "亚基"), size: fs(46), lh: 1.02, weight: "bold", fill: rgb(40, 70, 140))
  txt(P(640, 745), "MPF = 2 个亚基", size: fs(50), weight: "bold")
})
