// 图 2.6 —— 累积证据随时间变化的随机游走示意
// 原图：figures/2.6.png（723×717）
// 说明：红色折线为随机游走轨迹，起点在 0 附近，终点（绿色圆点）抵达上边界 A；
// 下边界标为 B，青色横线为上下边界。
#import "hug13_kit.typ": *

#fig(723, 717, wcm: 11.0, (u, P) => {
  // 上下边界（青色）
  line(u, ((100, 62), (712, 62)), color: cyan, w: 1.4pt)
  line(u, ((100, 708), (712, 708)), color: cyan, w: 1.4pt)
  // 左侧纵轴与中间零线/时间轴
  line(u, ((100, 62), (100, 708)), color: ink, w: 1.6pt)
  line(u, ((100, 394), (680, 394)), color: rgb("#999999"), w: 1.2pt)
  // 时间轴箭头
  line(u, ((680, 394), (700, 394)), color: rgb("#999999"), w: 1.2pt)
  line(u, ((700, 394), (686, 385)), color: rgb("#999999"), w: 1.2pt)
  line(u, ((700, 394), (686, 403)), color: rgb("#999999"), w: 1.2pt)
  txt(u, 510, 394, [0], size: 8.5pt, anchor: "east")
  txt(u, 730, 394, [时间], size: 9.75pt, anchor: "west")
  txt(u, 45, 370, [累积证据], size: 9.12pt, rot: -90deg)

  // 区域标记 A（上）与 B（下）
  txt(u, 126, 92, [A], size: 11pt)
  txt(u, 126, 682, [B], size: 10.38pt)

  // 确定性伪随机游走（用多频正弦叠加生成与原图一致的锯齿状轨迹）
  let n = 150
  let raw = ()
  for i in range(n + 1) {
    let t = i / n
    let noise = 1.0 * calc.sin(i * 1.9) + 0.65 * calc.sin(i * 4.3 + 1.1) + 0.35 * calc.sin(i * 0.7 + 0.4)
    let amp = 18 + 34 * t
    raw.push(noise * amp)
  }
  // 线性漂移使终点精确到达上边界（y=62）
  let pts = ()
  for i in range(n + 1) {
    let t = i / n
    let x = 103 + t * 421
    let drift = -300 * t
    // 初始段在 0 附近，末段到达 62；用首尾校正
    let y0 = 394 + drift + raw.at(i) * (if t < 0.15 { 0.9 } else { 1.0 })
    pts.push((x, y0))
  }
  // 强制首点与终点贴合原图
  pts.at(0) = (103, 260)
  pts.at(n) = (524, 62)
  line(u, pts, color: red, w: 1.5pt)
  // 终点绿色圆点与向上小标志
  dot(u, 524, 62, r: 4.5, color: rgb("#00e64d"))
  line(u, ((524, 62), (524, 75)), color: rgb("#00e64d"), w: 1.4pt)
  line(u, ((518, 69), (524, 60), (530, 69)), color: rgb("#00e64d"), w: 1.4pt)
})
