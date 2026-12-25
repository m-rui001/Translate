// 图 2.15 葡萄糖的直链与半缩醛环状结构（α/β 异构体）
#import "_kit.typ": *

#fig(1319, 839, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6184
  let red = rgb(225, 30, 30)
  let pink = rgb(230, 60, 170)
  let org = rgb(235, 100, 20)
  txtl(P(660, 15), (
    "在溶液中，葡萄糖形成环，使",
    "#1 carbon chiral:",
  ), size: fs(52), lh: 1.08, weight: "bold")
  // "手性的" 红色覆盖
  rect(P(520, 52), P(660, 110), fill: white, color: white, lw: 0.1pt)
  txt(P(660, 52), "#1 carbon chiral:", size: fs(52), weight: "bold")
  txt(P(690, 52), "手性：", size: fs(52), weight: "bold", fill: red)
  // ===== 左：直链 (10%) =====
  txt(P(180, 145), "直链（10%）", size: fs(46), weight: "bold")
  let cx = 195
  // C1=O 左上 H / 右上 O
  txt(P(cx - 55, 185), "H", size: fs(42), weight: "bold")
  seg(P(cx - 30, 205), P(cx - 10, 220), lw: 2pt, color: black)
  txt(P(cx + 40, 178), "O", size: fs(42), weight: "bold")
  seg(P(cx + 10, 200), P(cx + 28, 190), lw: 2pt, color: black)
  seg(P(cx + 18, 208), P(cx + 36, 198), lw: 2pt, color: black)
  // 直链 C1..C6（红字），y 间距 55
  for i in range(1, 7) {
    let y = 225 + (i - 1) * 52
    txt(P(cx, y), "C", size: fs(42), weight: "bold", fill: red)
    txt(P(cx - 25, y - 14), str(i), size: fs(20), weight: "bold", fill: pink)
    if i > 1 { seg(P(cx, y - 38), P(cx, y - 20), lw: 2pt, color: black) }
    if i < 6 { seg(P(cx, y + 22), P(cx, y + 38), lw: 2pt, color: black) }
  }
  // 各 C 上的 H/OH
  // C1 H 左
  txt(P(cx - 58, 228), "H", size: fs(42), weight: "bold")
  seg(P(cx - 35, 232), P(cx - 14, 232), lw: 2pt, color: black)
  // C2 H 左 OH 右
  txt(P(cx - 58, 280), "H", size: fs(42), weight: "bold"); seg(P(cx - 35, 280), P(cx - 14, 280), lw: 2pt, color: black)
  txt(P(cx + 62, 280), "OH", size: fs(42), weight: "bold"); seg(P(cx + 14, 280), P(cx + 36, 280), lw: 2pt, color: black)
  // C3 HO 左 H 右
  txt(P(cx - 70, 332), "HO", size: fs(42), weight: "bold"); seg(P(cx - 40, 332), P(cx - 14, 332), lw: 2pt, color: black)
  txt(P(cx + 58, 332), "H", size: fs(42), weight: "bold"); seg(P(cx + 14, 332), P(cx + 36, 332), lw: 2pt, color: black)
  // C4 H 左 OH 右
  txt(P(cx - 58, 384), "H", size: fs(42), weight: "bold"); seg(P(cx - 35, 384), P(cx - 14, 384), lw: 2pt, color: black)
  txt(P(cx + 62, 384), "OH", size: fs(42), weight: "bold"); seg(P(cx + 14, 384), P(cx + 36, 384), lw: 2pt, color: black)
  // C5 H 左 OH 右
  txt(P(cx - 58, 436), "H", size: fs(42), weight: "bold"); seg(P(cx - 35, 436), P(cx - 14, 436), lw: 2pt, color: black)
  txt(P(cx + 62, 436), "OH", size: fs(42), weight: "bold"); seg(P(cx + 14, 436), P(cx + 36, 436), lw: 2pt, color: black)
  // C6 H 左 OH 右 + 底 H
  txt(P(cx - 58, 488), "H", size: fs(42), weight: "bold"); seg(P(cx - 35, 488), P(cx - 14, 488), lw: 2pt, color: black)
  txt(P(cx + 62, 488), "OH", size: fs(42), weight: "bold"); seg(P(cx + 14, 488), P(cx + 36, 488), lw: 2pt, color: black)
  txt(P(cx, 530), "H", size: fs(42), weight: "bold"); seg(P(cx, 508), P(cx, 520), lw: 2pt, color: black)
  txt(P(230, 585), "D-葡萄糖", size: fs(46), weight: "bold")
  txt(P(255, 625), "4个手性碳", size: fs(46), weight: "bold")
  // 平衡双向箭头
  arrow(P(350, 360), P(485, 360), lw: 6pt, color: black, head: 18)
  arrow(P(485, 385), P(350, 385), lw: 4pt, color: black, head: 14)
  // ===== 右：环状半缩醛 =====
  txt(P(760, 200), "半缩醛（环）（90%）", size: fs(46), weight: "bold")
  // 单幅 Haworth 环
  let ring(cx, cy, kind) = {
    // 六元环（灰填充，梯形）
    poly((P(cx - 100, cy - 60), P(cx + 95, cy - 70), P(cx + 40, cy + 25), P(cx - 70, cy + 20)), close: true, fill: rgb(235, 235, 235), color: rgb(120, 120, 120), lw: 2pt)
    // 环上原子/标签
    // C5 左上，C4 左，C3 左下，C2 右下，C1 右
    txt(P(cx - 95, cy - 65), "C", size: fs(32), weight: "bold", fill: red)
    txt(P(cx - 100, cy - 80), "5", size: fs(20), weight: "bold", fill: pink)
    txt(P(cx - 95, cy - 115), "CH₂OH", size: fs(34), weight: "bold")
    txt(P(cx - 48, cy - 85), "6", size: fs(20), weight: "bold", fill: pink)
    seg(P(cx - 95, cy - 95), P(cx - 95, cy - 75), lw: 2pt, color: black)
    // 环 O（右上）
    txt(P(cx + 95, cy - 68), "O", size: fs(38), weight: "bold")
    // 左 C4
    txt(P(cx - 128, cy - 15), "C", size: fs(32), weight: "bold", fill: red)
    txt(P(cx - 128, cy - 30), "4", size: fs(20), weight: "bold", fill: pink)
    // 左下 C3
    txt(P(cx - 75, cy + 48), "C", size: fs(32), weight: "bold", fill: red)
    txt(P(cx - 75, cy + 33), "3", size: fs(20), weight: "bold", fill: pink)
    // 右下 C2
    txt(P(cx + 42, cy + 50), "C", size: fs(32), weight: "bold", fill: red)
    txt(P(cx + 42, cy + 35), "2", size: fs(20), weight: "bold", fill: pink)
    // 右 C1
    txt(P(cx + 110, cy - 5), "C", size: fs(32), weight: "bold", fill: red)
    txt(P(cx + 105, cy - 22), "1", size: fs(20), weight: "bold", fill: pink)
    // 各取代基
    // C4 上 H、下 OH
    txt(P(cx - 145, cy - 75), "H", size: fs(34), weight: "bold"); seg(P(cx - 125, cy - 55), P(cx - 125, cy - 40), lw: 2pt, color: black)
    txt(P(cx - 105, cy + 45), "OH", size: fs(34), weight: "bold"); seg(P(cx - 105, cy + 10), P(cx - 95, cy + 28), lw: 2pt, color: black)
    // C3 上 OH、下 H
    txt(P(cx - 30, cy + 5), "OH", size: fs(34), weight: "bold"); seg(P(cx - 50, cy - 8), P(cx - 48, cy + 2), lw: 2pt, color: black)
    txt(P(cx - 80, cy + 80), "H", size: fs(34), weight: "bold"); seg(P(cx - 75, cy + 55), P(cx - 75, cy + 64), lw: 2pt, color: black)
    // C2 上 H、下 OH
    txt(P(cx + 75, cy + 10), "H", size: fs(34), weight: "bold"); seg(P(cx + 65, cy + 30), P(cx + 65, cy + 22), lw: 2pt, color: black)
    txt(P(cx + 40, cy + 85), "OH", size: fs(34), weight: "bold"); seg(P(cx + 45, cy + 60), P(cx + 45, cy + 70), lw: 2pt, color: black)
    // C1（α 下 OH/H 上；β 上 OH/H 下）
    if kind == "α" {
      txt(P(cx + 145, cy - 35), "H", size: fs(34), weight: "bold"); seg(P(cx + 120, cy - 20), P(cx + 120, cy - 12), lw: 2pt, color: black)
      txt(P(cx + 150, cy + 40), "OH", size: fs(34), weight: "bold"); seg(P(cx + 120, cy + 8), P(cx + 128, cy + 22), lw: 2pt, color: black)
    } else {
      txt(P(cx + 150, cy - 45), "OH", size: fs(34), weight: "bold"); seg(P(cx + 120, cy - 25), P(cx + 128, cy - 15), lw: 2pt, color: black)
      txt(P(cx + 145, cy + 40), "H", size: fs(34), weight: "bold"); seg(P(cx + 120, cy + 8), P(cx + 120, cy + 22), lw: 2pt, color: black)
    }
    // C6 在 C5 上方（CH2OH 已写）
  }
  ring(720, 390, "α")
  // 橙色框 C1
  rect(P(810, 265), P(925, 455), fill: none, color: org, lw: 4pt)
  ring(1035, 390, "β")
  rect(P(1125, 265), P(1240, 455), fill: none, color: org, lw: 4pt)
  // 加号
  txt(P(940, 350), "+", size: fs(50), weight: "bold")
  // 标签
  txt(P(715, 500), "α(D)-葡萄糖", size: fs(44), weight: "bold")
  txt(P(715, 535), "4个手性碳", size: fs(44), weight: "bold")
  txt(P(780, 535), "手性的", size: fs(44), weight: "bold", fill: red)
  txt(P(1035, 500), "β(D)-葡萄糖", size: fs(44), weight: "bold")
  txt(P(1035, 535), "4个手性碳", size: fs(44), weight: "bold")
  txt(P(1100, 535), "手性的", size: fs(44), weight: "bold", fill: red)
  // 底部说明
  txtl(P(870, 600), (
    "OH on #1 C below or above the ring defines",
    "α-葡萄糖和β-葡萄糖光学异构体",
    "D-葡萄糖（对映体）。",
  ), size: fs(44), lh: 1.08, weight: "bold")
  rect(P(455, 650), P(690, 690), fill: white, color: white, lw: 0.1pt)
  txt(P(870, 650), "低于或高于", size: fs(44), weight: "bold", style: "italic")
  txt(P(870, 725), "D-葡萄糖（对映体）。", size: fs(44), weight: "bold", style: "italic")
})
