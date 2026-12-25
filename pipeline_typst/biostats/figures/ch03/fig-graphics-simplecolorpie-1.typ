// 图 3.37 —— 使用显式颜色向量的饼图（原图 480×480，base R 风格）
// 8 个等大小扇区按顺时针排列，颜色依次为黑、洋红、绿、蓝、青、紫、黄、灰；数字标签在图外。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 8 / W

#fig(W, H, u, P => {
  let cx = 240
  let cy = 235
  let R = 168
  // 从 12 点方向开始的 8 个 45° 扇区（屏幕坐标 y 向下，顺时针）
  let cols = (rgb("#000000"), rgb("#DC3C5C"), rgb("#63C84F"), rgb("#2E9BEF"), rgb("#29D9E0"), rgb("#C52CD4"), rgb("#F5BE1A"), rgb("#909090"))
  for i in range(8) {
    let a0 = -90 + i * 45
    let a1 = a0 + 45
    let pts = ((cx, cy),)
    for k in range(0, 19) {
      let a = (a0 + k * 45 / 18) * calc.pi / 180
      pts.push((cx + R * calc.cos(a), cy + R * calc.sin(a)))
    }
    ln(P, pts, closed: true, fill: cols.at(i), paint: black, sw: 1.8pt)
  }
  // 外部数字标签
  for i in range(8) {
    let am = (-90 + i * 45 + 22.5) * calc.pi / 180
    t(P, cx + (R + 26) * calc.cos(am), cy + (R + 26) * calc.sin(am), str(i + 1), size: 14pt, anchor: "center")
  }
}, size: 8pt)
