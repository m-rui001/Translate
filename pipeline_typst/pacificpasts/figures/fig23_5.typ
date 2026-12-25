// 图 23.5　题赠签名页（原图 948×1376，照片矢量示意近似）
// 语义：米白书页上部居中印「To / Henry Devenish Skinner / in respect and affection」，
//       下方十二位学者以蓝、灰、黑色墨水亲笔签名。
#import "_kit_pp.typ": *

#fig(948, 1376, wcm: 11.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 1376, fill: rgb("#fbf8ea"))
  // 纸页边缘略暗
  rect(0, 0, 26, 1376, fill: rgb("#f3efdf"))
  rect(922, 0, 948, 1376, fill: rgb("#f4f0e0"))
  rect(0, 0, 948, 14, fill: rgb("#f4f0e0"))

  let serif = "Times New Roman"
  txt(474, 122, [致], size: 13pt, fill: rgb("#1e1c18"), anchor: "center", font: serif)
  txt(474, 178, [亨利·德文尼什·斯金纳], size: 14pt, fill: rgb("#1e1c18"), anchor: "center", font: serif)
  txt(474, 230, [谨致敬意与情谊], size: 13pt, fill: rgb("#1e1c18"), anchor: "center", font: serif)

  let sig = "Segoe Script"
  // 签名（按原图顺序与颜色）
  txt(300, 318, [T. T. Barrow], size: 24pt, fill: rgb("#4b8fa6"), anchor: "center", font: sig, angle: -4deg)
  txt(310, 420, [Catherine H. Berndt], size: 13pt, fill: rgb("#4a83a0"), anchor: "center", font: sig, angle: -2deg)
  ln((530, 430), (650, 420), stroke: st(rgb("#4a83a0"), 1.2pt))
  txt(320, 486, [John Beattie], size: 18pt, fill: rgb("#3d5f9e"), anchor: "center", font: sig, angle: -6deg)
  txt(300, 586, [W D Borrie], size: 21pt, fill: rgb("#394f9e"), anchor: "center", font: sig, angle: -3deg)
  txt(300, 684, [Roger Duff], size: 19pt, fill: rgb("#3f5ba6"), anchor: "center", font: sig, angle: -3deg)
  txt(330, 772, [Raymond Firth], size: 24pt, fill: rgb("#3d57a4"), anchor: "center", font: sig, angle: -2deg)
  ln((430, 768), (470, 760), stroke: st(rgb("#3d57a4"), 1.4pt))
  txt(300, 826, [Derek Freeman], size: 17pt, fill: rgb("#3f62a8"), anchor: "center", font: sig, angle: -2deg)
  txt(300, 970, [W R Geddes], size: 15pt, fill: rgb("#7c8f97"), anchor: "center", font: sig, angle: -6deg)
  txt(300, 1034, [Jack Golson], size: 14pt, fill: rgb("#4f8794"), anchor: "center", font: sig, angle: -3deg)
  txt(320, 1108, [Leslie Lockerbie], size: 16pt, fill: rgb("#4a6fa8"), anchor: "center", font: sig, angle: -3deg)
  txt(300, 1196, [Angus Ross.], size: 22pt, fill: rgb("#17161a"), anchor: "center", font: sig, angle: -4deg)
  ln((400, 1232), (520, 1226), stroke: st(rgb("#17161a"), 1.6pt))
})
