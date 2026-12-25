// 图 14.3 多层 PCB 接地平面上的低频与高频回流路径（Via 1/Via 2）
#import "./_kit.typ": *
#fig(655, 171, 12.5, u => {
  let bc = rgb("#1f4e9c")
  let flow(x0, y0, x1, y1, lab) = {
    rect(u, x0, y0, x1, y1, fill: white, stroke: 0.9pt + ink)
    txt(u, x0 + 8, y0 + 12, "具有至少一个实心接地层的多层 PCB", size: 6pt, anchor: "left")
    // 源
    circ(u, x0 + 44, y0 + 62, 13, stroke: 0.8pt + ink)
    curve(u, ((x0 + 38, y0 + 64), (x0 + 42, y0 + 58), (x0 + 47, y0 + 58), (x0 + 51, y0 + 64)), stroke: 0.7pt + ink)
    txt(u, x0 + 60, y0 + 58, "$V_\\text{source}$", size: 5.5pt, anchor: "left")
    // 负载
    rect(u, x1 - 44, y0 + 46, x1 - 32, y0 + 78, fill: white, stroke: 0.8pt + ink)
    txt(u, x1 - 54, y0 + 58, "$Z_\\text{load}$", size: 5.5pt, anchor: "right")
    // 连线
    ln(u, (x0 + 44, y0 + 49), (x0 + 44, y0 + 32), stroke: 0.8pt + ink)
    ln(u, (x0 + 44, y0 + 32), (x1 - 38, y0 + 32), stroke: 0.8pt + ink)
    ln(u, (x1 - 38, y0 + 32), (x1 - 38, y0 + 46), stroke: 0.8pt + ink)
    arr(u, ((x0 + x1) / 2, y0 + 32), ((x0 + x1) / 2 + 12, y0 + 32), t: 0.6pt, scale: 0.3)
    txt(u, (x0 + x1) / 2 + 4, y0 + 25, "$I_\\text{forward}$", size: 5pt)
    // 过孔
    ln(u, (x0 + 44, y0 + 75), (x0 + 44, y0 + 96), stroke: 0.8pt + ink)
    circ(u, x0 + 44, y0 + 96, 6, stroke: 0.8pt + ink)
    txt(u, x0 + 28, y0 + 88, "经 1", size: 5.5pt)
    ln(u, (x1 - 38, y0 + 78), (x1 - 38, y0 + 96), stroke: 0.8pt + ink)
    circ(u, x1 - 38, y0 + 96, 6, stroke: 0.8pt + ink)
    txt(u, x1 - 60, y0 + 86, "途径2", size: 5.5pt)
    lab
  }
  // 左面板：低频回流（下方虚线环路）
  flow(8, 36, 306, 158, {
    let pts = ((54, 132), (84, 146), (130, 152), (180, 152), (228, 146), (262, 132))
    curve(u, pts, stroke: 1.2pt + bc, dash: (4pt, 3pt))
    txt(u, 162, 142, "$I_\\text{return LF}$", size: 5.5pt, fill: bc)
    arr(u, (104, 149), (128, 151), col: bc, t: 0.8pt, scale: 0.35)
  })
  // 右面板：高频回流（紧贴走线回路）
  flow(346, 36, 644, 158, {
    curve(u, ((392, 58), (404, 40), (424, 32), (524, 32), (552, 40), (562, 60)), stroke: 1.2pt + bc, dash: (4pt, 3pt))
    arr(u, (420, 34), (446, 32), col: bc, t: 0.8pt, scale: 0.35)
    txt(u, 398, 68, "$I_\\text{return,HF}$", size: 5.5pt, fill: bc)
    arr(u, (420, 80), (420, 96), col: bc, t: 0.8pt, scale: 0.35)
  })
})
