// 图 11.4  环境、内部状态与物理状态之间的关系
// 原图 1181×758
#import "_kit.typ": *
#fig(1181, 758, wcm: 13, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let pblue = rgb("#3b3b9a")
  // 松树图标
  let tree(cx, cy, s: 1.0) = {
    // 树干
    ln((cx - 6 * s, cy), (cx - 6 * s, cy + 46 * s), stroke: st(blk, 2.4pt))
    ln((cx + 8 * s, cy), (cx + 8 * s, cy + 46 * s), stroke: st(blk, 2.4pt))
    // 三层树冠（锯齿三角）
    let layer(y0, w, h) = {
      pl(((cx, y0), (cx + w, y0 + h), (cx + w * 0.45, y0 + h * 0.82), (cx, y0 + h * 1.06),
          (cx - w * 0.45, y0 + h * 0.82), (cx - w, y0 + h)), fill: white, stroke: st(blk, 2.4pt), close: true)
    }
    layer(cy - 150 * s, 46 * s, 62 * s)
    layer(cy - 112 * s, 54 * s, 62 * s)
    layer(cy - 68 * s, 62 * s, 68 * s)
  }
  tree(272, 90)
  tree(470, 90)
  tree(228, 248)
  tree(392, 236)
  tree(585, 244)
  // 房屋图标
  let hx = 898
  let hy = 250
  // 烟囱
  rect(hx + 55, hy - 235, hx + 85, hy - 160, fill: white, stroke: st(blk, 3pt))
  // 屋顶
  pl(((hx - 118, hy - 140), (hx, hy - 230), (hx + 118, hy - 140)), stroke: st(blk, 4pt))
  pl(((hx - 95, hy - 132), (hx, hy - 205), (hx + 95, hy - 132)), stroke: st(blk, 4pt))
  // 墙体
  pl(((hx - 92, hy - 140), (hx - 92, hy), (hx + 92, hy), (hx + 92, hy - 140)), stroke: st(blk, 4pt))
  // 门
  rect(hx - 28, hy - 70, hx + 30, hy, fill: white, stroke: st(blk, 3pt))
  txt(898, 308, "环境", size: 26pt)
  // 有限状态机（无外框简化版，用于内部状态）
  let fsm(cx, cy, w, hh) = {
    let bx0 = cx - w / 2
    let bx1 = cx + w / 2
    let by0 = cy - hh / 2
    let by1 = cy + hh / 2
    rect(bx0, by0, bx1, by1, fill: white, stroke: st(pblue, 1.4pt))
    let r = hh * 0.225
    let i = (cx - w * 0.17, by0 + hh * 0.31)
    let t = (cx + w * 0.17, by0 + hh * 0.31)
    let c = (cx, by0 + hh * 0.72)
    circle(i.at(0), i.at(1), r, fill: white, stroke: st(pblue, 1.4pt))
    circle(t.at(0), t.at(1), r, fill: white, stroke: st(pblue, 1.4pt))
    circle(c.at(0), c.at(1), r, fill: white, stroke: st(pblue, 1.4pt))
    txt(i.at(0), i.at(1), "空闲", size: 17pt)
    txt(t.at(0), t.at(1), "任务", size: 17pt)
    txt(c.at(0), c.at(1), "清洁", size: 17pt)
    arr((i.at(0) + r + 2, i.at(1) - 10), (t.at(0) - r - 2, t.at(1) - 10), col: pblue, t: 1.8pt, scale: 0.55)
    arr((t.at(0) + 6, t.at(1) + r + 2), (c.at(0) + 30, c.at(1) - r - 4), col: pblue, t: 1.8pt, scale: 0.55)
    arr((c.at(0) - 32, c.at(1) - r - 4), (i.at(0) - 6, i.at(1) + r + 2), col: pblue, t: 1.8pt, scale: 0.55)
  }
  // 俯视 Roomba
  let roomba(cx, cy) = {
    ellipse(cx, cy + 16, 68, 34, fill: rgb("#c5cfe6"), stroke: st(rgb("#8a94aa"), 1pt))
    ellipse(cx, cy, 68, 34, fill: rgb("#eef1f7"), stroke: st(rgb("#9aa3b5"), 1pt))
    ellipse(cx, cy - 7, 42, 15, fill: rgb("#dfe4ef"), stroke: none)
    circle(cx - 24, cy + 4, 8, fill: rgb("#222222"), stroke: none)
    circle(cx + 26, cy + 6, 7, fill: rgb("#222222"), stroke: none)
    circle(cx + 4, cy - 4, 5, fill: rgb("#222222"), stroke: none)
    ln((cx - 34, cy - 10), (cx - 10, cy - 15), stroke: st(rgb("#777777"), 2pt))
    ln((cx + 18, cy - 12), (cx + 42, cy - 4), stroke: st(rgb("#777777"), 2pt))
  }
  // 左侧标签
  txt(0, 404, "内部", size: 26pt, anchor: "west")
  txt(0, 444, "状态", size: 26pt, anchor: "west")
  txt(0, 616, "物理", size: 26pt, anchor: "west")
  txt(0, 656, "状态", size: 26pt, anchor: "west")
  // 四个内部状态机框
  fsm(277, 453, 240, 172)
  fsm(534, 453, 240, 172)
  fsm(826, 453, 240, 172)
  fsm(1060, 453, 232, 172)
  // 四个物理机器人及双向通信箭头
  let rxs = (275, 555, 836, 1058)
  for x in rxs {
    roomba(x, 640)
  }
  let dbl(a, b) = arr(a, b, col: blk, t: 2pt, scale: 0.6, both: true)
  dbl((372, 640), (462, 640))
  dbl((652, 640), (748, 640))
  dbl((924, 640), (994, 640))
  txt(645, 738, "通信", size: 26pt)
})
