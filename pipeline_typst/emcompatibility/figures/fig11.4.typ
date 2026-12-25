// 图 11.4 圆导线与扁平导体中高频信号电流的趋肤分布示意
#import "./_kit.typ": *
#fig(454, 242, 11.0, u => {
  let bc = rgb("#2f6fa8")
  // ---------- 左：圆导线 ----------
  // 圆柱体端面
  let cy = 118.0
  let cx = 62.0
  circ(u, cx, cy, 20, fill: rgb("#a9c6e4"), stroke: 0.8pt + dgray)
  // 端面趋肤环（蓝色环带）
  circ(u, cx, cy, 19, stroke: 3.5pt + bc)
  circ(u, cx, cy, 12, fill: rgb("#e9eef4"), stroke: 0.6pt + dgray)
  // 圆柱体侧面
  pl(u, ((cx, cy - 20), (cx + 164, 34), (cx + 164, 74), (cx, cy + 20)), fill: rgb("#b8d0ea"), stroke: 0.7pt + dgray, close: true)
  // 侧面纵向细线（表示电流沿表面）
  for i in range(0, 12) {
    let t = i / 11.0
    let ytop = cy - 20 + t * 40
    let ybot = cy - 20 + t * 40
    ln(u, (cx + 4, ytop), (cx + 160, ytop - 44), stroke: 0.35pt + rgb("#4f7fae"))
  }
  // 右端斜椭圆轮廓
  let ex = cx + 164.0
  let ey = 54.0
  circ(u, ex, ey, 20, stroke: 0.7pt + dgray)
  // 直径 D 标注
  ln(u, (cx - 26, cy), (cx - 26, cy - 20), stroke: 0.5pt + ink)
  ln(u, (cx, cy - 20), (cx, cy - 34), stroke: 0.5pt + ink)
  ln(u, (cx, cy - 34), (cx - 26, cy - 34), stroke: 0.5pt + ink)
  txt(u, cx - 8, 76, "$D$", size: 8pt)
  // 长度 l 标注
  arr(u, (cx + 6, cy + 32), (cx + 156, 82), col: ink, t: 0.5pt, scale: 0.3, both: true)
  txt(u, cx + 78, 86, "$l$", size: 8pt)

  // ---------- 右：扁平导体 ----------
  // 顶面（大平行四边形）
  let bx = 148.0
  let by = 118.0
  pl(u, ((bx, by), (bx + 152, 62), (bx + 286, 62), (bx + 134, by)), fill: rgb("#b8d0ea"), stroke: 0.7pt + dgray, close: true)
  // 顶面纵向细纹
  for i in range(0, 16) {
    let t = i / 15.0
    ln(u, (bx + 4 + t * 128, by), (bx + 156 + t * 128, 62), stroke: 0.3pt + rgb("#5f8fbe"))
  }
  // 前面（矩形）
  rect(u, bx, by, bx + 134, by + 18, fill: rgb("#dfe8f2"), stroke: 0.7pt + dgray)
  // 右侧面
  pl(u, ((bx + 134, by), (bx + 286, 62), (bx + 286, 80), (bx + 134, by + 18)), fill: rgb("#c2d6ea"), stroke: 0.7pt + dgray, close: true)
  // 厚度 h
  ln(u, (bx - 18, by), (bx - 18, by + 18), stroke: 0.5pt + ink)
  ln(u, (bx - 22, by), (bx - 14, by), stroke: 0.5pt + ink)
  ln(u, (bx - 22, by + 18), (bx - 14, by + 18), stroke: 0.5pt + ink)
  txt(u, bx - 26, by + 10, "$h$", size: 8pt, anchor: "right")
  // 宽度 W
  arr(u, (bx, by + 34), (bx + 134, by + 34), col: ink, t: 0.5pt, scale: 0.35, both: true)
  ln(u, (bx, by + 24), (bx, by + 36), stroke: 0.4pt + ink)
  ln(u, (bx + 134, by + 24), (bx + 134, by + 36), stroke: 0.4pt + ink)
  txt(u, bx + 66, by + 50, "$W$", size: 8pt)
  // 长度 l
  arr(u, (bx + 140, by + 26), (bx + 286, 84), col: ink, t: 0.5pt, scale: 0.35, both: true)
  txt(u, bx + 230, 108, "$l$", size: 8pt)

  // ---------- 底部说明与箭头 ----------
  txt(u, 18, 208, "高频方向", size: 7pt, fill: bc, anchor: "left")
  txt(u, 18, 222, "信号电流（趋肤深度δ）", size: 7pt, fill: bc, anchor: "left")
  arr(u, (40, 198), (30, 138), col: bc, t: 0.8pt, scale: 0.4)
  arr(u, (144, 150), (122, 138), col: bc, t: 0.8pt, scale: 0.4)
  arr(u, (190, 172), (232, 134), col: bc, t: 0.8pt, scale: 0.4)
})
