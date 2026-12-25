// 图 13.2 屏蔽体对电磁波的反射、吸收与多次反射（t 为厚度，ηs 为屏蔽体波阻抗）
#import "./_kit.typ": *
#fig(376, 266, 11.0, u => {
  let bc = rgb("#1f4e9c")
  // 屏蔽体（斜线填充矩形）
  rect(u, 146, 42, 232, 242, fill: rgb("#9a9a9a"), stroke: 0.9pt + ink)
  for i in range(0, 32) {
    let y = 46 + i * 6.2
    ln(u, (148, y + 12), (230, y - 12), stroke: 0.5pt + rgb("#4a4a4a"))
  }
  // 厚度 t 双箭头
  ln(u, (146, 34), (232, 34), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35))
  txt(u, 189, 20, "$t$", size: 10pt)
  // Shield 标注
  txt(u, 272, 34, "盾", size: 10pt)
  arr(u, (262, 52), (238, 70), col: ink, t: 0.6pt, scale: 0.4)
  // 激励方向箭头与标注
  txt(u, 26, 46, "$Z_W$", size: 9pt)
  txt(u, 64, 46, "$E_i$, $H_i$", size: 9pt)
  arr(u, (60, 60), (126, 96), col: bc, t: 1.4pt, scale: 0.55)
  // 反射波
  txt(u, 40, 116, "$E_r$, $H_r$", size: 9pt)
  arr(u, (124, 102), (58, 146), col: bc, t: 1.4pt, scale: 0.55)
  // 内部多次反射（蓝色菱形路径）
  pl(u, ((148, 92), (224, 138), (160, 186), (224, 152), (148, 106)), stroke: 1.5pt + bc)
  arr(u, (176, 108), (190, 118), col: bc, t: 1.2pt, scale: 0.4)
  arr(u, (190, 150), (176, 162), col: bc, t: 1.2pt, scale: 0.4)
  arr(u, (190, 144), (208, 138), col: bc, t: 1.2pt, scale: 0.4)
  // 透射波
  txt(u, 262, 112, "$E_t$, $H_t$", size: 9pt)
  arr(u, (234, 124), (316, 162), col: bc, t: 1.4pt, scale: 0.55)
  // ηs 标注白框
  rect(u, 172, 204, 210, 232, fill: white, stroke: 0.7pt + ink)
  txt(u, 191, 218, "$eta_s$", size: 10pt)
})
