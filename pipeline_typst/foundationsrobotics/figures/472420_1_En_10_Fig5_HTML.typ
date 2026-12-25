// 图 10.5  Kinova Gen3 lite 的四种可能位形（同一末端姿态下的不同关节解）
// 原图 1358×460
#import "_kit.typ": *
#fig(1358, 460, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let red = rgb("#e02020")
  let lw = st(blk, 1.6pt)
  // 机械臂简化轮廓：基座 + 竖直立柱 + 两段连杆 + 末端双指
  let arm(x, y, dir: -1, elbow: 0.0, wrist-dx: 0.0) = {
    // 基座
    rect(x - 38, y - 26, x + 38, y + 26, fill: white, stroke: lw)
    ln((x - 30, y + 26), (x - 42, y + 36), stroke: lw)
    // 第一段竖直立柱
    let top = (x, y - 210)
    pl(((x - 30, y - 26), (x - 30, top.at(1) + 20), (x + 30, top.at(1) + 20), (x + 30, y - 26)), fill: white, stroke: lw, close: true)
    // 肘部
    let e = (x + dir * 40, top.at(1) - 40 + elbow)
    ln((x, top.at(1)), e, stroke: lw)
    // 前臂
    let w = (e.at(0) + dir * 120 + wrist-dx, e.at(1) - 120)
    ln(e, w, stroke: lw)
    // 末端双指
    ln(w, (w.at(0) - 22, w.at(1) - 50), stroke: lw)
    ln(w, (w.at(0) + 22, w.at(1) - 50), stroke: lw)
    ln(w, (w.at(0), w.at(1) - 40), stroke: lw)
    // 红色点划线关节轴线
    let ax(a, b) = ln(a, b, stroke: st(red, 1.6pt, dash: "dashed"))
    ax((x - 60, y), (x + 60, y))
    ax((x - 40, top.at(1)), (x + 40, top.at(1)))
    ax((e.at(0) - 40, e.at(1)), (e.at(0) + 40, e.at(1)))
    ax((w.at(0) - 40, w.at(1)), (w.at(0) + 40, w.at(1)))
  }
  arm(150, 440, dir: -1, elbow: 0)
  arm(500, 440, dir: 1, elbow: 20)
  arm(820, 440, dir: 1, elbow: 60, wrist-dx: -20)
  arm(1140, 440, dir: 1, elbow: 100, wrist-dx: -40)
})
