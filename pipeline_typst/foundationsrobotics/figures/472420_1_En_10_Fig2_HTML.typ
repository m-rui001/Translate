// 图 10.2  相邻坐标系之间的 Denavit–Hartenberg 参数约定
// 原图 1181×858
#import "_kit.typ": *
#fig(1181, 858, wcm: 13, h => {
  let (P, txt, ln, pl, arr, arc, lines) = (h.P, h.txt, h.ln, h.pl, h.arr, h.arc, h.lines)
  let blk = rgb("#1a1a1a")
  let gry = rgb("#9a9a9a")
  let navy = rgb("#26268c")
  let dash = (dash: "dashed",)
  // 参考虚线
  ln((205, 690), (205, 170), stroke: st(blk, 1.3pt, dash: "dashed"))
  ln((205, 690), (900, 690), stroke: st(blk, 1.3pt, dash: "dashed"))
  ln((205, 170), (920, 170), stroke: st(blk, 1.3pt, dash: "dashed"))
  // 虚线上的双斜线断开记号
  let brk(x, y, s) = {
    ln((x - 10 * s, y + 14 * s), (x + 10 * s, y - 14 * s), stroke: st(blk, 1.3pt))
    ln((x + 2 * s, y + 14 * s), (x + 22 * s, y - 14 * s), stroke: st(blk, 1.3pt))
  }
  brk(640, 690, 1.0)
  brk(640, 170, 1.0)
  // 竖直轴上的斜线记号
  let hashes(x, y, n) = {
    for i in range(0, n) {
      let yy = y - i * 22
      ln((x - 12, yy + 9), (x + 16, yy - 9), stroke: st(blk, 1.2pt))
      ln((x - 12, yy + 21), (x + 16, yy + 3), stroke: st(blk, 1.2pt))
    }
  }
  hashes(205, 104, 1)
  hashes(205, 396, 1)
  hashes(920, 120, 1)
  // 灰色坐标轴 X_i, Y_i, Z_i
  arr((205, 690), (205, 500), col: gry, t: 1.8pt, scale: 0.5)
  arr((205, 690), (345, 800), col: gry, t: 1.8pt, scale: 0.5)
  arr((205, 690), (370, 635), col: gry, t: 1.8pt, scale: 0.5)
  txt(248, 714, [$Y_i$], size: 13pt)
  txt(248, 808, [$X_i$], size: 13pt)
  txt(120, 562, [$Z_i$], size: 13pt)
  // 深蓝色公法线向量 a_i
  arr((205, 690), (920, 185), col: navy, t: 3.2pt, scale: 0.42)
  txt(495, 440, [$bold(a)_i$], size: 13pt)
  // 灰色坐标轴 X_{i+1}, Y_{i+1}, Z_{i+1}
  arr((920, 185), (1110, 172), col: gry, t: 1.8pt, scale: 0.5)
  arr((920, 185), (792, 318), col: gry, t: 1.8pt, scale: 0.5)
  arr((920, 185), (972, 362), col: gry, t: 1.8pt, scale: 0.5)
  txt(1100, 240, [$X_(i+1)$], size: 13pt)
  txt(745, 332, [$Y_(i+1)$], size: 13pt)
  txt(928, 392, [$Z_(i+1)$], size: 13pt)
  // 黑色 e_i 与 e_{i+1} 方向箭头
  arr((205, 415), (205, 315), col: blk, t: 2.4pt, scale: 0.55)
  txt(245, 358, [$bold(e)_i$], size: 13pt)
  arr((975, 430), (1005, 525), col: blk, t: 2.4pt, scale: 0.55)
  txt(1040, 452, [$bold(e)_(i+1)$], size: 13pt)
  // 绕 Z_i 的转角 theta_i 弧
  arc(205, 690, 250, 32, 92, stroke: st(blk, 1.6pt))
  txt(355, 752, [$theta_i$], size: 13pt)
  // 绕 Z_{i+1} 的扭转角 alpha_i 弧
  arc(920, 185, 105, -100, 68, stroke: st(blk, 1.6pt))
  txt(820, 108, [$alpha_i$], size: 13pt)
  // 尺寸线 a_i（顶部）
  arr((205, 36), (220, 36), col: blk, t: 1.4pt, scale: 0.55)
  arr((920, 36), (905, 36), col: blk, t: 1.4pt, scale: 0.55)
  ln((215, 36), (570, 36), stroke: st(blk, 1.4pt))
  ln((600, 36), (910, 36), stroke: st(blk, 1.4pt))
  txt(585, 36, [$a_i$], size: 13pt, anchor: "center")
  ln((205, 36), (205, 100), stroke: st(blk, 1.2pt))
  ln((920, 36), (920, 100), stroke: st(blk, 1.2pt))
  // 尺寸线 d_i（左侧）
  arr((62, 170), (62, 186), col: blk, t: 1.4pt, scale: 0.55)
  arr((62, 690), (62, 674), col: blk, t: 1.4pt, scale: 0.55)
  ln((62, 180), (62, 405), stroke: st(blk, 1.4pt))
  ln((62, 430), (62, 682), stroke: st(blk, 1.4pt))
  txt(68, 418, [$d_i$], size: 13pt, anchor: "center")
})
