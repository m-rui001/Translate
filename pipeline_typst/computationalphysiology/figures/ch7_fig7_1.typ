// ============================================================
//  ch7_fig7_1 —— 图 7.1 五个腹主动脉瘤病例在 4 种血流模型下的
//  瘤腔/血栓（THR）三维形态对比
//  原图 2135×1226 px。5 行（C0001、C0002、C0005、C0006、C0067）×
//  4 列（V0、Non-Newtonian、Q −25%、Q +25%）；右侧竖排标注各病例
//  血栓阈值（THR: 0.8/1.2/1.2/1.4/0.8 m/s）。三维形态以红/灰矢量
//  示意近似。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 2135
#let H = 1226
#let u = 17.0cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let blood = rgb("#a83a34")
#let blood-d = rgb("#7a2420")
#let blood-l = rgb("#c4564c")
#let sac = rgb("#d8d8d8")
#let sac-w = rgb("#f2f2f2")
#let sac-d = rgb("#b0b0b0")
#let lblblue = rgb("#2a3a8a")

// 粗管线（圆头）
#let tube(pts, col, w) = {
  for i in range(pts.len() - 1) {
    draw.line(
      p-pt(pts.at(i).at(0), pts.at(i).at(1), u),
      p-pt(pts.at(i + 1).at(0), pts.at(i + 1).at(1), u),
      stroke: (paint: col, thickness: w * u, cap: "round"),
    )
  }
}

// 瘤囊与血栓：灰色囊体 + 浅灰血栓（比例 th）+ 边缘残留红色血流
#let sac-ell(cx, cy, rx, ry, ang, th, along: 1.0) = {
  p-ellipse(u, cx, cy, rx, ry, fill: sac-d, stroke: none, angle: ang * 1deg)
  // 血栓浅灰核心（随 th 增大而扩大、向一侧偏移）
  let k = 0.35 + 0.5 * th
  p-ellipse(u, cx - rx * 0.18 * (1 - th), cy - ry * 0.12 * (1 - th), rx * k, ry * k, fill: sac-w, stroke: none, angle: ang * 1deg)
  // 残留血流（红色，靠血流入口一侧）
  let rk = 0.62 - 0.42 * th
  p-ellipse(u, cx + rx * 0.30 * along, cy + ry * 0.22 * along, rx * rk, ry * rk * 0.8, fill: blood, stroke: none, angle: ang * 1deg)
  // 高光小斑
  p-ellipse(u, cx - rx * 0.15, cy - ry * 0.35, rx * 0.28, ry * 0.12, fill: blood-l, stroke: none, angle: (ang - 15) * 1deg)
}

// 画一个病例形态：row 决定瘤体形状，col 决定血栓覆盖比例
#let shape(cx, cy, row, col) = {
  // 血栓覆盖：Q-25% 最多，Q+25% 最少
  let th = if col == 0 { 0.35 } else if col == 1 { 0.50 } else if col == 2 { 0.78 } else { 0.12 }
  if row == 0 {
    // C0001：S 形主动脉弓 + 上方大瘤囊
    tube(((cx - 165, cy + 74), (cx - 90, cy + 54), (cx - 24, cy + 12), (cx + 52, cy + 20), (cx + 140, cy + 74)), blood, 30)
    sac-ell(cx + 6, cy - 42, 82, 62, -12, th, along: 1.0)
  } else if row == 1 {
    // C0002：垂直瘤囊 + 水平主动脉 + 分支
    tube(((cx - 140, cy + 58), (cx - 44, cy + 50), (cx + 62, cy + 54), (cx + 132, cy + 40)), blood, 30)
    tube(((cx + 104, cy + 40), (cx + 156, cy + 2), (cx + 180, cy - 18)), blood, 14)
    tube(((cx - 26, cy + 46), (cx - 28, cy - 18)), blood, 34)
    sac-ell(cx - 28, cy - 60, 54, 66, 4, th, along: -1.0)
  } else if row == 2 {
    // C0005：C 形弯曲管 + 右端球囊
    tube(((cx - 108, cy - 72), (cx - 126, cy - 8), (cx - 112, cy + 50), (cx - 40, cy + 82), (cx + 60, cy + 72)), blood, 24)
    tube(((cx - 116, cy - 22), (cx - 38, cy - 68), (cx + 22, cy - 74)), blood, 20)
    sac-ell(cx + 70, cy + 44, 52, 40, 12, th, along: 1.0)
  } else if row == 3 {
    // C0006：U 形环 + 右侧瘤囊
    tube(((cx - 108, cy - 74), (cx - 114, cy - 20), (cx - 84, cy + 42), (cx - 18, cy + 82), (cx + 52, cy + 78)), blood, 22)
    tube(((cx - 20, cy - 74), (cx - 30, cy - 16), (cx + 14, cy + 26)), blood, 24)
    tube(((cx + 30, cy - 74), (cx + 48, cy - 30), (cx + 48, cy + 28)), blood, 26)
    sac-ell(cx + 62, cy - 28, 48, 60, 10, th, along: 1.0)
  } else {
    // C0067：弯曲管 + 侧壁圆瘤
    tube(((cx - 146, cy - 62), (cx - 92, cy - 42), (cx - 30, cy - 38), (cx + 28, cy - 8), (cx + 78, cy + 40), (cx + 84, cy + 86), (cx + 20, cy + 100), (cx - 58, cy + 84)), blood, 24)
    tube(((cx - 92, cy - 42), (cx - 30, cy - 74), (cx + 24, cy - 74)), blood, 18)
    sac-ell(cx + 4, cy - 10, 46, 40, 0, th, along: 1.0)
  }
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  // 列标题
  let colx = (585, 850, 1163, 1483)
  let colnames = ([V0], [非牛顿流体], [Q −25%], [Q +25%])
  for (c, x) in colx.enumerate() {
    p-text(u, x, 58, colnames.at(c), size: 10.5pt, weight: "bold")
  }

  // 行参数
  let rowy = (196, 440, 668, 898, 1112)
  let rownames = ([C0001], [C0002], [C0005], [C0006], [C0067])
  let thr = ([0.8 m/s], [1.2 m/s], [1.2 m/s], [1.4 m/s], [0.8 m/s])
  for (r, y) in rowy.enumerate() {
    // 行名（蓝色、旋转 90°）
    p-text(u, 408, y, rownames.at(r), size: 11pt, fill: lblblue, weight: "bold", angle: 90deg)
    // 4 列形态
    for (c, x) in colx.enumerate() {
      shape(x, y, r, c)
    }
    // 右侧 THR 标注（旋转 90° 两行）
    p-text(u, 1666, y - 8, [THR:], size: 9.5pt, anchor: "center", angle: -90deg)
    p-text(u, 1702, y - 8, thr.at(r), size: 9.5pt, anchor: "center", angle: -90deg)
  }
})
