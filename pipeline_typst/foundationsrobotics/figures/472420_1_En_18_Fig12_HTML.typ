// 图 18.12  Gazebo 仿真场景与键盘遥控界面（原图 1358×1248）
// 语义：上半为室内仿真画面：灰色天空与地面、砖墙（红/蓝/黄砖缝）与木板墙；
//       下半为白底控制面板，按十字排列 ↑、←、Stop、→、↓ 五个浅灰按钮。
#import "_kit.typ": *

#fig(1358, 1248, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 1248, fill: white)

  // ---------- 上半：仿真画面（0–660） ----------
  rect(0, 0, 1358, 660, fill: rgb("#b8bcbe"))
  // 天空
  rect(0, 0, 1358, 300, fill: rgb("#aeb3b5"))
  // 地面（透视灰）
  pl(((0, 650), (1358, 610), (1358, 660), (0, 660)), fill: rgb("#c6c8c9"), stroke: none, close: true)
  pl(((0, 400), (400, 420), (1358, 470), (1358, 610), (0, 650)), fill: rgb("#bfc1c2"), stroke: none, close: true)
  // 地面斜线
  ln((40, 640), (420, 434), stroke: st(rgb("#8f9294"), 2pt))
  ln((540, 660), (720, 500), stroke: st(rgb("#9a9d9f"), 1.6pt))

  // 左侧砖墙
  rect(60, 96, 460, 436, fill: rgb("#c9c9c9"))
  for row in range(0, 9) {
    let y = 100 + row * 37
    rect(60, y, 460, y + 30, fill: rgb("#b06a54"), stroke: none)
    for col in range(0, 5) {
      let x = 66 + col * 78 + (if calc.rem(row, 2) == 1 { 40 } else { 0 })
      rect(x, y + 3, x + 60, y + 26, fill: if calc.rem(col + row, 3) == 0 { rgb("#5d7f9e") } else if calc.rem(col + row, 5) == 0 { rgb("#c8a24e") } else { rgb("#a65a45") }, stroke: none)
    }
  }
  // 中间深色箱/柱
  rect(430, 150, 486, 308, fill: rgb("#3a3d40"), stroke: none)
  // 左侧近景木板墙
  pl(((0, 76), (150, 90), (150, 480), (0, 500)), fill: rgb("#9a6a34"), stroke: none, close: true)
  pl(((62, 120), (144, 132), (144, 446), (62, 456)), fill: rgb("#a8783f"), stroke: none, close: true)
  // 右侧大木板墙（透视）
  pl(((420, 450), (1358, 190), (1358, 540), (420, 470)), fill: rgb("#b07c3e"), stroke: none, close: true)
  // 木纹
  for i in range(0, 9) {
    let y0 = 452 - i * 29
    ln((430, y0), (1358, 206 - i * 36 + 220), stroke: st(rgb("#96652e"), 1pt))
  }
  // 右上砖墙（沿斜线）
  pl(((520, 214), (1358, 0), (1358, 170), (520, 348)), fill: rgb("#b56b52"))
  for row in range(0, 6) {
    let y = 190 + row * 28
    for col in range(0, 12) {
      let x = 540 + col * 74 + (if calc.rem(row, 2) == 1 { 36 } else { 0 })
      let yy = y - (x - 520) * 0.265
      pl(((x, yy), (x + 56, yy - 15), (x + 56, yy + 10), (x, yy + 25)), fill: if calc.rem(col + row, 3) == 0 { rgb("#5d7f9e") } else if calc.rem(col + row, 4) == 0 { rgb("#c8a24e") } else { rgb("#a65a45") }, stroke: none, close: true)
    }
  }
  // 画面中黑色小立柱
  rect(430, 150, 486, 308, fill: rgb("#3a3d40"), stroke: none)

  // ---------- 下半：控制按钮 ----------
  rect(0, 660, 1358, 1248, fill: white)
  let bg = rgb("#eaeaea")
  // ↑
  rect(454, 850, 784, 890, fill: bg, stroke: none, radius: 4pt)
  pl(((619, 868), (594, 884), (644, 884)), fill: rgb("#333333"), stroke: none, close: true)
  // ←
  rect(0, 992, 336, 1040, fill: bg, stroke: none, radius: 4pt)
  pl(((168, 1024), (150, 1006), (150, 1018), (130, 1018), (130, 1030), (150, 1030), (150, 1042)), fill: rgb("#333333"), stroke: none, close: true)
  // Stop
  rect(454, 992, 784, 1040, fill: bg, stroke: none, radius: 4pt)
  txt(619, 1018, [停止], size: 14pt, fill: rgb("#444444"), font: "Arial")
  // →
  rect(910, 992, 1238, 1040, fill: bg, stroke: none, radius: 4pt)
  pl(((1094, 1024), (1112, 1006), (1112, 1018), (1132, 1018), (1132, 1030), (1112, 1030), (1112, 1042)), fill: rgb("#333333"), stroke: none, close: true)
  // ↓
  rect(454, 1140, 784, 1188, fill: bg, stroke: none, radius: 4pt)
  pl(((619, 1170), (594, 1154), (644, 1154)), fill: rgb("#333333"), stroke: none, close: true)
})
