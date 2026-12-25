// 图 12.1 噪声源—耦合路径—受扰设备（接收器）三要素框图
#import "./_kit.typ": *
#fig(483, 83, 12.0, u => {
  let dk = rgb("#3a3a3a")
  let box(x0, y0, x1, y1, lines) = {
    rect(u, x0, y0, x1, y1, fill: dk, stroke: none)
    for (i, ln_) in lines.enumerate() {
      txt(u, (x0 + x1) / 2, (y0 + y1) / 2 - 9 + i * 18, ln_, size: 8pt, fill: white)
    }
  }
  box(8, 24, 126, 72, ("源", "噪声"))
  box(156, 24, 270, 72, ("耦合", "路径"))
  box(300, 24, 430, 72, ("接收器", "（受害设备）"))
  arr(u, (128, 48), (154, 48), col: dk, t: 2.0pt, scale: 0.7)
  arr(u, (272, 48), (298, 48), col: dk, t: 2.0pt, scale: 0.7)
})
