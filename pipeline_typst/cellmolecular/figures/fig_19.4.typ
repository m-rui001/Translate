// 图 19.4 DNA 复制必须发生在有丝分裂之前
#import "_kit.typ": *

#fig(850, 604, (u, P) => {
  let fs(n) = fpt(n, u) * 0.3118
  txt(P(425, 42), "复制必须先于有丝分裂", size: fs(54), weight: "bold")
  // 细胞周期大圆
  let cx = 400; let cy = 390; let r = 225
  circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 2.5pt))
  txt(P(400, 565), "间期", size: fs(54), weight: "bold")
  // 顶部 M 期扇区（楔形）
  let a0 = -62; let a1 = 10
  let r0 = r; let r1 = r + 52
  let pts = ()
  for k in range(9) {
    let a = (a0 + (a1 - a0) * k / 8) * 1deg
    pts.push((cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)))
  }
  for k in range(9) {
    let a = (a1 + (a0 - a1) * k / 8) * 1deg
    pts.push((cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)))
  }
  poly(pts.map(t => P(t.at(0), t.at(1))), close: true, fill: white, color: black, lw: 2pt)
  // 扇区分隔
  for k in range(1, 4) {
    let a = (a0 + (a1 - a0) * k / 4) * 1deg
    seg(P(cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)), P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)), lw: 2pt, color: black)
  }
  // 标签 p m a t
  let labs = ("p", "m", "a", "t")
  for k in range(4) {
    let am = (a0 + (a1 - a0) * (k + 0.5) / 4) * 1deg
    let x = cx + (r0 + 28) * calc.cos(am)
    let y = cy + (r0 + 28) * calc.sin(am)
    txt(P(x, y), labs.at(k), size: fs(60), weight: "bold")
  }
  // M 与 C 大标签（在扇区下方）
  txt(P(430, 280), "M", size: fs(72), weight: "bold")
  // 括号
  poly((P(445, 292), P(468, 300), P(500, 280), P(530, 270), P(548, 258)), lw: 3pt, color: black)
  txt(P(570, 315), "C", size: fs(72), weight: "bold")
  // 斜黑线（复制必须在此之前）
  seg(P(465, 70), P(535, 290), lw: 4pt, color: black)
  // 弯曲箭头从左侧到斜线处
  bez((P(330, 330), P(320, 300), P(345, 260), P(380, 225)), lw: 4pt, color: black)
  arrow(P(378, 228), P(390, 213), lw: 4pt, color: black, head: 14)
  // 左侧说明
  txtl(P(200, 340), ("复制必须", "发生在此之前", "观点"), size: fs(48), lh: 1.05, weight: "bold")
})
