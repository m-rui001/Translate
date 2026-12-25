// 图 11.3  从高层需求到机器人规则的转换，以及对应的有限状态机与状态空间
// 原图 1358×393
#import "_kit.typ": *
#fig(1358, 393, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let pblue = rgb("#3b3b9a")
  // 有限状态机（Idle / Task / Clean 三状态循环）
  let fsm(bx0, by0, bx1, by1) = {
    // 外框
    rect(bx0, by0, bx1, by1, fill: white, stroke: st(pblue, 1.4pt))
    let w = bx1 - bx0
    let hh = by1 - by0
    let cx = (bx0 + bx1) / 2
    let cy = (by0 + by1) / 2
    let r = hh * 0.21
    let i = (cx - w * 0.16, by0 + hh * 0.29)
    let t = (cx + w * 0.16, by0 + hh * 0.29)
    let c = (cx, by0 + hh * 0.70)
    circle(i.at(0), i.at(1), r, fill: white, stroke: st(pblue, 1.4pt))
    circle(t.at(0), t.at(1), r, fill: white, stroke: st(pblue, 1.4pt))
    circle(c.at(0), c.at(1), r, fill: white, stroke: st(pblue, 1.4pt))
    txt(i.at(0), i.at(1), "空闲", size: 13pt)
    txt(t.at(0), t.at(1), "任务", size: 13pt)
    txt(c.at(0), c.at(1), "清洁", size: 13pt)
    // 三状态之间的有向箭头
    arr((i.at(0) + r + 2, i.at(1) - 8), (t.at(0) - r - 2, t.at(1) - 8), col: pblue, t: 1.6pt, scale: 0.5)
    arr((t.at(0) + 4, t.at(1) + r + 2), (c.at(0) + 26, c.at(1) - r - 4), col: pblue, t: 1.6pt, scale: 0.5)
    arr((c.at(0) - 28, c.at(1) - r - 4), (i.at(0) - 4, i.at(1) + r + 2), col: pblue, t: 1.6pt, scale: 0.5)
  }
  // 俯视 Roomba 扫地机器人（示意）
  let roomba(cx, cy) = {
    ellipse(cx, cy + 10, 58, 26, fill: rgb("#c9d2e6"), stroke: st(rgb("#8a94aa"), 1pt))
    ellipse(cx, cy, 58, 26, fill: rgb("#eef1f7"), stroke: st(rgb("#9aa3b5"), 1pt))
    ellipse(cx, cy - 5, 36, 12, fill: rgb("#dfe4ef"), stroke: none)
    circle(cx - 22, cy + 2, 6, fill: rgb("#333333"), stroke: none)
    circle(cx + 20, cy + 4, 5, fill: rgb("#333333"), stroke: none)
    ln((cx - 30, cy - 8), (cx - 12, cy - 12), stroke: st(rgb("#777777"), 1.5pt))
  }
  // 左侧文字
  txt(72, 32, "高层", size: 19pt)
  txt(72, 58, "需求", size: 19pt)
  txt(70, 264, "机器人", size: 19pt)
  txt(70, 290, "规则", size: 19pt)
  // 需求框
  rect(240, 8, 575, 82, fill: white, stroke: st(pblue, 1.4pt))
  txt(408, 45, "打扫我的房间", size: 20pt)
  // 转换箭头
  arr((408, 84), (408, 188), col: blk, t: 3pt, scale: 0.65)
  txt(456, 132, "需求到", size: 20pt, anchor: "west")
  txt(456, 160, "规则转换", size: 20pt, anchor: "west")
  // 四个 FSM 与对应机器人
  let xs = (100, 260, 425, 585)
  for x in xs {
    fsm(x, 192, x + 150, 292)
    roomba(x + 75, 348)
  }
  // 右侧状态空间 S
  rect(736, 0, 1358, 393, fill: rgb("#a3b0d0"), stroke: st(pblue, 1.5pt))
  txt(805, 52, [$bold(S)$], size: 52pt, style: "italic")
  // 状态点 S_T（左上）与 S_0（右下）
  circle(866, 188, 15, fill: rgb("#5b2340"), stroke: st(rgb("#4653a8"), 3pt))
  circle(1142, 272, 15, fill: rgb("#5b2340"), stroke: st(rgb("#4653a8"), 3pt))
  txt(920, 152, [$S_T$], size: 44pt, style: "italic")
  txt(1152, 232, [$S_0$], size: 44pt, style: "italic")
  // 从 S_0 指向 S_T 的转移箭头
  arr((1124, 262), (884, 198), col: rgb("#0a1a5a"), t: 3pt, scale: 0.7)
})
