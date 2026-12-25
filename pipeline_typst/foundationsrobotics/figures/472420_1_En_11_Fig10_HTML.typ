// 图 11.10  两个异构机器人集群：飞行集群 Swarm1 与滚动集群 Swarm2
// 原图 1358×805
#import "_kit.typ": *
#fig(1358, 805, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  // 大型集群圆环
  circle(368, 388, 345, fill: white, stroke: st(rgb("#8f5fa8"), 4.5pt))
  circle(1132, 388, 248, fill: white, stroke: st(rgb("#b97777"), 4.5pt))
  // 四旋翼无人机（俯视/斜视示意）
  let drone(cx, cy, s: 1.0) = {
    let g = rgb("#222222")
    let lg = rgb("#3c3c3c")
    // 机臂
    ln((cx - 120 * s, cy - 75 * s), (cx + 120 * s, cy + 75 * s), stroke: st(g, 6 * s * 1pt))
    ln((cx - 120 * s, cy + 75 * s), (cx + 120 * s, cy - 75 * s), stroke: st(g, 6 * s * 1pt))
    // 机身
    rect(cx - 42 * s, cy - 48 * s, cx + 42 * s, cy + 48 * s, fill: lg, stroke: st(g, 2pt))
    rect(cx - 26 * s, cy - 30 * s, cx + 26 * s, cy + 10 * s, fill: rgb("#555555"), stroke: st(g, 1.5pt))
    // 螺旋桨（细长椭圆）
    for (dx, dy) in ((-120, -75), (120, -75), (-120, 75), (120, 75)) {
      ellipse(cx + dx * s, cy + dy * s, 55 * s, 8 * s, fill: rgb("#888888"), stroke: st(g, 1.5pt))
    }
    // 顶部指示灯（红圈）
    circle(cx + 4 * s, cy - 100 * s, 12 * s, fill: white, stroke: st(rgb("#c04040"), 2.5pt))
    ln((cx + 4 * s, cy - 88 * s), (cx, cy - 50 * s), stroke: st(g, 2 * s * 1pt))
    // 起落架
    ln((cx - 60 * s, cy + 70 * s), (cx - 70 * s, cy + 150 * s), stroke: st(g, 4 * s * 1pt))
    ln((cx + 60 * s, cy + 70 * s), (cx + 70 * s, cy + 150 * s), stroke: st(g, 4 * s * 1pt))
    ellipse(cx - 70 * s, cy + 150 * s, 16 * s, 5 * s, fill: rgb("#111111"), stroke: none)
    ellipse(cx + 70 * s, cy + 150 * s, 16 * s, 5 * s, fill: rgb("#111111"), stroke: none)
  }
  // 滚动集群机器人（扫地机器人顶视）
  let roomba(cx, cy) = {
    ellipse(cx, cy + 18, 68, 34, fill: rgb("#c5cfe6"), stroke: st(rgb("#8a94aa"), 1pt))
    ellipse(cx, cy, 68, 34, fill: rgb("#eef1f7"), stroke: st(rgb("#9aa3b5"), 1pt))
    ellipse(cx, cy - 7, 42, 15, fill: rgb("#dfe4ef"), stroke: none)
    circle(cx - 24, cy + 4, 8, fill: rgb("#222222"), stroke: none)
    circle(cx + 26, cy + 6, 7, fill: rgb("#222222"), stroke: none)
    circle(cx + 4, cy - 4, 5, fill: rgb("#222222"), stroke: none)
    ln((cx - 34, cy - 10), (cx - 10, cy - 15), stroke: st(rgb("#777777"), 2pt))
    ln((cx + 18, cy - 12), (cx + 42, cy - 4), stroke: st(rgb("#777777"), 2pt))
  }
  // Swarm1 三架无人机
  drone(180, 310, s: 0.95)
  drone(570, 310, s: 0.95)
  drone(375, 560, s: 0.95)
  // Swarm2 四台机器人
  roomba(990, 290)
  roomba(1190, 290)
  roomba(990, 452)
  roomba(1190, 452)
  // 标题与执行脚本标签
  txt(410, 14, "集群 1（飞行）", size: 30pt)
  txt(1142, 92, "集群 2（滚动）", size: 30pt)
  txt(410, 788, "Swarm1.exec(takeoff())", size: 30pt)
  txt(1142, 686, "Swarm2.exec(wall_follow())", size: 30pt)
})
