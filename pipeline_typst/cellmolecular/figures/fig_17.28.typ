// 图 17.28 接触抑制：正常细胞 vs 癌细胞生长
#import "_kit.typ": *

// 培养皿与细胞
#let dish(P, cx, cy, dense) = {
  // 皿壁
  oval(P(cx, cy), 150, 108, fill: rgb(250, 250, 250), color: black, lw: 1.5pt)
  rect(P(cx - 150, cy - 45), P(cx + 150, cy + 45), fill: rgb(250, 250, 250), color: rgb(250, 250, 250), lw: 0.1pt)
  oval(P(cx, cy - 45), 150, 108, fill: rgb(250, 250, 250), color: black, lw: 1.5pt)
  // 底部椭圆边缘
  arc(P(cx, cy - 45), 150, 108, 0, 180, lw: 1.5pt, color: black)
  // 细胞层
  oval(P(cx, cy - 45), 140, 98, fill: rgb(238, 238, 238), color: rgb(180, 180, 180), lw: 1pt)
  if dense {
    for k in range(90) {
      let a = (k * 137.5) * 1deg
      let rr = calc.rem(k * 0.083, 0.95)
      let x = cx + 130 * rr * calc.cos(a)
      let y = cy - 45 + 88 * rr * calc.sin(a)
      oval(P(x, y), 15, 10, fill: rgb(225, 225, 225), color: rgb(140, 140, 140), lw: 1.2pt)
    }
  } else {
    for k in range(24) {
      let a = (k * 137.5) * 1deg
      let rr = 0.2 + calc.rem(k * 0.137, 0.7)
      let x = cx + 115 * rr * calc.cos(a)
      let y = cy - 45 + 78 * rr * calc.sin(a)
      oval(P(x, y), 17, 11, fill: rgb(225, 225, 225), color: rgb(140, 140, 140), lw: 1.2pt)
    }
  }
}

#fig(1319, 828, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6835
  txt(P(660, 36), "接触抑制", size: fs(56), weight: "bold")
  txt(P(660, 92), "癌细胞与正常细胞的生长对比", size: fs(56), weight: "bold")
  txt(P(330, 150), "培养中的正常细胞", size: fs(40), weight: "bold")
  dish(P, 155, 320, false)
  dish(P, 700, 320, true)
  txtl(P(865, 230), (
    "正常细胞接触时不会",
    "不再分裂并表现出",
    "密度依赖性，即",
    "接触抑制。",
  ), size: fs(36), lh: 1.12, weight: "bold", style: "normal", anchor: "left")
  // 斜体部分用覆盖方式（原图 density-dependent, contact inhibition 为斜体）
  txt(P(865, 302), "密度依赖性，即", size: fs(36), weight: "bold", style: "italic", anchor: "left")
  txt(P(865, 337), "接触抑制。", size: fs(36), weight: "bold", style: "italic", anchor: "left")
  txt(P(400, 480), "培养中的癌细胞", size: fs(40), weight: "bold")
  dish(P, 155, 640, false)
  dish(P, 680, 640, true)
  txtl(P(865, 530), (
    "接触抑制在……中失效",
    "处于",
    "与其他癌细胞接触",
    "细胞。",
  ), size: fs(38), lh: 1.12, weight: "bold", anchor: "left")
  txt(P(660, 730), "接触后，癌细胞无法形成", size: fs(40), weight: "bold")
  txt(P(940, 730), "缝隙连接", size: fs(40), weight: "bold", style: "italic")
  txt(P(660, 775), "一些有缺陷或较少", size: fs(40), weight: "bold")
  txt(P(1020, 775), "整合素", size: fs(40), weight: "bold", style: "italic")
  txt(P(1160, 775), "or", size: fs(40), weight: "bold")
  txt(P(1190, 775), "钙粘蛋白", size: fs(40), weight: "bold", style: "italic")
  txt(P(1000, 800), "在其质膜上。", size: fs(36), weight: "bold")
})
