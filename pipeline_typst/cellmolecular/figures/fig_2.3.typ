// 图 2.3 电子层模型：电子吸收能量跃迁与返回基态
#import "_kit.typ": *

#fig(850, 604, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4677
  let red = rgb(225, 25, 25)
  let grn = rgb(20, 160, 30)
  let pur = rgb(140, 80, 190)
  txtl(P(430, 12), ("shell模型强调", "电子能量..."), size: fs(50), lh: 1.05, weight: "bold")
  // 强调 shell 斜体：单独覆盖
  txt(P(240, 12), "壳", size: fs(50), weight: "bold", style: "italic", fill: rgb(20, 40, 220))
  // 标题
  txt(P(60, 110), "1.", size: fs(40), weight: "bold", anchor: "left")
  txt(P(105, 110), "e-吸收能量", size: fs(40), weight: "bold", fill: pur, anchor: "left")
  txt(P(500, 110), "（例如，光的光子）", size: fs(40), weight: "bold", anchor: "left")
  // 三个电子层
  let cx = 230; let cy = 360
  for r in (75, 140, 205) {
    circ(P(cx, cy), r, fill: none, stroke: (paint: black, thickness: 3pt))
  }
  // 原子核（渐变灰球）
  for k in range(8, 0, step: -1) {
    let sh = 180 - k * 10
    circ(P(cx - k * 1.2, cy - k * 1.2), k * 6.4, fill: rgb(sh, sh, sh))
  }
  txt(P(230, 470), "细胞核", size: fs(38), weight: "bold")
  // 电子：基态（红点内层）
  circ(P(150, 290), 8, fill: red)
  // 激发态电子（外层，带红色星芒）
  let excited(ex, ey) = {
    circ(P(ex, ey), 12, fill: red)
    for k in range(12) {
      let a = (k * 30) * 1deg
      seg(P(ex + 14 * calc.cos(a), ey + 14 * calc.sin(a)), P(ex + 24 * calc.cos(a), ey + 24 * calc.sin(a)), lw: 2.5pt, color: red)
    }
  }
  excited(260, 190)
  excited(370, 185)
  txt(P(160, 220), "兴奋的e-", size: fs(40), weight: "bold", fill: red)
  // 紫色波线（吸收光子）
  let wav(x0, y0, x1, y1, col) = {
    let q = ()
    for k in range(13) {
      let t = k / 12
      let x = x0 + (x1 - x0) * t
      let y = y0 + (y1 - y0) * t + 5 * calc.sin(t * 8 * 3.1416)
      q.push(P(x, y))
    }
    draw.line(..q, stroke: (paint: col, thickness: 3pt))
  }
  wav(225, 275, 255, 200, pur)
  wav(330, 230, 355, 200, pur)
  // 绿色粗箭头（返回基态）
  arrow(P(255, 205), P(235, 265), lw: 5pt, color: grn, head: 16)
  arrow(P(368, 205), P(378, 270), lw: 5pt, color: grn, head: 16)
  // 右上说明
  txt(P(425, 180), "2. 受激电子运动", size: fs(40), weight: "bold", anchor: "left")
  txtl(P(425, 225), ("速度更快，但不稳定", "&", "回到它们的静止", "轨道"), size: fs(40), lh: 1.03, weight: "bold", anchor: "left")
  txt(P(865, 225), "&", size: fs(40), weight: "bold", anchor: "left", fill: grn)
  // 绿色强调 partial
  txt(P(425, 340), "回到它们的静止", size: fs(40), weight: "bold", fill: grn, anchor: "left")
  txt(P(425, 385), "轨道", size: fs(40), weight: "bold", fill: grn, anchor: "left")
  txt(P(560, 385), "（基态）", size: fs(40), weight: "bold", style: "italic", anchor: "left")
  // 右大红波线（释放能量）
  for k in range(5) {
    wav(310 + k * 6, 370 + k * 36, 430 + k * 6, 310 + k * 36, red)
  }
  arrow(P(430, 330), P(470, 310), lw: 4pt, color: red, head: 12)
  // 右下说明
  txt(P(495, 465), "3. e-’s", size: fs(40), weight: "bold", anchor: "left")
  txt(P(605, 465), "释放能量", size: fs(40), weight: "bold", fill: red, anchor: "left")
  txt(P(495, 515), "作为热...，或光", size: fs(40), weight: "bold", anchor: "left")
  txt(P(495, 555), "（荧光）", size: fs(40), weight: "bold", anchor: "left")
})
