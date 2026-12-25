// 图 19.7 细胞周期各时期及时长
#import "_kit.typ": *

#fig(1151, 742, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5151
  let blue = rgb(20, 30, 220)
  txt(P(575, 45), "细胞周期", size: fs(72), weight: "bold")
  // 细胞周期圆
  let cx = 575; let cy = 380; let r = 245
  circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 4pt))
  // 顶部 M C 扇区
  let aL = -75; let aM = -38; let aR = -8
  let p1 = (cx + r * calc.cos(aL * 1deg), cy + r * calc.sin(aL * 1deg))
  let p2 = (cx + r * calc.cos(aR * 1deg), cy + r * calc.sin(aR * 1deg))
  let pM = (cx + r * calc.cos(aM * 1deg), cy + r * calc.sin(aM * 1deg))
  // 斜分隔线
  let tick(a) = {
    let ca = calc.cos(a * 1deg); let sa = calc.sin(a * 1deg)
    seg(P(cx + (r - 18) * ca, cy + (r - 18) * sa), P(cx + (r + 26) * ca, cy + (r + 26) * sa), lw: 4pt, color: black)
  }
  tick(aL); tick(aM); tick(aR)
  tick(160)
  tick(10)
  // M / C 标签
  txt(P(cx + (r + 55) * calc.cos((aL + aM) / 2 * 1deg), cy + (r + 55) * calc.sin((aL + aM) / 2 * 1deg)), "M", size: fs(60), weight: "bold")
  txt(P(cx + (r + 55) * calc.cos((aM + aR) / 2 * 1deg), cy + (r + 55) * calc.sin((aM + aR) / 2 * 1deg)), "C", size: fs(60), weight: "bold")
  // M/C 下方花括号
  poly((P(cx - 60, cy - r - 14), P(cx - 5, cy - r - 20), P(cx + 55, cy - r - 14)), lw: 3pt, color: black)
  seg(P(cx - 5, cy - r - 20), P(cx - 5, cy - r - 28), lw: 3pt, color: black)
  txt(P(cx, cy - r + 55), "1-1.5小时", size: fs(40), weight: "bold", fill: blue)
  // 左上 G2
  txtl(P(205, 185), ("间隙 2 (G2)", "更多成长，", "准备", "用于有丝分裂"), size: fs(44), lh: 1.06, weight: "bold")
  txt(P(205, 185), "间隙 2 (G2)", size: fs(44), weight: "bold", fill: blue)
  txt(P(390, 325), "3-4小时", size: fs(40), weight: "bold", fill: blue)
  // 右上 G1
  txtl(P(840, 185), ("间隙 1 ( G₁ )", "细胞生长，", "细胞器", "复制"), size: fs(44), lh: 1.06, weight: "bold")
  txt(P(840, 185), "间隙 1 ( G₁ )", size: fs(44), weight: "bold", fill: blue)
  txt(P(760, 335), "4-5小时", size: fs(40), weight: "bold", fill: blue)
  // 底部 S
  txt(P(cx, cy + 150), "8-9小时", size: fs(40), weight: "bold", fill: blue)
  txt(P(35, 720), "S", size: fs(46), weight: "bold", fill: blue, anchor: "left")
  txt(P(85, 720), " - DNA synthesis, chromosome duplication, growth", size: fs(44), weight: "bold", anchor: "left")
})
