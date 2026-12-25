// =====================================================================
// 图 7-1 —— 早期印刷读物中的装饰首字母与排印文字
// 原图：figures/fig7-1.png（414×142 px，扫描版面）
// 左侧为带卷草纹边框的装饰首字母“O”，右侧为正文“RTHOGRAPHY is that …”，
// 下方为“A Letter is a Mark or Sign of a single Sound.”
// 这是版面排印图（非照片），用 CeTZ 手绘边框、花纹与文字重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let px-w = 414
#let px-h = 142
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")

#let c-ink = rgb("#161616")

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: rgb("#fdfdfb"), stroke: none)

  // ---------- 左侧装饰首字母框 ----------
  draw.rect(P(4, 4), P(113, 134), fill: rgb("#fbfbf7"), stroke: (paint: c-ink, thickness: 2.6pt))
  draw.rect(P(12, 12), P(105, 126), fill: none, stroke: (paint: c-ink, thickness: 1.4pt))
  // 卷草纹（四角与四边对称的贝塞尔涡卷）
  let scroll(cx, cy, sx, sy) = {
    let pts = (
      P(cx + 0 * sx, cy + 26 * sy), P(cx + 16 * sx, cy + 24 * sy),
      P(cx + 30 * sx, cy + 14 * sy), P(cx + 22 * sx, cy + 2 * sy),
      P(cx + 10 * sx, cy + 2 * sy), P(cx + 8 * sx, cy + 12 * sy),
      P(cx + 2 * sx, cy + 10 * sy), P(cx + 2 * sx, cy + 20 * sy),
      P(cx + 12 * sx, cy + 16 * sy), P(cx + 14 * sx, cy + 8 * sy),
    )
    draw.line(..pts, stroke: (paint: c-ink, thickness: 1.6pt))
    draw.circle(P(cx + 27 * sx, cy + 10 * sy), radius: W * u * 0.012 * 1cm, fill: c-ink, stroke: none)
  }
  scroll(40, 30, 1, 1)
  scroll(74, 30, -1, 1)
  scroll(40, 110, 1, -1)
  scroll(74, 110, -1, -1)
  // 内部白色方块与首字母 O
  draw.rect(P(33, 42), P(86, 96), fill: rgb("#fdfdfb"), stroke: (paint: c-ink, thickness: 1.2pt))
  draw.content(P(59, 68), anchor: "center", text(size: 26pt, weight: "bold", fill: c-ink)[O])
  // 四边中部的叶片纹
  for xpos in (45, 73) {
    draw.line(P(xpos, 14), P(xpos + 4, 22), P(xpos - 4, 28), P(xpos, 36),
      stroke: (paint: c-ink, thickness: 1.4pt))
    draw.line(P(xpos, 100), P(xpos + 4, 108), P(xpos - 4, 114), P(xpos, 122),
      stroke: (paint: c-ink, thickness: 1.4pt))
  }

  // ---------- 右侧正文 ----------
  let txt(x, y, body, sz: 10pt, style: "normal") = draw.content(P(x, y), anchor: "west",
    text(size: sz, fill: c-ink, style: style, body))
  txt(122, 12, [RTHOGRAPHY is that], sz: 11.2pt)
  txt(136, 29, [Part of Grammar, which teacheth], sz: 9.2pt)
  txt(136, 43, [to write Words with proper Let-], sz: 9.2pt)
  txt(136, 57, [ters, divide Syllables, and what-], sz: 9.2pt)
  txt(136, 71, [ever else pertains to exact Writ-], sz: 9.2pt)
  txt(136, 85, [ing.], sz: 9.2pt)

  // ---------- 底部说明行 ----------
  // 首字母 A 以较大字号呈现，其余为小型大写体风格
  draw.content(P(10, 122), anchor: "west", text(size: 13pt, weight: "bold", fill: c-ink)[A])
  txt(27, 123, [Letter is a Mark or Sign of a single Sound.], sz: 10.4pt)
})
