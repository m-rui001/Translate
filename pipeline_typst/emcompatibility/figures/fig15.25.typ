// 图 15.25 保护器件选型五步流程图（工作电压、耐压、能量/峰值电流、并联电容、寿命）
#import "./_kit.typ": *
#fig(752, 672, 11.5, u => {
  let dk = rgb("#333333")
  let boxes = (
    ("1. 确定最大**工作电压** $V$ [V].", "$V_\"operation\" < V_\"standoff\"$"),
    ("2.确定**最大耐压** $V$ [V].", "$V_\"clamp\" < V_\"damage\" ,   V_\"trigger\" < V_\"damage\"$"),
    ("3. 确定**能量吸收** $E$ [J]，**峰值电流** $I$ [A].", "$E_\"pulse\" < E_\"absorption\" ,   I_\"pulse-peak\" < I_\"max\"$"),
    ("4. 确定**最大并联电容** $C$ [F].", "$C_\"shunt\" < C_\"max\"$"),
    ("5. 确定**寿命**要求（瞬态脉冲 $n$).", "$n_\"expected\" < n_\"max\"$"),
  )
  for (i, b) in boxes.enumerate() {
    let y0 = 18 + i * 128
    rect(u, 56, y0, 720, y0 + 84, fill: white, stroke: 1.0pt + dk)
    txt(u, 72, y0 + 28, b.at(0), size: 9.5pt, anchor: "left")
    txt(u, 72, y0 + 62, b.at(1), size: 9pt, anchor: "left")
    if i < 4 {
      arr(u, (390, y0 + 84), (390, y0 + 124), t: 1.2pt, scale: 0.45)
    }
  }
})
