// 图 18.5 微管与有丝分裂纺锤体
#import "_kit.typ": *

// 纺锤体整体
#let spindle(P, cx, cy, rx, ry) = {
  // 外轮廓（两极稍尖的椭圆）
  oval(P(cx, cy), rx, ry, fill: none, color: black, lw: 2pt)
  // 极体（黑色短粗线）
  for s in (-1, 1) {
    let px = cx + s * (rx - 45)
    seg(P(px - 22, cy - 32), P(px + 10, cy + 10), lw: 8pt, color: black)
    seg(P(px + 22, cy + 40), P(px - 10, cy - 2), lw: 8pt, color: black)
    // 放射短线（中心粒周围）
    for k in range(5) {
      let a = (s * (k * 20 - 20) - 90) * 1deg
      seg(P(px + 42 * calc.cos(a), cy + 55 * calc.sin(a)), P(px + 66 * calc.cos(a), cy + 80 * calc.sin(a)), lw: 1.5pt, color: black)
    }
  }
  // 中体（中央黑点）
  circ(P(cx, cy), 7, fill: black)
  // 极间微管（从两极点发出、在中央相交/平行的直线）
  for k in range(-4, 5) {
    let yoff = k * 22
    let xl = cx - rx + 55
    let xr = cx + rx - 55
    seg(P(xl, cy + yoff * 0.55), P(cx, cy + yoff * 0.25), lw: 1.5pt, color: black)
    seg(P(cx, cy + yoff * 0.25), P(xr, cy + yoff * 0.55), lw: 1.5pt, color: black)
  }
  // 动原体微管（倾斜束）
  for s in (-1, 1) {
    for k in range(3) {
      let y0 = cy - 100 + k * 90
      seg(P(cx + s * 10, cy - 70 + k * 55), P(cx - s * (rx - 75), cy + s * 40), lw: 1.5pt, color: black)
    }
  }
}

#fig(1135, 783, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5080
  txtl(P(567, 22), ("微管 (MT) 和", "有丝分裂纺锤体"), size: fs(56), lh: 1.05, weight: "bold")
  txtl(P(760, 140), ("纺锤体微管组装位点", "（在动粒处）"), size: fs(40), lh: 1.05, weight: "bold")
  txt(P(250, 235), "着丝粒MT", size: fs(48), weight: "bold", rot: -8deg)
  spindle(P, 567, 410, 455, 155)
  // 染色体（三条）
  let chr(cx, cy, col, h) = {
    // 两条姐妹染色单体（小椭圆/弯曲）
    oval(P(cx - 8, cy - h * 0.2), 7, h * 0.42, fill: col, color: col, lw: 0.5pt)
    oval(P(cx + 8, cy + h * 0.2), 7, h * 0.42, fill: col, color: col, lw: 0.5pt)
    // 着丝粒点
    circ(P(cx - 8, cy + h * 0.1), 3, fill: rgb(160, 160, 160))
    circ(P(cx + 8, cy - h * 0.1), 3, fill: rgb(160, 160, 160))
  }
  chr(567, 320, rgb(235, 130, 20), 55)
  chr(567, 405, rgb(20, 130, 20), 52)
  chr(567, 500, rgb(235, 20, 170), 55)
  // 上下两条弯曲箭头（指向中央染色体）
  arrow(P(260, 250), P(450, 340), lw: 3pt, color: black, head: 14)
  arrow(P(760, 250), P(585, 295), lw: 3pt, color: black, head: 14)
  // 底部说明
  arrow(P(430, 610), P(505, 360), lw: 4pt, color: black, head: 16)
  arrow(P(455, 610), P(525, 500), lw: 4pt, color: black, head: 16)
  txtl(P(280, 610), ("动力蛋白电机", "推动极性微管", "分开，造成", "两极分开"), size: fs(44), lh: 1.02, weight: "bold")
  txt(P(280, 610), "动力蛋白", size: fs(44), weight: "bold", style: "italic")
  txt(P(280, 655), "推动", size: fs(44), weight: "bold")
  txt(P(280, 700), "极性微管", size: fs(44), weight: "bold", style: "italic")
  arrow(P(950, 610), P(900, 455), lw: 4pt, color: black, head: 16)
  txtl(P(760, 610), ("纺锤体微管位于", "中心粒", "拆卸、拉动", "染色体到两极"), size: fs(44), lh: 1.02, weight: "bold")
})
