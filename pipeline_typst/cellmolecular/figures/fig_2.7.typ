// 图 2.7 离子键与氯化钠晶体点阵
#import "_kit.typ": *

// 立体感圆球（green 大球 / yellow 小球）
#let ball(P, cx, cy, r, col, hi) = {
  circ(P(cx, cy), r, fill: col, stroke: (paint: rgb(80, 100, 30), thickness: 1pt))
  circ(P(cx - r * 0.28, cy - r * 0.28), r * 0.34, fill: hi)
}

#fig(1214, 536, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4981
  let grn = rgb(120, 190, 40)
  let lgrn = rgb(180, 230, 90)
  let yel = rgb(250, 190, 20)
  let lyel = rgb(255, 230, 100)
  txtl(P(607, 12), ("当原子失去 e- 并变成", "一个阳离子和另一个获得它们，成为阴离子。"), size: fs(48), lh: 1.08, weight: "bold")
  // 斜体强调
  // 左侧文字
  txtl(P(325, 250), ("食盐是一种结晶离子", "由电离组成的化合物", "钠和氯原子"), size: fs(50), lh: 1.12, weight: "bold")
  // 右侧 NaCl 点阵：4x5 立体球（绿大、黄小）
  let cx0 = 730; let cy0 = 170; let dx = 95; let dy = 58
  for row in range(3) {
    for col in range(4) {
      // 大球（绿）
      let x = cx0 + col * dx + row * 28
      let y = cy0 + row * dy + col * 12
      ball(P, x, y + 40, 46, grn, lgrn)
    }
  }
  // 黄色小球（位于绿色大球间隙）
  let ypos = (
    (800, 190), (990, 200), (795, 285), (985, 295), (770, 355), (960, 365),
    (900, 245), (900, 330), (900, 420), (1080, 345), (1080, 410), (720, 315),
    (865, 290), (1055, 290), (830, 400), (1015, 395),
  )
  for (x, y) in ypos {
    ball(P, x, y, 26, yel, lyel)
  }
  // 右下两个标明离子
  let bx = 995; let by = 420
  ball(P, bx, by, 46, grn, lgrn)
  txt(P(bx, by), "Cl-", size: fs(38), weight: "bold")
  ball(P, 1070, 340, 28, yel, lyel)
  txt(P(1070, 350), "Na+", size: fs(32), weight: "bold")
})
