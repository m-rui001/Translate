// =====================================================================
// 图 7.15 —— Rubisco 的加氧反应：核酮糖-1,5-二磷酸 + O2 →
//             3-磷酸甘油酸 + 2-磷酸乙醇酸
// 原图：figures/fig_7.15.jpeg（1372×590）
// 按原图逐原子标注绘制结构式；绿色为 O2 与产物中的氧。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1372
#let H = 590
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, txt, u) = (k.P, k.ln, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.13pt, lang: "zh", region: "cn")

#let blue = rgb("#1a2ae0")
#let green = rgb("#2a9a2a")
#let purple = rgb("#8a3fa8")
#let bd = 2.4pt
#let at = 20pt

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 绘图辅助
  let A(x, y, body, size: at, fill: ink) = txt(x, y, body, size: size, fill: fill, weight: "bold")
  let B(a, b) = ln(a, b, stroke: st(ink, bd))
  let D(a, b) = {
    // 双键：两条平行线（水平或竖直由坐标差判断）
    let (x1, y1) = a
    let (x2, y2) = b
    if calc.abs(x2 - x1) < calc.abs(y2 - y1) {
      ln((x1 - 5, y1), (x2 - 5, y2), stroke: st(ink, bd))
      ln((x1 + 5, y1), (x2 + 5, y2), stroke: st(ink, bd))
    } else {
      ln((x1, y1 - 5), (x2, y2 - 5), stroke: st(ink, bd))
      ln((x1, y1 + 5), (x2, y2 + 5), stroke: st(ink, bd))
    }
  }

  // ---------------- 左侧：O2 + 核酮糖二磷酸 ----------------
  A(30, 215, [O#sub[2]], size: 10.55pt, fill: green)
  A(82, 215, [+], size: 10.55pt)

  // 竖直五碳链（C1 顶部 → C5 底部）
  let x = 190
  let ys = (78, 142, 208, 274, 340)
  // 顶端 H 与 C1
  A(x, 30, [H], size: 8.6pt)
  B((x, 42), (x, 64))
  for i in range(5) {
    A(x, ys.at(i), [C])
  }
  // 碳-碳单键
  for i in range(4) {
    B((x, ys.at(i) + 14), (x, ys.at(i + 1) - 14))
  }
  // 底部 H
  B((x, ys.at(4) + 14), (x, 388))
  A(x, 400, [H], size: 8.6pt)

  // C1: H—C—OH
  A(110, ys.at(0), [H]); B((122, ys.at(0)), (x - 14, ys.at(0)))
  B((x + 14, ys.at(0)), (252, ys.at(0))); A(275, ys.at(0), [OH])
  // C2: H—C=O
  A(110, ys.at(1), [H]); B((122, ys.at(1)), (x - 14, ys.at(1)))
  D((x + 14, ys.at(1)), (252, ys.at(1))); A(275, ys.at(1), [O])
  // C3: H—C—OH
  A(110, ys.at(2), [H]); B((122, ys.at(2)), (x - 14, ys.at(2)))
  B((x + 14, ys.at(2)), (252, ys.at(2))); A(275, ys.at(2), [OH])
  // C4: H—C—OH
  A(110, ys.at(3), [H]); B((122, ys.at(3)), (x - 14, ys.at(3)))
  B((x + 14, ys.at(3)), (252, ys.at(3))); A(275, ys.at(3), [OH])
  // C5: C—O—PO3^2-
  B((x + 14, ys.at(4)), (252, ys.at(4))); A(275, ys.at(4), [O])
  B((288, ys.at(4)), (320, ys.at(4)))
  A(360, ys.at(4), [PO#sub[3]], size: 7.81pt)
  A(400, ys.at(4) - 12, [2−], size: 5.86pt)

  // 名称
  txt(205, 500, [核酮糖\二磷酸], size: 9.77pt, weight: "bold")

  // ---------------- 反应箭头与酶名 ----------------
  arr((330, 245), (745, 245), t: 6pt, scale: 0.85)
  txt(540, 170, [核酮糖二磷酸], size: 8.6pt, weight: "bold", fill: purple)
  txt(540, 205, [羧化酶-氧化酶], size: 8.6pt, weight: "bold", fill: purple)
  txt(540, 295, [(RUBISCO)], size: 9.77pt, weight: "bold", fill: purple)

  // ---------------- 中间产物：3-磷酸甘油酸 ----------------
  let x2 = 815
  // 顶端 H
  A(x2, 95, [H])
  B((x2, 108), (x2, 138))
  // C1
  A(x2, 152, [C])
  A(765, 152, [H]); B((777, 152), (x2 - 14, 152))
  B((x2 + 14, 152), (872, 152)); A(885, 152, [O])
  B((898, 152), (930, 152)); A(965, 152, [PO#sub[3]], size: 7.42pt); A(1005, 140, [2−], size: 5.47pt)
  // C1-C2
  B((x2, 166), (x2, 208))
  A(x2, 222, [C])
  D((x2 + 14, 222), (875, 222)); A(898, 222, [O])
  // C2-C3
  B((x2, 236), (x2, 282))
  A(x2, 296, [C])
  // 底部羧基：C(=O)O-
  D((x2 - 14, 296), (760, 330))
  A(738, 340, [O])
  B((x2 + 12, 304), (858, 326))
  A(880, 334, [O]); A(898, 322, [−], size: 5.86pt)
  // 名称
  txt(820, 425, [3-磷酸甘油酸], size: 10.16pt, weight: "bold")

  // 加号
  A(980, 245, [+], size: 12.5pt)

  // ---------------- 产物：2-磷酸乙醇酸 ----------------
  let x3 = 1075
  // O=C-O-（顶部，绿色氧）
  A(1015, 128, [O], fill: green)
  D((1030, 140), (x3 - 8, 158))
  A(x3, 172, [C])
  B((x3 + 8, 158), (1138, 128))
  A(1142, 120, [O], fill: green); A(1160, 108, [−], size: 5.86pt)
  // C-C
  B((x3, 186), (x3, 232))
  A(x3, 246, [C])
  // 左侧 H
  A(1008, 246, [H]); B((1020, 246), (x3 - 14, 246))
  // 右侧 O-PO3
  B((x3 + 14, 246), (1132, 246)); A(1145, 246, [O])
  B((1158, 246), (1188, 246)); A(1224, 246, [PO#sub[3]], size: 7.42pt); A(1264, 234, [−], size: 6.25pt)
  // 底部 H
  B((x3, 260), (x3, 308))
  A(x3, 318, [H])
  // 名称
  txt(1180, 385, [2-磷酸乙醇酸盐], size: 10.16pt, weight: "bold")
})
