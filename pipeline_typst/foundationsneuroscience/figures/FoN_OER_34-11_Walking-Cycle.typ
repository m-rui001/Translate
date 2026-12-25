// ============================================================
//  图：行走周期（FoN_OER_34-11_Walking-Cycle，1281x~290）
//  8 个连续姿势的简笔人，展示双腿交替摆动、支撑与迈步的步态周期。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 290 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let oc = 2.4pt + black
// 单个简笔人：cx 为躯干中心，pose 提供四肢端点
#let walker(cx, pose) = {
  // 头
  draw.circle(P(cx, 40), radius: (18 * u, 28 * u), fill: white, stroke: oc)
  // 躯干
  draw.line(P(cx, 68), P(cx, 170), stroke: oc)
  // 手臂：pose.at(0)=左臂，at(1)=右臂（相对肘/手坐标）
  let (lax, lay, rax, ray) = pose.at(0)
  draw.line(P(cx, 90), P(lax, lay), stroke: oc)
  draw.line(P(cx, 90), P(rax, ray), stroke: oc)
  // 腿：pose.at(1)=左腿端点，at(2)=右腿端点（含膝）
  let (llx, lly, lkx, lky, rlx, rly, rkx, rky) = pose.at(1)
  draw.line(P(cx, 170), P(lkx, lky), P(llx, lly), stroke: oc)
  draw.line(P(cx, 170), P(rkx, rky), P(rlx, rly), stroke: oc)
  // 脚（灰色小椭圆）
  draw.circle(P(llx, lly), radius: (14 * u, 6 * u), fill: rgb("#888888"), stroke: oc)
  draw.circle(P(rlx, rly), radius: (14 * u, 6 * u), fill: rgb("#888888"), stroke: oc)
  // 手
  draw.circle(P(lax, lay), radius: 0.035, fill: rgb("#888888"), stroke: oc)
  draw.circle(P(rax, ray), radius: 0.035, fill: rgb("#888888"), stroke: oc)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 290), fill: white, stroke: none)

  // 8 个步态相位（x 中心，四肢坐标，按原图近似）
  let poses = (
    // 左臂、右臂在上；左腿(膝,足)、右腿(膝,足)
    ((120, 40, 280, 130), (110, 210, 80, 160, 300, 200, 260, 150)),
    ((160, 130, 280, 100), (150, 210, 130, 160, 260, 210, 270, 150)),
    ((150, 160, 180, 60), (180, 210, 160, 150, 170, 230, 185, 180)),
    ((80, 130, 80, 200), (90, 210, 80, 140, 200, 230, 180, 190)),
    ((180, 160, 260, 210), (120, 200, 90, 140, 260, 210, 240, 150)),
    ((120, 120, 280, 120), (130, 200, 100, 150, 310, 190, 270, 160)),
    ((150, 150, 180, 60), (170, 200, 150, 150, 190, 220, 185, 180)),
    ((70, 130, 90, 200), (100, 210, 80, 150, 220, 230, 190, 190)),
  )
  for (i, pose) in poses.enumerate() {
    walker(80 + i * 155, pose)
  }
})
