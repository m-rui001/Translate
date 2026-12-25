// =====================================================================
// 图 11-12 —— 夏威夷冒纳罗亚直接太阳辐射大气透过率（1958–2022）
// 原图：figures/ch11_fig12.png（1200×722）
// 蓝点为逐月观测值；三处火山喷发（阿贡、埃尔奇琼、皮纳图博）
// 造成透过率明显下降并在数年内恢复。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 722
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, dot) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.dot)
#let u = kit.u

#set page(width: 19.9cm, height: 9.1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let X(yr) = 85 + (yr - 1958) * (1170 - 85) / 64.0
#let Y(v) = 638 - (v - 75) * (638 - 12) / 25.0

// 确定性伪随机扰动，使逐月点列呈现自然散点
#let jitter(i) = 0.55 * calc.sin(i * 12.9898) + 0.3 * calc.sin(i * 4.1414 + 1.3)

// 基线透过率随火山事件调整
#let baseline(yr) = {
  let b = 93.5
  // 阿贡 1963：下降约 2.2%，1967 恢复
  if yr >= 1963 and yr < 1968 { b -= 2.0 * calc.exp(-(yr - 1963) / 2.4) }
  // 埃尔奇琼 1982：骤降至 83% 后 1986 恢复
  if yr >= 1982 and yr < 1987 { b -= 10.0 * calc.exp(-(yr - 1982) * 1.15) }
  // 皮纳图博 1991：骤降至 82.5% 后 1996 恢复
  if yr >= 1991 and yr < 1998 { b -= 10.5 * calc.exp(-(yr - 1991) * 0.95) }
  // 2008 年小扰动
  if yr >= 2008 and yr < 2011 { b -= 2.5 * calc.exp(-(yr - 2008) * 1.6) }
  b
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格与坐标轴
  for v in range(75, 101, step: 5) {
    ln((85, Y(v)), (1170, Y(v)), stroke: st(rgb("#d8d8d8"), 0.8pt))
    txt(76, Y(v), str(v), size: 11pt, anchor: "east")
  }
  for v in range(75, 101, step: 1) {
    if calc.rem(v, 5) != 0 {
      ln((78, Y(v)), (85, Y(v)), stroke: st(rgb("#999999"), 0.7pt))
    }
  }
  ln((85, 12), (85, 638), stroke: st(rgb("#888888"), 0.9pt))
  ln((85, 638), (1170, 638), stroke: st(rgb("#888888"), 0.9pt))
  for yr in range(1958, 2023) {
    let h = if calc.rem(yr - 1958, 10) == 0 { 8 } else if calc.rem(yr - 1958, 5) == 0 { 6 } else { 3 }
    ln((X(yr), 638), (X(yr), 638 + h), stroke: st(rgb("#888888"), 0.7pt))
    if calc.rem(yr - 1958, 10) == 0 {
      txt(X(yr), 668, str(yr), size: 11pt)
    }
  }
  txt(22, 325, [太阳辐射透过率（%）], size: 11pt, angle: 90deg)
  txt(628, 708, [年份], size: 11.5pt)

  // 逐月数据点与折线
  let pts = ()
  let k = 0
  for yr in range(1958, 2022) {
    for m in range(12) {
      let yr2 = yr + m / 12.0
      if yr2 <= 2022.0 {
        let v = baseline(yr2) + jitter(k) + 0.18 * calc.sin(k * 0.7)
        // 少数离群低值（观测噪声）
        if calc.rem(k, 37) == 0 { v -= 0.7 }
        pts.push((X(yr2), Y(v)))
        k += 1
      }
    }
  }
  pl(pts, stroke: st(rgb("#3f7eb5"), 0.6pt))
  for p in pts {
    dot(p.at(0), p.at(1), 9, fill: rgb("#3f7eb5"))
  }

  // 标题
  txt(108, 38, [夏威夷冒纳罗亚直接太阳辐射大气透过率], size: 16pt, anchor: "west")

  // 事件注释
  txt(200, 278, [阿贡火山], size: 11pt, anchor: "west")
  txt(200, 300, [喷发], size: 11pt, anchor: "west")
  txt(494, 566, [埃尔奇琼火山], size: 11pt, anchor: "west")
  txt(494, 588, [喷发], size: 11pt, anchor: "west")
  txt(652, 480, [皮纳图博火山], size: 11pt, anchor: "west")
  txt(652, 502, [喷发], size: 11pt, anchor: "west")
})
