// 图 3.56 —— 150 个群体的辐射状迁移树：非洲人(非方块)与非非洲人(方块)
// 原图 622×544
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 622
#let H = 544
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let cx = 330
  let cy = 290
  // 中心空白圆
  circle(cx, cy, 55, stroke: st(o, 1pt))
  // 外部射线与叶节点
  let n = 150
  let ang(i) = (95 - i * 360 / n) * 1deg
  for i in range(n) {
    let a = ang(i)
    let r0 = 55 + 6 * calc.rem(i * 7, 5)
    let r1 = 228 + 14 * calc.rem(i * 13, 3)
    // 阶梯式树枝：用两段半径
    let rmid = 120 + 35 * calc.rem(i * 5, 4)
    ln((cx + r0 * calc.cos(a), cy - r0 * calc.sin(a)), (cx + rmid * calc.cos(a), cy - rmid * calc.sin(a)), stroke: st(o, 0.8pt))
    ln((cx + rmid * calc.cos(a), cy - rmid * calc.sin(a)), (cx + r1 * calc.cos(a), cy - r1 * calc.sin(a)), stroke: st(o, 0.8pt))
    // 连通相邻（部分弧线）
    if calc.rem(i, 3) == 0 {
      let a2 = ang(i + 1)
      let r = rmid
      curve(((cx + r * calc.cos(a), cy - r * calc.sin(a)), (cx + (r + 8) * calc.cos((a + a2) / 2), cy - (r + 8) * calc.sin((a + a2) / 2)), (cx + r * calc.cos(a2), cy - r * calc.sin(a2))), stroke: st(o, 0.8pt))
    }
    let px = cx + r1 * calc.cos(a)
    let py = cy - r1 * calc.sin(a)
    // 非非洲人：实心方块；非洲人：开口方块（西部约 55 个）
    if i < 55 {
      rect(px - 3.5, py - 3.5, px + 3.5, py + 3.5, fill: white, stroke: st(o, 1.2pt))
    } else {
      rect(px - 3.5, py - 3.5, px + 3.5, py + 3.5, fill: o, stroke: none)
    }
  }
  // 迁移事件 X 标记
  for i in (4, 8, 12, 17, 24, 30, 42, 55, 68, 80, 95, 110, 125, 140) {
    let a = ang(i)
    let r = 105 + 30 * calc.rem(i, 3)
    let x = cx + r * calc.cos(a)
    let y = cy - r * calc.sin(a)
    ln((x - 3, y - 3), (x + 3, y + 3), stroke: st(o, 1.4pt)); ln((x - 3, y + 3), (x + 3, y - 3), stroke: st(o, 1.4pt))
  }
  // 中心标注
  txt(cx, cy, "Ancestor", size: 9pt, weight: "bold")
  arr((cx - 40, cy + 20), (cx - 20, cy - 5), col: o, t: 1.4pt, scale: 0.5)
  // 编号刻度
  for (i, lab) in ("0", "1", "2", "3").enumerate() {
    let y = 15 + i * 72
    txt(300, y, lab, size: 11pt)
    ln((318, y), (330, y), stroke: st(o, 1pt))
  }
  txt(290, 310, "", size: 1pt)
  // 右侧刻度数字 10..50
  for (i, lab) in ("10", "20", "30", "40", "50", "60") .enumerate() {
    let a = (10 - i * 12) * 1deg
    txt(cx + 268 * calc.cos(a), cy - 268 * calc.sin(a), lab, size: 8pt)
  }
  // 图例
  ln((530, 20), (550, 20), stroke: st(o, 1.2pt)); txt(555, 20, "Africans", size: 9pt, anchor: "west")
  rect(530, 36, 540, 46, stroke: st(o, 1.2pt)); txt(555, 42, "Non-Africans", size: 9pt, anchor: "west")
})
