// ============================================================
//  图：视网膜感光细胞密度分布（FoN_OER_22-5_Retinal-Receptor-Density，1281x656）
//  视网膜正面：紫点为视杆细胞（遍布，中央凹外密集），蓝点为视锥细胞
//  （集中于中央凹及周边散在）；左侧浅红区为视盘（无感光细胞）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 656 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 656), fill: white, stroke: none)

  // 视网膜大圆（灰褐底）
  let cx = 560
  let cy = 350
  let R = 300
  draw.circle(P(cx, cy), radius: R * u, fill: rgb("#8a8a8a"), stroke: 2pt + black)
  // 视盘（左侧浅红椭圆）
  draw.circle(P(cx - 120, cy), radius: (32 * u, 58 * u), fill: rgb("#e8a8a0"), stroke: 1.4pt + black)
  // 中央凹（右侧浅蓝区域），中心在 (cx+85, cy-20)
  let fx = cx + 85
  let fy = cy - 25

  // 视杆细胞（紫点）：以黄金角螺旋铺满圆面，避开视盘与中央凹
  let idx = 0
  for k in range(0, 520) {
    let r = calc.sqrt(k / 520) * (R - 12)
    let a = k * 137.5deg
    let x = cx + calc.cos(a) * r
    let y = cy + calc.sin(a) * r
    // 避开视盘
    let in-disc = calc.pow((x - (cx - 120)) / 34, 2) + calc.pow((y - cy) / 60, 2) < 1
    // 中央凹内不放视杆，改用视锥
    let in-fovea = calc.pow((x - fx) / 95, 2) + calc.pow((y - fy) / 80, 2) < 1
    if not in-disc and not in-fovea {
      draw.circle(P(x, y), radius: 0.05, fill: rgb("#a05ab0"), stroke: 0.3pt + rgb("#5a2a66"))
    }
  }
  // 视锥细胞（蓝点）：集中分布于中央凹，其余区域零散
  for k in range(0, 110) {
    let r = calc.sqrt(k / 110) * 95
    let a = k * 137.5deg
    let x = fx + calc.cos(a) * r * 1.15
    let y = fy + calc.sin(a) * r * 0.95
    if calc.pow(x - cx, 2) + calc.pow(y - cy, 2) < (R - 10) * (R - 10) {
      draw.circle(P(x, y), radius: 0.06, fill: rgb("#4f9ad0"), stroke: 0.3pt + rgb("#1f4a70"))
    }
  }
  for k in range(0, 260) {
    let r = calc.sqrt(k / 260) * (R - 25)
    let a = k * 137.5deg + 40deg
    let x = cx + calc.cos(a) * r
    let y = cy + calc.sin(a) * r
    let in-disc = calc.pow((x - (cx - 120)) / 38, 2) + calc.pow((y - cy) / 64, 2) < 1
    let in-fovea = calc.pow((x - fx) / 98, 2) + calc.pow((y - fy) / 84, 2) < 1
    if not in-disc and not in-fovea {
      draw.circle(P(x, y), radius: 0.055, fill: rgb("#4f9ad0"), stroke: 0.3pt + rgb("#1f4a70"))
    }
  }

  // 标签
  T(P(105, 315), [视], size: 10.5pt, anchor: "start")
  T(P(105, 345), [盘], size: 10.5pt, anchor: "start")
  ARR(P(175, 330), P(cx - 140, cy), stroke: 0.9pt + black, scale: 0.45)
  T(P(1060, 320), [中央凹], size: 10.5pt, anchor: "start")
  ARR(P(1055, 325), P(fx + 60, fy), stroke: 0.9pt + black, scale: 0.45)

  // 图例
  draw.circle(P(970, 55), radius: 0.08, fill: rgb("#a05ab0"), stroke: 0.4pt + rgb("#5a2a66"))
  T(P(990, 55), [视杆细胞], size: 10.5pt, anchor: "start")
  draw.circle(P(970, 90), radius: 0.08, fill: rgb("#4f9ad0"), stroke: 0.4pt + rgb("#1f4a70"))
  T(P(990, 90), [视锥细胞], size: 10.5pt, anchor: "start")
})
