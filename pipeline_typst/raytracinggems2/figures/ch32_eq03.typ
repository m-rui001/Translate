// ============================================================
// 图 32-3：OBB 构造公式组 (32.6)（1086×440 像素）
// 由点集 ℙ' 求极值、中心、尺度 S、平移 T、旋转 R，得 M_OBB = TRS。
// ============================================================
#set page(width: 1086pt, height: 440pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en", size: 27pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1086, 440), fill: white, stroke: none)
  draw.content(P(30, 42), anchor: "west", text(size: 27pt)[$V'_"min" = min(bb(P)'),$])
  draw.content(P(30, 112), anchor: "west", text(size: 27pt)[$V'_"max" = max(bb(P)'),$])
  draw.content(P(30, 182), anchor: "west", text(size: 27pt)[$V'_"center" = (V'_"min" + V'_"max") times 0.5,$])
  draw.content(P(120, 252), anchor: "west", text(size: 27pt)[$bold(S) = "scale"(V'_"max" - V'_"min"),$])
  draw.content(P(120, 322), anchor: "west", text(size: 27pt)[$bold(T) = overline(P) + bold(R) V'_"center",$])
  draw.content(P(20, 402), anchor: "west", text(size: 27pt)[$bold(M)_"OBB" = bold(T) bold(R) bold(S).$])
  draw.content(P(1040, 170), anchor: "east", text(size: 24pt)[(32.6)])
})
