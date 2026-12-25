// =====================================================================
// 图 12.3 —— FreeBSD 各版本的关联星形图
// 原图：figures/12.3.png（740×484）
// 青色辐射线连接中心与各版本标签，部分标签为红色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 740
#let H = 484
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, bg, st) = (K.P, K.L, K.line, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#18e0e8")
  let cenv = (370, 242)
  // 左半圈版本（自下而上）与右半圈版本
  let left = ("freeBSD4.7", "freeBSD4.8", "freeBSD4.9", "freeBSD4.10", "freeBSD4.11", "freeBSD5.0", "freeBSD5.1", "freeBSD5.2", "freeBSD5.3", "freeBSD5.4", "freeBSD5.5", "freeBSD6.0", "freeBSD6.1", "freeBSD6.2", "freeBSD6.3", "freeBSD6.4", "freeBSD7.0", "freeBSD7.1", "freeBSD7.2")
  let right = ("freeBSD7.3", "freeBSD8.0", "freeBSD8.1", "freeBSD8.2", "freeBSD9.0", "freeBSD9.1", "freeBSD9.2", "freeBSD9.3", "freeBSD10.0")
  for i in range(left.len()) {
    let y = 40 + i * 22
    let x = 120
    line((cenv, (x + 22, y + 8)), c: cyan, w: 2.0)
    txt(x, y, left.at(i), px: 22, anchor: "east", c: if i < 8 { rgb("#c02020") } else { ink })
  }
  for i in range(right.len()) {
    let y = 70 + i * 42
    let x = 620
    line((cenv, (x - 4, y + 8)), c: cyan, w: 2.0)
    txt(x, y, right.at(i), px: 22, anchor: "west", c: if i < 2 { rgb("#c02020") } else { ink })
  }
  // 顶部少量标签
  txt(300, 26, [freeBSD11.0], px: 22)
  txt(120, 26, [freeBSD4.6], px: 22, c: rgb("#c02020"))
  txt(610, 32, [freeBSD9.4], px: 22)
  line((cenv, (330, 40)), c: cyan, w: 2.0)
  line((cenv, (150, 40)), c: cyan, w: 2.0)
  line((cenv, (610, 50)), c: cyan, w: 2.0)
})
