// 图 2.12 —— 格式塔“闭合/连续”线条与点阵示意（5 行 × 2 列）
// 原图：figures/2.12.png（745×1522）
// 说明：前 3 行为红色线条构成的闭合/交叉形状，第 4、5 行为点阵与叉/圈阵列。
#import "hug13_kit.typ": *

#fig(745, 1522, wcm: 10.5, (u, P) => {
  let c = rgb("#c96a52")

  // 第 1 行左：两条反相正弦曲线交叉成“X”
  let w1(x) = 112 - 82 * calc.sin((x - 25) / 300 * 2 * calc.pi + 0.35)
  let w2(x) = 112 + 82 * calc.sin((x - 25) / 300 * 2 * calc.pi + 0.35)
  curve(u, t => (t, w1(t)), 22, 325, n: 120, color: c, w: 1.4pt)
  curve(u, t => (t, w2(t)), 22, 325, n: 120, color: c, w: 1.4pt)
  // 第 1 行右：同形曲线，两侧带三角形凹口
  let w3(x) = 112 - 82 * calc.sin((x - 405) / 300 * 2 * calc.pi + 0.35)
  let w4(x) = 112 + 82 * calc.sin((x - 405) / 300 * 2 * calc.pi + 0.35)
  curve(u, t => (t, w3(t)), 402, 708, n: 120, color: c, w: 1.4pt)
  curve(u, t => (t, w4(t)), 402, 708, n: 120, color: c, w: 1.4pt)
  // 白色三角覆盖并在边上画红线，形成凹口
  poly(u, ((410, 28), (400, 68), (430, 78)), fill: white, color: c, w: 1.4pt)
  poly(u, ((700, 52), (685, 85), (712, 95)), fill: white, color: c, w: 1.4pt)

  // 第 2 行左：两个带鼓包的闭合曲线
  curve(u, t => (t, 350 - 42 * calc.sin((t - 20) / 150 * calc.pi) - 55 * calc.exp(-((t - 250) / 38) * ((t - 250) / 38))), 20, 290, n: 100, color: c, w: 1.4pt)
  curve(u, t => (t, 395 + 35 * calc.sin((t - 20) / 150 * calc.pi) + 65 * calc.exp(-((t - 250) / 38) * ((t - 250) / 38))), 20, 290, n: 100, color: c, w: 1.4pt)
  // 第 2 行右：两条平行波动曲线
  curve(u, t => (t, 300 + 32 * calc.sin((t - 405) / 260 * 2 * calc.pi)), 405, 685, n: 100, color: c, w: 1.4pt)
  curve(u, t => (t, 375 + 32 * calc.sin((t - 405) / 260 * 2 * calc.pi)), 405, 685, n: 100, color: c, w: 1.4pt)
  curve(u, t => (t, 300 + 32 * calc.sin((t - 405) / 260 * 2 * calc.pi) - 0.5 * (t - 640)), 630, 685, n: 30, color: c, w: 1.4pt)

  // 第 3 行左：两条同步波浪（大振幅）
  curve(u, t => (t, 620 - 55 * calc.sin((t - 20) / 260 * 2 * calc.pi) - 0.12 * (t - 20)), 20, 285, n: 100, color: c, w: 1.4pt)
  curve(u, t => (t, 690 - 55 * calc.sin((t - 20) / 260 * 2 * calc.pi) - 0.12 * (t - 20)), 20, 285, n: 100, color: c, w: 1.4pt)
  // 第 3 行右：两条 J 形曲线
  curve(u, t => (t, 610 + 0.18 * (t - 400) + 120 * calc.exp(-((t - 660) / 55) * ((t - 660) / 55))), 400, 690, n: 100, color: c, w: 1.4pt)
  curve(u, t => (t, 700 + 0.18 * (t - 400) + 120 * calc.exp(-((t - 660) / 55) * ((t - 660) / 55))), 400, 690, n: 100, color: c, w: 1.4pt)

  // 第 4 行左：6 列 × 8 行点阵
  for r in range(8) {
    for col in range(6) {
      dot(u, 20 + col * 59, 882 + r * 21.5, r: 5.5, color: c)
    }
  }
  // 第 4 行右：10 列 × 7 行点阵
  for r in range(7) {
    for col in range(10) {
      dot(u, 414 + col * 34, 888 + r * 24.5, r: 5.5, color: c)
    }
  }

  // 第 5 行左：7 列 × 10 行，叉与圈交替
  for r in range(10) {
    for col in range(7) {
      let x = 20 + col * 51
      let y = 1110 + r * 42
      if calc.rem(r + col, 2) == 0 {
        mark(u, "cross", x, y, s: 6, color: c, w: 2.0pt)
      } else {
        dot(u, x, y, r: 4.0, color: c)
      }
    }
  }
  // 第 5 行右：7 列 × 10 行，红/黑点按棋盘交替
  for r in range(10) {
    for col in range(7) {
      let x = 414 + col * 49
      let y = 1108 + r * 42
      let colr = if calc.rem(r + col, 2) == 0 { red } else { ink }
      dot(u, x, y, r: 6.5, color: colr)
    }
  }
})
