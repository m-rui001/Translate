// =====================================================================
// 图 2.4 —— 细菌核糖体：30S 小亚基、50S 大亚基与 70S 完整核糖体
// 原图：2.4.jpg（568×150）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 568
#let H = 150
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let blue = rgb("#9ed0e8")
#let blue-d = rgb("#4a94b8")
#let pink = rgb("#f0a8a0")
#let pink-d = rgb("#c86a60")

// 30S 小亚基（浅蓝、不规则扁平）
#let small-sub(cx, cy, sc: 1.0) = {
  let pts = ((cx - 34 * sc, cy - 6 * sc), (cx - 26 * sc, cy - 18 * sc), (cx - 4 * sc, cy - 14 * sc),
             (cx + 18 * sc, cy - 20 * sc), (cx + 34 * sc, cy - 8 * sc), (cx + 30 * sc, cy + 10 * sc),
             (cx + 12 * sc, cy + 16 * sc), (cx - 8 * sc, cy + 12 * sc), (cx - 28 * sc, cy + 14 * sc))
  curve(pts, fill: blue, stroke: st(blue-d, 2pt), close: true)
  curve(((cx - 24 * sc, cy - 8 * sc), (cx - 4 * sc, cy - 4 * sc), (cx + 14 * sc, cy - 8 * sc)),
        stroke: st(rgb("#d4eef8"), 4pt))
}
// 50S 大亚基（粉红、圆润三角形）
#let large-sub(cx, cy, sc: 1.0) = {
  let pts = ((cx - 28 * sc, cy + 30 * sc), (cx - 34 * sc, cy - 4 * sc), (cx - 18 * sc, cy - 34 * sc),
             (cx + 14 * sc, cy - 40 * sc), (cx + 34 * sc, cy - 20 * sc), (cx + 38 * sc, cy + 10 * sc),
             (cx + 22 * sc, cy + 34 * sc), (cx - 4 * sc, cy + 36 * sc))
  curve(pts, fill: pink, stroke: st(pink-d, 2pt), close: true)
  curve(((cx - 20 * sc, cy - 12 * sc), (cx - 2 * sc, cy - 28 * sc), (cx + 22 * sc, cy - 22 * sc)),
        stroke: st(rgb("#f8ccc8"), 5pt))
}

// 上方花括号（横放）
#let hbrace(x0, x1, y, col: ink) = {
  let m = (x0 + x1) / 2
  curve(((x0, y), (x0 + 4, y + 6), (m - 6, y + 6), (m, y)), stroke: st(col, 1.4pt))
  curve(((m, y), (m + 6, y + 6), (x1 - 4, y + 6), (x1, y)), stroke: st(col, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左：30S 小亚基 ----
  txt(74, 42, [核糖体], size: 9pt)
  txt(74, 62, [小亚基：30S], size: 9pt)
  hbrace(30, 150, 72)
  small-sub(72, 116, sc: 1.0)

  // ---- 中：50S 大亚基 ----
  txt(246, 12, [核糖体], size: 9pt)
  txt(246, 32, [大亚基：50S], size: 9pt)
  hbrace(190, 306, 42)
  large-sub(240, 96, sc: 1.05)

  // ---- 右：70S 完整核糖体 ----
  large-sub(438, 62, sc: 1.05)
  small-sub(442, 116, sc: 1.0)
  // 右侧花括号（竖放）
  curve(((508, 26), (516, 26), (516, 60), (522, 72), (516, 84), (516, 130), (508, 130)), stroke: st(ink, 1.4pt))
  txt(534, 58, [70S], size: 9pt, anchor: "west")
  txt(534, 78, [完全], size: 9pt, anchor: "west")
  txt(534, 98, [核糖体], size: 9pt, anchor: "west")
})
