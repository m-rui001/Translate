// 图 19.7 细胞周期各时期及时长
#import "_kit.typ": *

#fig(1151, 742, (u, P) => {
  let blue = rgb(20, 30, 220)
  let cx = 557
  let cy = 392
  let r = 266

  // 标题
  txt(P(cx, 40), "细胞周期", size: 15pt, weight: "bold")

  // 细胞周期圆环（细线）
  circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 1.8pt))

  // 沿半径方向的刻度短线：角度为屏幕坐标（y 向下，0° 朝右，顺时针为正）
  let tick(ang, r0, r1) = {
    let a = ang * 1deg
    seg(P(cx + r0 * calc.cos(a), cy + r0 * calc.sin(a)), P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)), lw: 1.6pt, color: black)
  }
  // M/C 区三条刻度线
  tick(-104, 227, 291)
  tick(-85.5, 227, 297)
  tick(-75, 227, 295)
  // G2/S 与 S/G1 两侧刻度线
  tick(168, 245, 320)
  tick(24, 233, 295)

  // M / C 标签（圆外上方）
  txt(P(527, 86), "M", size: 13pt, weight: "bold")
  txt(P(592, 88), "C", size: 13pt, weight: "bold")

  // M/C 下方花括号
  poly((
    P(508, 170), P(508, 180), P(516, 182), P(551, 182), P(562, 198),
    P(573, 182), P(616, 182), P(624, 180), P(624, 170),
  ), lw: 1.4pt, color: black)
  txt(P(562, 230), "1-1.5 小时", size: 9.5pt, weight: "bold", fill: blue)

  // 左上：间隙 2（G2）
  txt(P(212, 184), "间隙 2（G₂）", size: 9.8pt, weight: "bold", fill: blue)
  txtl(P(48, 218), ("更多生长，", "为有丝分裂", "做准备"), size: 9pt, lh: 1.35, weight: "bold", anchor: "left")
  txt(P(376, 302), "3-4 小时", size: 9.5pt, weight: "bold", fill: blue)

  // 右上：间隙 1（G1）
  txt(P(880, 184), "间隙 1（G₁）", size: 9.8pt, weight: "bold", fill: blue)
  txtl(P(818, 218), ("细胞生长，", "细胞器", "复制"), size: 9pt, lh: 1.35, weight: "bold", anchor: "left")
  txt(P(728, 330), "4-5 小时", size: 9.5pt, weight: "bold", fill: blue)

  // 底部：S 期时长
  txt(P(548, 628), "8-9 小时", size: 9.5pt, weight: "bold", fill: blue)

  // 底部说明行：S 期（DNA 合成、染色体复制、生长）
  txt(P(30, 702), "S", size: 11pt, weight: "bold", fill: blue, anchor: "left")
  txt(P(66, 702), "— DNA 合成、染色体复制、生长", size: 10.2pt, weight: "bold", anchor: "left")
})
