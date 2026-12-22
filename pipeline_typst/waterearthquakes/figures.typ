// ============================================================
//  《水与地震》插图：CeTZ 重绘示意图 + 原书位图映射
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------- 图 1.2：峰值动态与静态库仑应力变化随距离的变化 ----------
#let fig-1-2() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(25), thickness: 0.65pt))
  let arr = (mark: (end: "stealth", scale: 0.6))
  let darr = (mark: (end: "stealth", scale: 0.5), mark2: (start: "stealth", scale: 0.5))
  let dash = (dash: "dashed", thickness: 0.55pt, paint: luma(90))
  // 坐标基线与四条波形（自上而下：远场 → 近场）
  let x0 = 1.05
  let x1 = 6.55
  let ys = (5.05, 3.45, 1.85, 0.30)
  // 距离轴
  line((0.28, 0.05), (0.28, 5.75), ..arr)
  content((0.28, 6.02), text(size: 8pt)[距断层的距离], anchor: "center")
  // 时间轴
  content((3.8, -0.18), text(size: 8.5pt)[时间（秒）], anchor: "center")
  // 各道基线
  for y in ys {
    line((x0, y), (x1, y), ..arr)
    content((x0 - 0.08, y + 0.02), text(size: 6.8pt)[$Delta$CFS], anchor: "east")
  }
  // 第 1 道（最上，远场）：静态变化为 0，动态峰值显著
  let pts1 = ((x0, ys.at(0)), (4.05, ys.at(0)), (4.20, ys.at(0) + 0.06), (4.28, ys.at(0) - 0.14),
    (4.36, ys.at(0) + 0.30), (4.44, ys.at(0) - 0.38), (4.52, ys.at(0) + 0.45), (4.60, ys.at(0) - 0.42),
    (4.68, ys.at(0) + 0.20), (4.76, ys.at(0) - 0.08), (4.86, ys.at(0) + 0.03), (5.0, ys.at(0)), (x1, ys.at(0)))
  line(..pts1)
  line((4.20, ys.at(0) + 0.55), (x1, ys.at(0) + 0.55), ..dash)
  line((4.46, ys.at(0) + 0.55), (4.46, ys.at(0)), ..darr)
  content((4.30, ys.at(0) + 0.78), text(size: 7.2pt)[峰值 $Delta$CFS(t)（>0）], anchor: "center")
  line((5.55, ys.at(0)), (5.55, ys.at(0) + 0.08), ..darr)
  content((5.78, ys.at(0) + 0.14), text(size: 7.2pt)[$Delta$CFS（=0）], anchor: "center")
  // 第 2 道：静态变化为负
  let y2 = ys.at(1)
  let pts2 = ((x0, y2), (3.75, y2), (3.95, y2 - 0.12), (4.05, y2 - 0.20), (4.15, y2 + 0.10),
    (4.25, y2 + 0.32), (4.33, y2 - 0.45), (4.41, y2 + 0.62), (4.49, y2 - 0.72), (4.57, y2 + 0.30),
    (4.65, y2 - 0.18), (4.73, y2 + 0.08), (4.85, y2 - 0.03), (5.0, y2 - 0.22), (x1, y2 - 0.22))
  line(..pts2)
  line((4.2, y2 + 0.62), (x1, y2 + 0.62), ..dash)
  line((4.15, y2 + 0.62), (4.15, y2), ..darr)
  content((3.65, y2 + 0.80), text(size: 7.2pt)[峰值 $Delta$CFS(t)（>0）], anchor: "center")
  line((5.55, y2 - 0.22), (5.55, y2), ..darr)
  content((5.82, y2 - 0.48), text(size: 7.2pt)[$Delta$CFS（#("<0")）], anchor: "center")
  // 第 3 道：静态变化为正，动态峰值较小
  let y3 = ys.at(2)
  let pts3 = ((x0, y3), (3.05, y3), (3.18, y3 + 0.35), (3.30, y3 + 0.58), (3.42, y3 + 0.30),
    (3.54, y3 - 0.25), (3.64, y3 + 0.48), (3.74, y3 - 0.18), (3.86, y3 + 0.48), (3.98, y3 + 0.40),
    (4.12, y3 + 0.38), (4.3, y3 + 0.36), (x1, y3 + 0.36))
  line(..pts3)
  line((3.30, y3 + 0.62), (x1, y3 + 0.62), ..dash)
  line((3.30, y3 + 0.62), (3.30, y3), ..darr)
  content((2.85, y3 + 0.78), text(size: 7.2pt)[峰值 $Delta$CFS(t)（>0）], anchor: "center")
  line((5.55, y3), (5.55, y3 + 0.36), ..darr)
  content((5.86, y3 + 0.62), text(size: 7.2pt)[$Delta$CFS（>0）], anchor: "center")
  // 第 4 道（最下，近场）：强脉冲，静态变化为正
  let y4 = ys.at(3)
  let pts4 = ((x0, y4), (1.60, y4), (1.75, y4 + 0.10), (1.88, y4 + 0.12), (1.98, y4 - 0.70),
    (2.08, y4 + 0.58), (2.16, y4 + 0.40), (2.24, y4 + 0.38), (2.36, y4 + 0.36), (x1, y4 + 0.36))
  line(..pts4)
  line((1.60, y4 + 0.78), (x1, y4 + 0.78), ..dash)
  line((1.60, y4 + 0.78), (1.60, y4), ..darr)
  content((1.35, y4 + 1.02), text(size: 7.2pt)[峰值 $Delta$CFS(t)（>0）], anchor: "center")
  line((5.55, y4), (5.55, y4 + 0.36), ..darr)
  content((5.86, y4 + 0.60), text(size: 7.2pt)[$Delta$CFS（>0）], anchor: "center")
})

// ---------- CeTZ 图登记表 ----------
#let _fig-cetz = (
  "1.2": fig-1-2,
)

// ---------- 原书位图映射（按图号；紧边界原图）----------
#let _fig-img-map = (
  "1.1": ("figures/fig-1-1.png", 63.8%),
  "2.1": ("figures/fig-2-1.png", 63.8%),
  "3.1": ("figures/fig-3-1.png", 81.8%),
  "3.2": ("figures/fig-3-2.png", 63.7%),
  "3.3": ("figures/fig-3-3.png", 81.5%),
  "3.4": ("figures/fig-3-4.png", 81.5%),
  "3.5": ("figures/fig-3-5.png", 81.5%),
  "3.6": ("figures/fig-3-6.png", 53.3%),
  "3.7": ("figures/fig-3-7.png", 63.8%),
  "3.8": ("figures/fig-3-8.png", 53.2%),
  "3.9": ("figures/fig-3-9.png", 63.7%),
  "3.10": ("figures/fig-3-10.png", 81.5%),
  "3.11": ("figures/fig-3-11.png", 63.8%),
  "3.12": ("figures/fig-3-12.png", 53.3%),
  "3.13": ("figures/fig-3-13.png", 81.5%),
  "3.14": ("figures/fig-3-14.png", 70.9%),
  "3.15": ("figures/fig-3-15.png", 81.6%),
  "3.16": ("figures/fig-3-16.png", 64.1%),
  "3.17": ("figures/fig-3-17.png", 63.8%),
  "3.18": ("figures/fig-3-18.png", 81.6%),
  "4.1": ("figures/fig-4-1.png", 81.6%),
  "4.2": ("figures/fig-4-2.png", 63.8%),
  "4.3": ("figures/fig-4-3.png", 70.9%),
  "4.4": ("figures/fig-4-4.png", 81.6%),
  "4.5": ("figures/fig-4-5.png", 81.7%),
  "4.6": ("figures/fig-4-6.png", 81.6%),
  "4.7": ("figures/fig-4-7.png", 81.6%),
  "4.8": ("figures/fig-4-8.png", 64.0%),
  "4.9": ("figures/fig-4-9.png", 81.6%),
  "4.10": ("figures/fig-4-10.png", 81.2%),
  "4.11": ("figures/fig-4-11.png", 42.6%),
  "4.12": ("figures/fig-4-12.png", 81.6%),
  "5.1": ("figures/fig-5-1.png", 81.6%),
  "5.2": ("figures/fig-5-2.png", 63.8%),
  "5.3": ("figures/fig-5-3.png", 81.6%),
  "5.4": ("figures/fig-5-4.png", 81.6%),
  "5.5": ("figures/fig-5-5.png", 81.5%),
  "5.6": ("figures/fig-5-6.png", 80.0%),
  "5.7": ("figures/fig-5-7.png", 53.2%),
  "5.8": ("figures/fig-5-8.png", 64.0%),
  "5.9": ("figures/fig-5-9.png", 53.3%),
  "5.10": ("figures/fig-5-10.png", 42.6%),
  "5.11": ("figures/fig-5-11.png", 81.6%),
  "5.12": ("figures/fig-5-12.png", 81.6%),
  "5.13": ("figures/fig-5-13.png", 81.6%),
  "5.14": ("figures/fig-5-14.png", 63.8%),
  "5.15": ("figures/fig-5-15.png", 53.3%),
  "5.16": ("figures/fig-5-16.png", 74.5%),
  "5.17": ("figures/fig-5-17.png", 64.2%),
  "5.18": ("figures/fig-5-18.png", 81.6%),
  "5.19": ("figures/fig-5-19.png", 81.6%),
  "5.20": ("figures/fig-5-20.png", 63.8%),
  "5.21": ("figures/fig-5-21.png", 81.6%),
  "5.22": ("figures/fig-5-22.png", 63.8%),
  "5.23": ("figures/fig-5-23.png", 63.8%),
  "5.24": ("figures/fig-5-24.png", 81.7%),
  "5.25": ("figures/fig-5-25.png", 81.6%),
  "5.26": ("figures/fig-5-26.png", 81.2%),
  "5.27": ("figures/fig-5-27.png", 81.6%),
  "5.28": ("figures/fig-5-28.png", 81.1%),
  "5.29": ("figures/fig-5-29.png", 81.6%),
  "5.30": ("figures/fig-5-30.png", 81.6%),
  "5.31": ("figures/fig-5-31.png", 81.6%),
  "5.32": ("figures/fig-5-32.png", 81.6%),
  "5.33": ("figures/fig-5-33.png", 81.7%),
  "5.34": ("figures/fig-5-34.png", 81.6%),
  "5.35": ("figures/fig-5-35.png", 81.6%),
  "5.36": ("figures/fig-5-36.png", 81.6%),
  "5.37": ("figures/fig-5-37.png", 81.6%),
  "5.38": ("figures/fig-5-38.png", 53.2%),
  "5.39": ("figures/fig-5-39.png", 81.6%),
  "5.40": ("figures/fig-5-40.png", 53.3%),
  "5.41": ("figures/fig-5-41.png", 67.2%),
  "6.1": ("figures/fig-6-1.png", 81.6%),
  "6.2": ("figures/fig-6-2.png", 63.8%),
  "6.3": ("figures/fig-6-3.png", 53.3%),
  "6.4": ("figures/fig-6-4.png", 81.6%),
  "6.5": ("figures/fig-6-5.png", 63.8%),
  "6.6": ("figures/fig-6-6.png", 81.6%),
  "6.7": ("figures/fig-6-7.png", 53.3%),
  "6.8": ("figures/fig-6-8.png", 53.2%),
  "6.9": ("figures/fig-6-9.png", 81.6%),
  "6.10": ("figures/fig-6-10.png", 50.0%),
  "6.11": ("figures/fig-6-11.png", 81.6%),
  "6.12": ("figures/fig-6-12.png", 53.3%),
  "6.13": ("figures/fig-6-13.png", 63.8%),
  "6.14": ("figures/fig-6-14.png", 81.6%),
  "6.15": ("figures/fig-6-15.png", 63.8%),
  "6.16": ("figures/fig-6-16.png", 81.6%),
  "6.17": ("figures/fig-6-17.png", 53.3%),
  "6.18": ("figures/fig-6-18.png", 81.6%),
  "6.19": ("figures/fig-6-19.png", 81.6%),
  "6.20": ("figures/fig-6-20.png", 81.6%),
  "6.21": ("figures/fig-6-21.png", 81.6%),
  "7.1": ("figures/fig-7-1.png", 81.6%),
  "7.2": ("figures/fig-7-2.png", 81.6%),
  "7.3": ("figures/fig-7-3.png", 57.9%),
  "7.4": ("figures/fig-7-4.png", 81.6%),
  "7.5": ("figures/fig-7-5.png", 82.0%),
  "7.6": ("figures/fig-7-6.png", 81.6%),
  "7.7": ("figures/fig-7-7.png", 81.6%),
  "7.8": ("figures/fig-7-8.png", 64.2%),
  "7.9": ("figures/fig-7-9.png", 81.6%),
  "7.10": ("figures/fig-7-10.png", 63.8%),
  "7.11": ("figures/fig-7-11.png", 63.8%),
  "7.12": ("figures/fig-7-12.png", 63.8%),
  "7.13": ("figures/fig-7-13.png", 42.6%),
  "7.14": ("figures/fig-7-14.png", 81.6%),
  "7.15": ("figures/fig-7-15.png", 42.6%),
  "7.16": ("figures/fig-7-16.png", 63.8%),
  "7.17": ("figures/fig-7-17.png", 63.8%),
  "7.18": ("figures/fig-7-18.png", 81.6%),
  "7.19": ("figures/fig-7-19.png", 63.8%),
  "7.20": ("figures/fig-7-20.png", 81.6%),
  "8.1": ("figures/fig-8-1.png", 81.6%),
  "8.2": ("figures/fig-8-2.png", 81.7%),
  "8.3": ("figures/fig-8-3.png", 81.6%),
  "8.4": ("figures/fig-8-4.png", 81.6%),
  "8.5": ("figures/fig-8-5.png", 71.0%),
  "8.6": ("figures/fig-8-6.png", 70.9%),
  "8.7": ("figures/fig-8-7.png", 81.6%),
  "8.8": ("figures/fig-8-8.png", 81.6%),
  "8.9": ("figures/fig-8-9.png", 81.7%),
  "8.10": ("figures/fig-8-10.png", 70.9%),
  "8.11": ("figures/fig-8-11.png", 81.5%),
  "8.12": ("figures/fig-8-12.png", 53.3%),
  "8.13": ("figures/fig-8-13.png", 71.0%),
  "8.14": ("figures/fig-8-14.png", 53.2%),
  "8.15": ("figures/fig-8-15.png", 53.2%),
  "8.16": ("figures/fig-8-16.png", 81.7%),
  "8.17": ("figures/fig-8-17.png", 42.6%),
  "9.1": ("figures/fig-9-1.png", 81.6%),
  "9.2": ("figures/fig-9-2.png", 81.6%),
  "9.3": ("figures/fig-9-3.png", 81.6%),
  "9.4": ("figures/fig-9-4.png", 81.6%),
  "9.5": ("figures/fig-9-5.png", 81.5%),
  "9.6": ("figures/fig-9-6.png", 81.6%),
  "9.7": ("figures/fig-9-7.png", 64.0%),
  "9.8": ("figures/fig-9-8.png", 70.9%),
  "9.9": ("figures/fig-9-9.png", 75.4%),
  "9.10": ("figures/fig-9-10.png", 70.9%),
  "9.11": ("figures/fig-9-11.png", 70.9%),
  "9.12": ("figures/fig-9-12.png", 70.3%),
  "9.13": ("figures/fig-9-13.png", 81.6%),
  "9.14": ("figures/fig-9-14.png", 81.5%),
  "9.15": ("figures/fig-9-15.png", 53.3%),
  "9.16": ("figures/fig-9-16.png", 81.6%),
  "9.17": ("figures/fig-9-17.png", 70.9%),
  "10.1": ("figures/fig-10-1.png", 81.5%),
  "10.2": ("figures/fig-10-2.png", 81.7%),
  "10.3": ("figures/fig-10-3.png", 53.2%),
  "10.4": ("figures/fig-10-4.png", 63.7%),
  "11.1": ("figures/fig-11-1.png", 81.5%),
  "11.2": ("figures/fig-11-2.png", 53.3%),
  "11.3": ("figures/fig-11-3.png", 53.3%),
  "11.4": ("figures/fig-11-4.png", 63.8%),
  "11.5": ("figures/fig-11-5.png", 81.6%),
  "11.6": ("figures/fig-11-6.png", 81.5%),
  "11.7": ("figures/fig-11-7.png", 81.5%),
  "11.8": ("figures/fig-11-8.png", 53.2%),
  "11.9": ("figures/fig-11-9.png", 81.5%),
  "11.10": ("figures/fig-11-10.png", 53.2%),
  "11.11": ("figures/fig-11-11.png", 53.2%),
  "11.12": ("figures/fig-11-12.png", 53.2%),
  "11.13": ("figures/fig-11-13.png", 81.5%),
  "11.14": ("figures/fig-11-14.png", 81.6%),
  "11.15": ("figures/fig-11-15.png", 63.8%),
  "12.1": ("figures/fig-12-1.png", 81.6%),
  "12.2": ("figures/fig-12-2.png", 63.8%),
  "12.3": ("figures/fig-12-3.png", 53.2%),
  "12.4": ("figures/fig-12-4.png", 53.2%),
  "12.5": ("figures/fig-12-5.png", 63.8%),
  "12.6": ("figures/fig-12-6.png", 81.5%),
  "12.7": ("figures/fig-12-7.png", 38.9%),
  "12.8": ("figures/fig-12-8.png", 81.6%),
  "13.1": ("figures/fig-13-1.png", 81.6%),
  "13.2": ("figures/fig-13-2.png", 81.5%),
  "13.3": ("figures/fig-13-3.png", 81.5%),
  "13.4": ("figures/fig-13-4.png", 53.2%),
  "13.5": ("figures/fig-13-5.png", 53.2%),
  "13.6": ("figures/fig-13-6.png", 53.3%),
  "13.7": ("figures/fig-13-7.png", 63.8%),
  "13.8": ("figures/fig-13-8.png", 63.8%),
  "13.9": ("figures/fig-13-9.png", 53.3%),
  "13.10": ("figures/fig-13-10.png", 42.5%),
  "13.11": ("figures/fig-13-11.png", 81.6%),
  "14.1": ("figures/fig-14-1.png", 70.9%),
  "14.2": ("figures/fig-14-2.png", 63.8%),
  "14.3": ("figures/fig-14-3.png", 53.2%),
  "14.4": ("figures/fig-14-4.png", 53.2%),
)
