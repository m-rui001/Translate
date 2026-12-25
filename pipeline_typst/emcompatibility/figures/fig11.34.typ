// 图 11.34 环形磁芯共模/差模磁通与等效电感
// 上：共模（磁通相加）；下：差模（磁通相减）
#import "./_kit.typ": *
#fig(566, 411, 12.0, u => {
  let blue = rgb("#1f4e9c")
  let gray = rgb("#9a9a9a")
  // 环形磁芯通用绘制
  let toroid(cx, cy) = {
    circ(u, cx, cy, 68, fill: rgb("#eeeeee"), stroke: 3.0pt + gray)
    circ(u, cx, cy, 44, fill: white, stroke: 3.0pt + gray)
    // 磁芯上的蓝色绕组（左右两侧弧线）
    for k in (-1, 1) {
      let rx = cx + k * 56
      curve(u, ((rx - 8, cy - 44), (rx + 10, cy - 30), (rx + 12, cy - 8), (rx, cy + 12)), stroke: 1.6pt + blue)
      curve(u, ((rx - 12, cy - 14), (rx + 4, cy), (rx - 4, cy + 22), (rx - 16, cy + 40)), stroke: 1.6pt + blue)
    }
  }
  // ---------- 上：共模 ----------
  let cy1 = 96.0
  toroid(112, cy1)
  // 两路电流连入
  arr(u, (10, cy1 - 30), (74, cy1 - 30), t: 0.8pt)
  arr(u, (10, cy1 + 30), (74, cy1 + 30), t: 0.8pt)
  arr(u, (150, cy1 - 30), (215, cy1 - 30), t: 0.8pt)
  arr(u, (150, cy1 + 30), (215, cy1 + 30), t: 0.8pt)
  txt(u, 12, cy1 - 44, "$I_\"CM\" \\/ 2$", size: 7pt, anchor: "left")
  txt(u, 12, cy1 + 48, "$I_\"CM\" \\/ 2$", size: 7pt, anchor: "left")
  txt(u, 8, cy1 - 8, "共模电流", size: 6.5pt, anchor: "left")
  // 内部磁通
  txt(u, 112, cy1 - 22, "$Phi_\"1CM\"$", size: 7pt)
  txt(u, 112, cy1 + 22, "$Phi_\"2CM\"$", size: 7pt)
  // 等效电感框
  txt(u, 250, cy1 - 8, "理想： $L_1 = L_2 = M_12 = M_21$", size: 6.5pt, anchor: "left")
  arr(u, (346, cy1 + 4), (376, cy1 + 4), t: 0.7pt)
  rect(u, 376, cy1 - 22, 508, cy1 + 8, fill: rgb("#2f6fa8"), stroke: 0.8pt + ink)
  txt(u, 442, cy1 - 7, "$L = L_1 + M_12 = 2 L_1$", size: 6.5pt, fill: white)
  rect(u, 376, cy1 + 22, 508, cy1 + 52, fill: rgb("#2f6fa8"), stroke: 0.8pt + ink)
  txt(u, 442, cy1 + 37, "$L = L_2 + M_21 = 2 L_2$", size: 6.5pt, fill: white)
  arr(u, (230, cy1 - 30), (252, cy1 - 16), t: 0.7pt)
  txt(u, 230, cy1 - 40, "$I_\"CM\" \\/ 2$", size: 6.5pt)
  txt(u, 230, cy1 + 54, "$I_\"CM\" \\/ 2$", size: 6.5pt)

  // ---------- 下：差模 ----------
  let cy2 = 316.0
  toroid(112, cy2)
  arr(u, (10, cy2 - 30), (74, cy2 - 30), t: 0.8pt)
  arr(u, (74, cy2 + 30), (10, cy2 + 30), t: 0.8pt)
  arr(u, (150, cy2 - 30), (215, cy2 - 30), t: 0.8pt)
  arr(u, (215, cy2 + 30), (150, cy2 + 30), t: 0.8pt)
  txt(u, 12, cy2 - 44, "$I_\"DM\"$", size: 7pt, anchor: "left")
  txt(u, 12, cy2 + 48, "$I_\"DM\"$", size: 7pt, anchor: "left")
  txt(u, 8, cy2 - 8, "差模电流", size: 6.5pt, anchor: "left")
  txt(u, 112, cy2 - 22, "$Phi_\"1DM\"$", size: 7pt)
  txt(u, 112, cy2 + 22, "$Phi_\"2DM\"$", size: 7pt)
  txt(u, 250, cy2 - 8, "理想： $L_1 = L_2 = M_12 = M_21$", size: 6.5pt, anchor: "left")
  arr(u, (346, cy2 + 4), (376, cy2 + 4), t: 0.7pt)
  rect(u, 376, cy2 - 22, 508, cy2 + 8, fill: rgb("#2f6fa8"), stroke: 0.8pt + ink)
  txt(u, 442, cy2 - 7, "$L = L_1 - M_12 = 0$", size: 6.5pt, fill: white)
  rect(u, 376, cy2 + 22, 508, cy2 + 52, fill: rgb("#2f6fa8"), stroke: 0.8pt + ink)
  txt(u, 442, cy2 + 37, "$L = L_2 - M_21 = 0$", size: 6.5pt, fill: white)
  arr(u, (230, cy2 - 30), (252, cy2 - 16), t: 0.7pt)
  txt(u, 240, cy2 - 40, "$I_\"DM\"$", size: 6.5pt)
  txt(u, 240, cy2 + 54, "$I_\"DM\"$", size: 6.5pt)
})
