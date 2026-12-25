// 图 16.3  价值敏感设计（VSD）过程的三个阶段及其迭代关系
// 原图 1063×345
#import "_kit.typ": *
#fig(1063, 345, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let gray = rgb("#a6a6a6")
  let lw = st(blk, 2.4pt)
  // 标题
  txt(430, 30, "价值敏感设计", size: 35pt)
  // 迭代虚线框（顶部虚线 + 左右虚线向下 + 底部两端箭头）
  let dsh = (dash: "dashed",)
  ln((10, 70), (285, 70), stroke: st(blk, 2.4pt, dash: "dashed"))
  ln((470, 70), (1042, 70), stroke: st(blk, 2.4pt, dash: "dashed"))
  ln((10, 70), (10, 240), stroke: st(blk, 2.4pt, dash: "dashed"))
  ln((1042, 70), (1042, 240), stroke: st(blk, 2.4pt, dash: "dashed"))
  txt(375, 70, "（迭代）", size: 34pt)
  // 三个药丸形阶段
  let pill(x0, y0, x1, y1, rows) = {
    let r = (y1 - y0) / 2
    rect(x0, y0, x1, y1, fill: gray, stroke: lw, radius: r * 1pt)
    // 居中多行斜体
    let n = rows.len()
    for (i, t) in rows.enumerate() {
      txt((x0 + x1) / 2, (y0 + y1) / 2 + (i - (n - 1) / 2) * 48, t, size: 34pt, style: "italic")
    }
  }
  pill(20, 148, 388, 338, ("1) Conceptual", "Phase"))
  pill(342, 148, 686, 338, ("2) Empirical", "Phase"))
  pill(640, 148, 1034, 338, ("3) Technological", "Phase"))
  // 交集圆（深灰半透明示意）
  let lens(cx, cy, ry) = {
    // 竖直梭形
    let pts = ()
    for i in range(0, 21) {
      let t = -1 + 2 * i / 20
      pts.push((cx + 34 * calc.sqrt(1 - t * t), cy + ry * t))
    }
    for i in range(0, 21) {
      let t = 1 - 2 * i / 20
      pts.push((cx - 34 * calc.sqrt(1 - t * t), cy + ry * t))
    }
    pl(pts, fill: rgb("#8a8a8a"), stroke: st(blk, 2pt), close: true)
  }
  lens(365, 243, 86)
  lens(663, 243, 86)
  txt(365, 225, "Inter-", size: 24pt, style: "italic")
  txt(365, 256, "动作", size: 24pt, style: "italic")
  txt(663, 225, "Inter-", size: 24pt, style: "italic")
  txt(663, 256, "动作", size: 24pt, style: "italic")
  // 迭代箭头（右侧虚线向下到阶段 3 并指向左）
  arr((1042, 240), (1036, 240), col: blk, t: 2.4pt, scale: 0.6)
  // 阶段间水平箭头
  arr((300, 272), (340, 272), col: blk, t: 2.4pt, scale: 0.55)
  arr((610, 272), (645, 272), col: blk, t: 2.4pt, scale: 0.55)
})
