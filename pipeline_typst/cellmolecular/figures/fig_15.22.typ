// 图 15.22 基因组 DNA 与噬菌体载体 DNA 重组
#import "_kit.typ": *

// 旋转点（屏幕坐标 y 向下，顺时针为正）
#let rot_pt(cx, cy, ang, x, y) = {
  let a = ang * 1deg
  let dx = x - cx; let dy = y - cy
  (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
}

#fig(1016, 690, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7146
  txt(P(508, 24), "将基因组DNA与噬菌体载体DNA重组", size: fs(34), weight: "bold")
  // 左上：细胞 → 高分子量基因组 DNA
  txt(P(110, 78), "细胞", size: fs(28), weight: "bold")
  arrow(P(140, 102), P(178, 152), lw: 1.5pt, color: black, head: 10)
  txt(P(205, 122), "提取总数", size: fs(21), weight: "bold", rot: -35deg)
  txt(P(205, 140), "DNA", size: fs(21), weight: "bold")
  txtl(P(190, 172), ("高分子量", "基因组DNA"), size: fs(26), lh: 1.05, weight: "bold")
  txtl(P(115, 242), ("限制", "核酸内切酶"), size: fs(21), lh: 1.05, weight: "bold", rot: -10deg)
  arrow(P(265, 230), P(300, 280), lw: 1.5pt, color: black, head: 10)
  // 绿色基因组片段（带粘性末端）
  let frags = ((152, 302, 222), (250, 302, 330), (168, 322, 238), (245, 322, 345), (162, 350, 232), (255, 350, 378))
  for (x0, y, x1) in frags {
    seg(P(x0 + 8, y), P(x1 - 8, y), lw: 3pt, color: rgb(0, 160, 40))
    seg(P(x0, y - 6), P(x0 + 8, y), lw: 3pt, color: rgb(0, 160, 40))
    seg(P(x0, y + 6), P(x0 + 8, y), lw: 3pt, color: rgb(0, 160, 40))
    seg(P(x1 - 8, y), P(x1, y - 6), lw: 3pt, color: rgb(0, 160, 40))
    seg(P(x1 - 8, y), P(x1, y + 6), lw: 3pt, color: rgb(0, 160, 40))
    // 双链示意（第二条链）
    seg(P(x0 + 10, y + 4), P(x1 - 10, y + 4), lw: 2pt, color: rgb(0, 160, 40))
  }
  // 右上：噬菌体 DNA 载体双链环（有缺口）
  let cx = 690; let cy = 155; let rx = 218; let ry = 98
  arc(P(cx, cy), rx, ry, 0, 360, lw: 3pt, color: black)
  arc(P(cx, cy + 6), rx, ry, 0, 360, lw: 2pt, color: black)
  // 右端粘性末端短线
  for k in range(4) {
    seg(P(905 + k * 3, 128 - k * 2), P(913 + k * 3, 133 - k * 2), lw: 1.5pt, color: black)
    seg(P(542 + k * 3, 116 - k * 2), P(550 + k * 3, 121 - k * 2), lw: 1.5pt, color: black)
  }
  txtl(P(690, 142), ("噬菌体DNA载体", "具有兼容的粘性末端"), size: fs(25), lh: 1.15, weight: "bold")
  // 中间 DNA ligase 弧线箭头
  bez((P(420, 330), P(460, 330), P(500, 350), P(520, 390)), lw: 1.8pt, color: black)
  arrow(P(515, 380), P(522, 400), lw: 1.8pt, color: black, head: 12)
  txt(P(510, 345), "DNA 连接酶", size: fs(28), weight: "bold", anchor: "left")
  bez((P(470, 388), P(520, 360), P(565, 320), P(595, 285)), lw: 1.8pt, color: black)
  arrow(P(592, 290), P(600, 282), lw: 1.8pt, color: black, head: 10)
  // 左下：重组噬菌体大环（绿色插入片段）
  let bx = 340; let by = 520; let brx = 215; let bry = 100
  arc(P(bx, by), brx, bry, 0, 360, lw: 3pt, color: black)
  arc(P(bx, by + 6), brx, bry, 0, 360, lw: 2.5pt, color: black)
  // 插入片段绿色弧（顶部）
  arc(P(bx, by), brx, bry, 238, 302, lw: 6pt, color: rgb(0, 160, 40))
  // 右中：多个重组噬菌体小环（含绿/红插入片段）
  let small = ((680, 470, 30), (725, 520, 18), (745, 445, 15), (795, 490, 27), (820, 460, 18), (870, 488, 22), (800, 525, 20))
  for (sx, sy, sr) in small {
    oval(P(sx, sy), sr, sr * 0.85, fill: white, color: black, lw: 3pt)
    oval(P(sx, sy), sr * 0.62, sr * 0.5, fill: white, color: black, lw: 2pt)
    arc_col(P(sx, sy), sr, sr * 0.85, 250, 290, rgb(0, 160, 40), lw: 4pt)
    arc_col(P(sx, sy), sr, sr * 0.85, 290, 330, rgb(220, 30, 30), lw: 4pt)
  }
  // 大环与右侧小环的连接细线
  seg(P(553, 475), P(662, 452), lw: 0.8pt, color: black)
  seg(P(548, 555), P(662, 518), lw: 0.8pt, color: black)
  txt(P(508, 662), "重组噬菌体，每个都有不同的“插入片段”", size: fs(32), weight: "bold")
})
