// 图 18.6 动态纺锤体的微激光切断实验
#import "_kit.typ": *

#let spindle_s(P, cx, cy, rx, ry, chr_y, cut) = {
  oval(P(cx, cy), rx, ry, fill: none, color: black, lw: 1.8pt)
  for s in (-1, 1) {
    let px = cx + s * (rx - 45)
    seg(P(px - 20, cy - 26), P(px + 9, cy + 9), lw: 7pt, color: black)
    seg(P(px + 20, cy + 33), P(px - 9, cy - 2), lw: 7pt, color: black)
    for k in range(4) {
      let a = (s * (k * 22 - 33) - 90) * 1deg
      seg(P(px + 38 * calc.cos(a), cy + 48 * calc.sin(a)), P(px + 58 * calc.cos(a), cy + 70 * calc.sin(a)), lw: 1.2pt, color: black)
    }
  }
  circ(P(cx, cy), 6, fill: black)
  for k in range(-4, 5) {
    let yoff = k * 20
    let xl = cx - rx + 50
    let xr = cx + rx - 50
    seg(P(xl, cy + yoff * 0.55), P(cx, cy + yoff * 0.25), lw: 1.4pt, color: black)
    seg(P(cx, cy + yoff * 0.25), P(xr, cy + yoff * 0.55), lw: 1.4pt, color: black)
  }
  for s in (-1, 1) {
    for k in range(3) {
      if cut and s == 1 and k == 0 { continue }
      seg(P(cx + s * 10, cy - 75 + k * 55), P(cx - s * (rx - 70), cy + s * 36), lw: 1.4pt, color: black)
    }
  }
  // 染色体
  let chr(cy2, col, xoff) = {
    oval(P(cx - 8 + xoff, cy2 - 10), 7, 22, fill: col, color: col, lw: 0.5pt)
    oval(P(cx + 8 + xoff, cy2 + 10), 7, 22, fill: col, color: col, lw: 0.5pt)
  }
  chr(cy - 105, rgb(235, 130, 20), 0)
  chr(cy - 30, rgb(20, 130, 20), 0)
  chr(cy + 95, chr_y, 0)
}

#fig(1012, 1231, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7513
  txt(P(506, 42), "动态有丝分裂纺锤体", size: fs(52), weight: "bold", style: "italic")
  // 顶部说明
  txtl(P(680, 100), ("极性", "微管"), size: fs(42), lh: 1.05, weight: "bold", style: "italic")
  arrow(P(700, 175), P(535, 230), lw: 3pt, color: black, head: 14)
  txtl(P(80, 465), ("动粒", "微管"), size: fs(42), lh: 1.05, weight: "bold", style: "italic")
  // 三个纺锤体
  spindle_s(P, 455, 300, 350, 125, rgb(235, 20, 200), false)
  arrow(P(250, 320), P(345, 220), lw: 2.5pt, color: black, head: 12)
  arrow(P(260, 415), P(345, 390), lw: 2.5pt, color: black, head: 12)
  // 第二个（激光切割）
  spindle_s(P, 455, 665, 350, 125, rgb(235, 20, 200), true)
  // 微激光束（灰色斜管 + 红线）
  poly((P(650, 510), P(700, 530), P(800, 615), P(760, 660)), close: true, fill: rgb(220, 220, 220), color: black, lw: 1.5pt)
  seg(P(760, 655), P(705, 700), lw: 4pt, color: rgb(230, 20, 20))
  txtl(P(800, 440), ("微激光", "光束切割", "动粒", "纺锤丝", "（MT 捆绑）", "在右边..."), size: fs(42), lh: 1.05, weight: "bold", anchor: "left")
  // 第三个（染色单体移向左侧）
  spindle_s(P, 455, 1010, 350, 125, rgb(235, 20, 200), false)
  // 左侧染色单体被拉走（画在左侧）
  oval(P(380, 990), 7, 22, fill: rgb(235, 20, 200), color: rgb(235, 20, 200), lw: 0.5pt)
  oval(P(396, 1010), 7, 22, fill: rgb(235, 20, 200), color: rgb(235, 20, 200), lw: 0.5pt)
  // 箭头指向左侧染色单体
  arrow(P(320, 1140), P(365, 1035), lw: 4pt, color: black, head: 16)
  // 底部文字
  txt(P(250, 1090), "配对", size: fs(44), weight: "bold")
  txt(P(450, 1090), "染色单体", size: fs(44), weight: "bold", fill: rgb(235, 20, 200))
  txt(P(720, 1090), "是", size: fs(44), weight: "bold")
  txt(P(240, 1140), "迅速拉向中心粒", size: fs(44), weight: "bold")
  txt(P(300, 1190), "在细胞左极", size: fs(44), weight: "bold")
})
