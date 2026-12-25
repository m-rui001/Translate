// 图 9.10 喇叭天线的 3 dB 波束宽度与辐射方向图
// 上：E 面方向图；下：H 面方向图（归一化 dB 等值线）
#import "./_kit.typ": *
#fig(652, 741, 11.5, u => {
  // ================= 上：E 面（水平面）方向图 =================
  let cx = 320.0
  let cy = 150.0
  // 坐标轴
  arr(u, (cx - 190, cy), (cx + 200, cy), t: 0.6pt)
  arr(u, (cx, cy + 130), (cx, cy - 140), t: 0.6pt, scale: 0.4)
  // 角度刻度标注
  for (dx, lab) in ((-150, "0.5"), (-110, "0.4"), (-75, "0.3"), (-38, "0.2"), (0, "0.1"), (40, "0.1"), (75, "0.2"), (110, "0.3"), (150, "0.4"), (188, "0.5")) {
    txt(u, cx + dx, cy + 10, lab, size: 5pt)
  }
  txt(u, cx + 204, cy + 16, "[m]", size: 6pt, anchor: "left")
  // 3 dB 主瓣区域（浅蓝填充多边形）
  let lobe = ((cx - 135, cy - 82), (cx + 150, cy - 92), (cx + 130, cy + 78), (cx - 125, cy + 72))
  pl(u, lobe, close: true, fill: rgb("#cfe0f2"), stroke: 0.8pt + rgb("#1f4e9c"))
  // -3dB 虚线椭圆族
  for (sc, lab, ang) in ((1.0, "-3分贝", -14deg), (0.82, "-3分贝", -14deg)) {
    // 用多边形近似倾斜椭圆
    let pts = range(0, 60).map(i => {
      let t = i / 60.0 * 2 * calc.pi
      let ex = 175 * sc * calc.cos(t)
      let ey = 70 * sc * calc.sin(t)
      let a = -14deg
      (cx + ex * calc.cos(a) - ey * calc.sin(a), cy + ex * calc.sin(a) + ey * calc.cos(a))
    })
    curve(u, pts, stroke: 0.7pt + dgray, dash: (4pt, 2.5pt))
  }
  // 外层虚线（-3dB 轮廓）与最外轮廓
  for (sc, off) in ((1.25, 8), (1.38, 16)) {
    let pts = range(0, 60).map(i => {
      let t = i / 60.0 * 2 * calc.pi
      let ex = 175 * sc * calc.cos(t)
      let ey = 70 * sc * calc.sin(t)
      let a = -14deg
      (cx + ex * calc.cos(a) - ey * calc.sin(a), cy + ex * calc.sin(a) + ey * calc.cos(a))
    })
    curve(u, pts, stroke: 0.6pt + gray, dash: (3pt, 2.5pt))
  }
  txt(u, cx - 170, cy - 44, "-3分贝", size: 5.5pt)
  txt(u, cx + 88, cy - 100, "-3分贝", size: 5.5pt)
  txt(u, cx + 8, cy - 124, "0分贝", size: 5.5pt)
  txt(u, cx + 45, cy - 108, "-3分贝", size: 5.5pt)
  txt(u, cx - 105, cy + 40, "-3分贝", size: 5.5pt)
  // 蓝色主波束实线轮廓
  pl(u, lobe, close: true, stroke: 0.9pt + rgb("#1f4e9c"))
  // 0dB 轴线
  ln(u, (cx - 130, cy - 78), (cx + 146, cy - 88), stroke: 0.8pt + rgb("#1f4e9c"))
  // 3dB 区域图例
  rect(u, 405, 190, 435, 204, fill: rgb("#cfe0f2"), stroke: 0.5pt + rgb("#1f4e9c"))
  txt(u, 440, 197, "3dB区域", size: 6pt, anchor: "left")

  // ================= 下：H 面（垂直面）方向图 =================
  let cx2 = 320.0
  let cy2 = 540.0
  // 坐标轴
  arr(u, (cx2 - 160, cy2), (cx2 + 220, cy2), t: 0.6pt)
  arr(u, (cx2, cy2 + 150), (cx2, cy2 - 145), t: 0.6pt, scale: 0.4)
  for (dy, lab) in ((-135, "0.6"), (-108, "0.5"), (-80, "0.4"), (-54, "0.3"), (-27, "0.2"), (0, "0.1"), (27, "0.1"), (54, "0.2"), (80, "0.3"), (108, "0.4"), (135, "0.5"), (160, "0.6")) {
    txt(u, cx2 - 16, cy2 + dy, lab, size: 5pt, anchor: "right")
  }
  txt(u, cx2 + 14, cy2 - 150, "[m]", size: 6pt, anchor: "left")
  for (dx, lab) in ((-130, "0.5"), (-90, "0.4"), (-56, "0.3"), (-24, "0.2"), (0, "0.1"), (24, "0.1"), (56, "0.2"), (90, "0.3"), (130, "0.4"), (164, "0.5")) {
    txt(u, cx2 + dx, cy2 + 10, lab, size: 5pt)
  }
  // 3dB 主瓣浅蓝填充
  let lobe2 = ((cx2 - 104, cy2 - 70), (cx2 + 110, cy2 - 70), (cx2 + 176, cy2 + 44), (cx2 - 140, cy2 + 44))
  pl(u, lobe2, close: true, fill: rgb("#cfe0f2"), stroke: 0.8pt + rgb("#1f4e9c"))
  // 平面波前平行四边形（蓝色）
  pl(u, ((cx2 - 100, cy2 - 66), (cx2 + 190, cy2 - 88), (cx2 + 176, cy2 + 48), (cx2 - 128, cy2 + 40)), stroke: 0.9pt + rgb("#1f4e9c"), close: true)
  // 等值线虚线椭圆
  for (rx, ry, lab, yoff) in ((150, 68, "-3分贝", -18), (118, 56, "-6分贝", -36), (88, 44, "-10分贝", -52), (150, 68, "-3分贝", 18), (118, 56, "-6分贝", 36), (88, 44, "-10分贝", 52)) {
    let pts = range(0, 50).map(i => {
      let t = i / 50.0 * 2 * calc.pi
      (cx2 + rx * calc.cos(t), cy2 + (ry + 12) * calc.sin(t) * (if yoff < 0 { -1 } else { 1 }) * 0.9)
    })
    // 只画上下半弧
    let half = pts.slice(0, 26)
    curve(u, if yoff < 0 { pts.slice(25, 50) } else { pts.slice(0, 26) }, stroke: 0.6pt + gray, dash: (3pt, 2pt))
    txt(u, cx2 + rx - 4, cy2 + yoff, lab, size: 5.5pt, anchor: "left")
  }
  txt(u, cx2 + 12, cy2 - 30, "0分贝", size: 5.5pt)
  txt(u, cx2 + 12, cy2 + 34, "0分贝", size: 5.5pt)
  txt(u, cx2 + 68, cy2 + 28, "+3分贝", size: 5.5pt)
  txt(u, cx2 + 68, cy2 - 36, "-3分贝", size: 5.5pt)
  rect(u, 420, 668, 450, 682, fill: rgb("#cfe0f2"), stroke: 0.5pt + rgb("#1f4e9c"))
  txt(u, 456, 675, "3dB区域", size: 6pt, anchor: "left")
})
