// =====================================================================
// 图 10.19 —— 面积元之间净辐射交换的四种构型与正负号约定
// 原图：figures/fig10-19-zh.png（1475×1138）
// 说明：左列为两相对表面元 O–C–O 的四种情形；右列为三节点 O–H–H
//       的三种情形；箭头表示辐射能量流方向，字母 O、C、H 为节点标记。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1475
#let H = 1138
#let wcm = 13.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

// 带字母的圆圈节点
#let nd(x, y, r, lab) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: st(ink, 1.6pt))
  txt(x, y, lab, size: 9pt)
}
// 水平连线（从 a 到 b）
#let link(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, 1.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左列：四行 O–C–O =================
  let ys = (170, 470, 740, 1010)
  for (row, y) in ys.enumerate() {
    // 左右 O 与中间 C
    let xo1 = 125.0
    let xc = 355.0
    let xo2 = 585.0
    link((xo1 + 38, y), (xc - 38, y))
    link((xc + 38, y), (xo2 - 38, y))
    nd(xo1, y, 38, [O])
    nd(xc, y, 38, [C])
    nd(xo2, y, 38, [O])
    // 穿过 C 的竖线（法线/参考线）
    draw.line(P(xc, y - 75), P(xc, y + 75), stroke: st(ink, 1.2pt))
    // C 的斜向短射线（入射方向指示）
    arr((xc, y), (xc + 55, y - 30), t: 1.0pt, scale: 0.5)
    arr((xc, y), (xc - 55, y + 30), t: 1.0pt, scale: 0.5)
    // 每行不同方向箭头
    if row == 0 {
      arr((xo1 - 35, y), (xo1 - 85, y), t: 2.0pt, scale: 0.7)
      arr((xo2 + 35, y), (xo2 + 95, y), t: 2.0pt, scale: 0.7)
    } else if row == 1 {
      arr((xo1 - 30, y + 10), (xo1 - 90, y + 35), t: 2.0pt, scale: 0.7)
      arr((xo2 + 30, y + 10), (xo2 + 90, y + 35), t: 2.0pt, scale: 0.7)
      arr((xo2 + 40, y - 10), (xo2 + 90, y - 35), t: 1.6pt, scale: 0.6)
    } else if row == 2 {
      arr((xo1, y - 40), (xo1, y - 100), t: 2.0pt, scale: 0.7)
      arr((xo2, y - 40), (xo2, y - 100), t: 2.0pt, scale: 0.7)
      arr((xc, y + 40), (xc, y + 100), t: 2.0pt, scale: 0.7)
    } else {
      arr((xo1 - 35, y), (xo1 - 95, y), t: 2.0pt, scale: 0.7)
      arr((xo2 + 35, y), (xo2 + 40, y), t: 1.4pt, scale: 0.5)
      arr((xo2 - 35, y), (xo2 - 90, y), t: 2.0pt, scale: 0.7)
      arr((xc, y), (xc + 75, y), t: 1.8pt, scale: 0.6)
    }
  }

  // ================= 右列：三行 O–H–H =================
  for (row, ytop) in (175, 470, 795).enumerate() {
    let cx = 1035.0
    let yb = ytop + 250
    let xl = 790.0
    let xr = 1280.0
    // 三角形连线
    draw.line(P(cx, ytop + 38), P(xl, yb - 30), stroke: st(ink, 1.5pt))
    draw.line(P(cx, ytop + 38), P(xr, yb - 30), stroke: st(ink, 1.5pt))
    nd(cx, ytop, 38, [O])
    nd(xl, yb, 26, [H])
    nd(xr, yb, 26, [H])
    // 字 H 标注在节点外侧
    txt(xl - 34, yb - 20, [H], size: 8pt)
    txt(xr + 32, yb - 20, [H], size: 8pt)
    if row == 0 {
      arr((cx, ytop - 38), (cx, ytop - 95), t: 2.0pt, scale: 0.7)
      arr((xl - 20, yb + 20), (xl - 80, yb + 60), t: 2.0pt, scale: 0.7)
      arr((xr + 28, yb), (xr + 100, yb + 45), t: 2.0pt, scale: 0.7)
    } else if row == 1 {
      arr((cx, ytop - 38), (cx, ytop - 95), t: 2.0pt, scale: 0.7)
      arr((xl + 15, yb + 20), (xl + 55, yb + 75), t: 2.0pt, scale: 0.7)
      arr((xr - 15, yb + 20), (xr + 30, yb + 80), t: 2.0pt, scale: 0.7)
    } else {
      arr((cx + 38, ytop), (cx + 95, ytop), t: 2.0pt, scale: 0.7)
      arr((xl - 20, yb + 20), (xl - 80, yb + 60), t: 2.0pt, scale: 0.7)
      arr((xr + 28, yb), (xr + 40, yb - 35), t: 1.8pt, scale: 0.6)
    }
  }
})
