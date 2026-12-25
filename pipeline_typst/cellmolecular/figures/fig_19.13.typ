// 图 19.13 细胞周期检验点（G1、G2、M 与 G0）
#import "_kit.typ": *

// 厚环形箭头
#let ring_arrow(P, cx, cy, r, a0, a1, w, col, headw) = {
  let n = 40
  let outer = ()
  let inner = ()
  for k in range(n + 1) {
    let a = (a0 + (a1 - a0) * k / n) * 1deg
    outer.push((cx + (r + w / 2) * calc.cos(a), cy + (r + w / 2) * calc.sin(a)))
    inner.push((cx + (r - w / 2) * calc.cos(a), cy + (r - w / 2) * calc.sin(a)))
  }
  // 将所有点合并
  let q = ()
  for pt in outer { q.push(P(pt.at(0), pt.at(1))) }
  for i in range(inner.len()) {
    let pt = inner.at(inner.len() - 1 - i)
    q.push(P(pt.at(0), pt.at(1)))
  }
  poly(q, close: true, fill: col, color: rgb(80, 110, 140), lw: 2pt)
  // 箭头头部（在 a1 端）
  let a = a1 * 1deg
  let dir = if a1 > a0 { 1 } else { -1 }
  let tang = a + dir * 90deg
  let bx = cx + r * calc.cos(a)
  let by = cy + r * calc.sin(a)
  let tipx = bx + dir * 40 * calc.cos(a + 90deg)
  let tipy = by + dir * 40 * calc.sin(a + 90deg)
  let nx = calc.cos(a); let ny = calc.sin(a)
  poly((P(tipx, tipy), P(bx + nx * headw, by + ny * headw), P(bx - nx * headw, by - ny * headw)), close: true, fill: col, color: rgb(80, 110, 140), lw: 2pt)
}

#fig(768, 735, (u, P) => {
  let fs(n) = fpt(n, u) * 0.3963
  let blue = rgb(150, 195, 245)
  let mag = rgb(235, 20, 220)
  // 右侧黑色竖条
  rect(P(742, 0), P(768, 735), fill: black, color: black, lw: 0.1pt)
  txt(P(360, 45), "细胞周期", size: fs(56), weight: "bold")
  txt(P(590, 45), "检查点", size: fs(56), weight: "bold", fill: mag)
  let cx = 390; let cy = 395; let r = 220; let w = 62
  // 四段环形箭头（顺时针）
  ring_arrow(P, cx, cy, r, 195, 330, w, blue, 45)
  ring_arrow(P, cx, cy, r, 340, 460, w, blue, 45)
  ring_arrow(P, cx, cy, r, 470, 590, w, blue, 45)
  ring_arrow(P, cx, cy, r, 600, 730, w, blue, 45)
  // 标签 M, G1, S, G2
  txt(P(330, 175), "M", size: fs(50), weight: "bold")
  txt(P(365, 185), "C", size: fs(50), weight: "bold")
  txt(P(315, 225), "M", size: fs(50), weight: "bold")
  txt(P(448, 470), "G₁", size: fs(48), weight: "bold")
  txt(P(210, 640), "S", size: fs(50), weight: "bold")
  txt(P(140, 445), "G₂", size: fs(50), weight: "bold")
  // 粉色对勾
  let check(x, y) = {
    poly((P(x, y), P(x + 12, y + 16), P(x + 34, y - 22)), lw: 6pt, color: mag)
  }
  check(320, 255)
  check(470, 490)
  check(165, 470)
  // 检验点黑线
  seg(P(8, 380), P(130, 470), lw: 9pt, color: black)
  seg(P(510, 490), P(650, 512), lw: 9pt, color: black)
  // 有丝分裂出口检查点（顶部的 M C 竖线 + 弯箭头到两个细胞）
  seg(P(430, 130), P(430, 200), lw: 8pt, color: rgb(160, 160, 160))
  bez((P(445, 160), P(500, 150), P(560, 130), P(600, 110)), lw: 3pt, color: black)
  arrow(P(590, 115), P(610, 102), lw: 3pt, color: black, head: 12)
  // 两个小细胞（紫色核）
  circ(P(720, 95), 14, fill: white, stroke: (paint: black, thickness: 2pt))
  circ(P(720, 95), 7, fill: rgb(120, 60, 150))
  circ(P(720, 140), 14, fill: white, stroke: (paint: black, thickness: 2pt))
  circ(P(720, 140), 7, fill: rgb(120, 60, 150))
  // G0 分支
  bez((P(570, 350), P(650, 340), P(700, 380), P(730, 450)), lw: 3pt, color: black)
  arrow(P(722, 425), P(732, 455), lw: 3pt, color: black, head: 12)
  bez((P(730, 500), P(710, 560), P(650, 590), P(590, 560)), lw: 3pt, color: black)
  arrow(P(605, 570), P(585, 555), lw: 3pt, color: black, head: 12)
  txt(P(740, 440), "G₀", size: fs(50), weight: "bold")
})
