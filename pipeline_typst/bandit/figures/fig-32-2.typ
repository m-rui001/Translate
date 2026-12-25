// =====================================================================
// 图 32.2 —— 两个列表中被点击概率的因子关系
// 原图：figures/fig-32-2.png（487×260）
// 左、右两个 5 行列表；两列表第 2 个位置分别记为 i 与 j、第 4 个位置
// 分别记为 j 与 i，交叉双向箭头表示两组位置之间的对应比较。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 487
#let H = 260
#let WCM = 9.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 列表：外框 + 内部水平分隔线
#let listbox(x0, x1) = {
  rect(x0, 16, x1, 243, fill: white, stroke: st(ink, 1.2pt))
  for y in (62, 107, 152.5, 198) {
    draw.line(P(x0, y), P(x1, y), stroke: st(ink, 1.2pt))
  }
}

// 双向箭头
#let darrow(a, b) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let ang = calc.atan2(y1 - y0, x1 - x0)
  let size = 8
  let back = 2.5
  // 主线段
  draw.line(P(x0 + calc.cos(ang) * back, y0 + calc.sin(ang) * back), P(x1 - calc.cos(ang) * back, y1 - calc.sin(ang) * back), stroke: st(ink, 1.3pt))
  // 两端箭头
  for (px, py, dir) in ((x0, y0, 1), (x1, y1, -1)) {
    let a1 = ang + (if dir == 1 { 0deg } else { 180deg })
    for da in (-25deg, 25deg) {
      draw.line(P(px, py), P(px + calc.cos(a1 + da) * size, py + calc.sin(a1 + da) * size), stroke: st(ink, 1.3pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  listbox(16, 197)
  listbox(288, 470)

  // 行内标记：左列第 2 行为 i、第 4 行为 j；右列第 2 行为 j、第 4 行为 i
  txt(107, 84, [$i$], size: 16pt)
  txt(107, 175, [$j$], size: 16pt)
  txt(379, 84, [$j$], size: 16pt)
  txt(379, 175, [$i$], size: 16pt)

  // 顶部列表名称（原图顶部略有裁切）
  txt(107, 1, [$a$], size: 20pt)
  txt(379, 4, [$w$], size: 20pt)

  // 交叉双向箭头
  darrow((203, 68), (282, 236))
  darrow((282, 68), (203, 236))
})
