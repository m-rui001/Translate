// 图 1.71 —— NAHR 模型：同向重复（缺失/重复）与反向重复（倒位）
// 原图 3536×1307，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3536
#let H = 1307
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2446c7")
  let red = rgb("#d02a1e")
  let green = rgb("#2f9b3a")
  let dgrey = rgb("#3a3a3a")
  // 绘制带方向箭头的染色体段
  let tx(x, y, t, size: 11pt, fill: dgrey, anchor: "center", weight: "bold") = txt(x, y, t, size: size, fill: fill, anchor: anchor, weight: weight)
  let seg(x0, x1, y, arrow_col: none, dir: "r") = {
    // 黑线 + 彩色箭头块
    ln((x0, y), (x1, y), stroke: st(dgrey, 5pt))
    if arrow_col != none {
      let len = 120
      if dir == "r" {
        pl(((x0, y - 14), (x0 + len, y - 14), (x0 + len + 40, y), (x0 + len, y + 14), (x0, y + 14)), fill: arrow_col, stroke: none, close: true)
      } else {
        pl(((x1, y - 14), (x1 - len, y - 14), (x1 - len - 40, y), (x1 - len, y + 14), (x1, y + 14)), fill: arrow_col, stroke: none, close: true)
      }
    }
  }
  // ===== A =====
  tx(20, 60, "A.", size: 15pt, anchor: "west")
  tx(110, 60, "同向重复", size: 15pt, anchor: "west")
  // 上染色体
  ln((220, 220), (1230, 220), stroke: st(dgrey, 5pt))
  pl(((430, 206), (560, 206), (600, 220), (560, 234), (430, 234)), fill: red, stroke: none, close: true)
  pl(((970, 206), (1080, 206), (1120, 220), (1080, 234), (970, 234)), fill: green, stroke: none, close: true)
  // 下染色体
  ln((760, 390), (1730, 390), stroke: st(dgrey, 5pt))
  pl(((920, 376), (1040, 376), (1080, 390), (1040, 404), (920, 404)), fill: red, stroke: none, close: true)
  pl(((1520, 376), (1620, 376), (1660, 390), (1620, 404), (1520, 404)), fill: green, stroke: none, close: true)
  // 交叉线
  ln((1030, 230), (1070, 375), stroke: st(dgrey, 3pt))
  ln((1010, 230), (1050, 375), stroke: st(dgrey, 3pt))
  tx(1040, 290, "交叉", size: 13pt, fill: blue)
  // 箭头：缺失、重复
  arr((1020, 405), (1020, 710), col: dgrey, t: 3pt, scale: 0.8)
  tx(1020, 870, "缺失", size: 14pt, anchor: "west")
  tx(1020, 1020, "重复", size: 14pt, anchor: "center")
  // 缺失产物
  ln((1230, 800), (1690, 800), stroke: st(dgrey, 5pt))
  pl(((1400, 786), (1480, 786), (1510, 800), (1480, 814), (1400, 814)), fill: red, stroke: none, close: true)
  pl(((1520, 786), (1600, 786), (1630, 800), (1600, 814), (1520, 814)), fill: green, stroke: none, close: true)
  arr((1030, 740), (1230, 740), col: dgrey, t: 3pt, scale: 0.7)
  // 重复产物
  ln((250, 1040), (1730, 1040), stroke: st(dgrey, 5pt))
  pl(((480, 1026), (610, 1026), (650, 1040), (610, 1054), (480, 1054)), fill: red, stroke: none, close: true)
  pl(((1090, 1026), (1110, 1026), (1150, 1040), (1110, 1054), (1090, 1054)), fill: green, stroke: none, close: true)
  pl(((1150, 1026), (1250, 1026), (1290, 1040), (1250, 1054), (1150, 1054)), fill: red, stroke: none, close: true)
  pl(((1540, 1026), (1640, 1026), (1680, 1040), (1640, 1054), (1540, 1054)), fill: green, stroke: none, close: true)
  arr((1050, 840), (1050, 980), col: dgrey, t: 3pt, scale: 0.7)
  // ===== B =====
  tx(1900, 60, "B.", size: 15pt, anchor: "west")
  tx(1990, 60, "反向重复", size: 15pt, anchor: "west")
  ln((1990, 220), (2880, 220), stroke: st(dgrey, 5pt))
  pl(((2140, 206), (2250, 206), (2290, 220), (2250, 234), (2140, 234)), fill: red, stroke: none, close: true)
  pl(((2660, 206), (2620, 206), (2580, 220), (2620, 234), (2660, 234)), fill: green, stroke: none, close: true)
  arr((2440, 260), (2440, 430), col: dgrey, t: 3pt, scale: 0.7)
  tx(2450, 330, "DNA", size: 10pt, fill: blue, anchor: "west")
  tx(2450, 390, "成环", size: 10pt, fill: blue, anchor: "west")
  // 发夹环
  ln((2280, 450), (2560, 450), stroke: st(dgrey, 5pt))
  ln((2060, 600), (2440, 600), stroke: st(dgrey, 5pt))
  ln((2560, 450), (2560, 600), stroke: st(dgrey, 5pt))
  pl(((2360, 436), (2470, 436), (2510, 450), (2470, 464), (2360, 464)), fill: red, stroke: none, close: true)
  pl(((2200, 586), (2270, 586), (2310, 600), (2270, 614), (2200, 614)), fill: green, stroke: none, close: true)
  ln((2360, 455), (2390, 590), stroke: st(dgrey, 3pt))
  ln((2380, 455), (2410, 590), stroke: st(dgrey, 3pt))
  tx(1950, 520, "交叉", size: 13pt, fill: blue, anchor: "west")
  arr((2200, 630), (2200, 780), col: dgrey, t: 3pt, scale: 0.8)
  // 倒位产物
  ln((1990, 850), (2880, 850), stroke: st(dgrey, 5pt))
  pl(((2140, 836), (2210, 836), (2250, 850), (2210, 864), (2140, 864)), fill: red, stroke: none, close: true)
  pl(((2210, 836), (2300, 836), (2340, 850), (2300, 864), (2210, 864)), fill: green, stroke: none, close: true)
  pl(((2660, 836), (2590, 836), (2550, 850), (2590, 864), (2660, 864)), fill: red, stroke: none, close: true)
  pl(((2590, 836), (2500, 836), (2460, 850), (2500, 864), (2590, 864)), fill: green, stroke: none, close: true)
  tx(2320, 1010, "倒位", size: 14pt, anchor: "center")
})
