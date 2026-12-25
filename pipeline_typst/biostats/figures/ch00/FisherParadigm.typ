// 图 1 —— R.A. Fisher 假设检验范式流程图（原图 846×1606，透明底按白底重绘）
// 流程：Biological Question? → 假设 H₀ → 设计实验 → 收集数据
//       → 计算 p 值 → 结论；箭头为原图的喇叭状宽尾实心箭头。
#import "/figures/_vec_common.typ": *
#let W = 846
#let H = 1606
#let u = 10 / W // 成品宽 10cm

// 喇叭状实心箭头：上端宽 wtop，凹弧收束到细杆，再展开成三角形箭头
#let funnel(P, cx, y0, y1, wtop: 88, stem: 9, hw: 30) = {
  let ys = y0 + (y1 - y0) * 0.74 // 箭头翼起点
  let pts = ()
  // 左侧凹弧：从 (cx - wtop, y0) 经控制点 (cx - 4, y0 + 0.35*(ys-y0)) 到 (cx - stem, ys)
  for k in range(13) {
    let s = k / 12
    let x = (1 - s) * (1 - s) * (cx - wtop) + 2 * (1 - s) * s * (cx - 6) + s * s * (cx - stem)
    let y = (1 - s) * (1 - s) * y0 + 2 * (1 - s) * s * (y0 + 0.30 * (ys - y0)) + s * s * ys
    pts.push((x, y))
  }
  pts.push((cx - hw, ys))
  pts.push((cx, y1))
  pts.push((cx + hw, ys))
  for k in range(13) {
    let s = 1 - k / 12
    let x = (1 - s) * (1 - s) * (cx + wtop) + 2 * (1 - s) * s * (cx + 6) + s * s * (cx + stem)
    let y = (1 - s) * (1 - s) * y0 + 2 * (1 - s) * s * (y0 + 0.30 * (ys - y0)) + s * s * ys
    pts.push((x, y))
  }
  ln(P, pts, closed: true, fill: black, paint: none)
}

#fig(W, H, u, P => {
  let f = ("Times New Roman", "Noto Serif SC")
  // 六个步骤文字
  t(P, 423, 52, "生物学问题？", size: 22pt, anchor: "center", fill: black)
  t(P, 423, 350, "假设 H₀", size: 22pt, anchor: "center")
  t(P, 423, 655, "设计实验", size: 22pt, anchor: "center")
  t(P, 423, 955, "收集数据", size: 22pt, anchor: "center")
  t(P, 423, 1255, "计算 p 值", size: 22pt, anchor: "center")
  t(P, 423, 1545, "结论", size: 22pt, anchor: "center")
  // 五支锥形箭头
  funnel(P, 405, 92, 300)
  funnel(P, 405, 400, 610)
  funnel(P, 405, 705, 905)
  funnel(P, 405, 1005, 1205)
  funnel(P, 405, 1305, 1500)
}, font: ("Times New Roman", "Noto Serif SC"))
