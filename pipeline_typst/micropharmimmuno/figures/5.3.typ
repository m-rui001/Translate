// =====================================================================
// 图 5.3 —— 气管(trachea)黏膜组织切片示意：
//   假复层纤毛柱状上皮(pseudostratified columnar epithelia)、杯状细胞、
//   纤毛、气管腔(lumen of trachea)及黏膜下层浆黏液腺(seromucous gland)
// 原图：5.3.jpg（936×508）；组织切片显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 508
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let epi = rgb("#d07090")
#let epid = rgb("#9a3a5e")
#let epil = rgb("#f0a8bc")
#let lam = rgb("#eaa8b0")
#let lamd = rgb("#c06878")
#let nuc = rgb("#5a2a70")
#let gob = rgb("#f8ece0")
#let gobd = rgb("#d0a898")
#let ciliac = rgb("#e05a70")
#let lumen = rgb("#fbf6f4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 气管腔（顶部白色区域，含淡红烟雾/黏液）=================
  draw.rect(P(4, 28), P(852, 170), fill: lumen, stroke: none)
  // 腔内散在淡红网状黏液丝
  for i in range(18) {
    let y0 = 34 + calc.rem(i * 13, 110)
    curve(((34 + calc.rem(i * 47, 700), y0), (90 + calc.rem(i * 47, 700), y0 + 10),
           (150 + calc.rem(i * 47, 700), y0 - 4)), stroke: st(rgb("#f4c8cc"), 2pt))
  }
  // 右上角斜向红色条带（切片边缘伪影/血管）
  pl(((766, 14), (852, 14), (852, 44), (790, 40)), fill: rgb("#c84040"), stroke: none, close: true)

  // ================= 上皮层（假复层纤毛柱状上皮，弧形带）=================
  // 上皮表面曲线（略呈波浪下垂）
  let surf = ((4, 128), (120, 138), (240, 158), (360, 176), (480, 168), (620, 160), (760, 152), (852, 150))
  // 上皮带（厚：深粉）
  curve(surf, stroke: st(epid, 96pt))
  curve(surf, stroke: st(epi, 88pt))
  // 上皮内不同高度的细胞核（假复层：核位于不同水平，形成多层外观）
  for i in range(52) {
    let t = i / 51
    let x = 8 + t * 840
    let y = 128 + 30 * calc.sin(t * 3.1) - 14 * t
    let dy = if calc.rem(i, 3) == 0 { -20 } else if calc.rem(i, 3) == 1 { 0 } else { 18 }
    curve(((x - 6, y + dy), (x, y + dy - 9), (x + 6, y + dy), (x + 4, y + dy + 12), (x - 4, y + dy + 12)),
          fill: nuc, stroke: none, close: true)
  }
  // 杯状细胞（上皮顶部浅染杯状，散布）
  for (gx, gy) in ((140, 116), (248, 136), (330, 148), (430, 150), (520, 144), (610, 140),
                   (712, 132), (800, 132)) {
    curve(((gx - 15, gy - 4), (gx - 11, gy - 24), (gx, gy - 30), (gx + 11, gy - 24), (gx + 15, gy - 4),
           (gx + 11, gy + 20), (gx, gy + 26), (gx - 11, gy + 20)),
          fill: gob, stroke: st(gobd, 1.6pt), close: true)
  }
  // 游离面（纤毛层：顶部细密红丝）
  for i in range(130) {
    let t = i / 129
    let x = 6 + t * 846
    let y = 84 + 30 * calc.sin(t * 3.1) - 14 * t
    draw.line(P(x, y), P(x - 3, y - 14), stroke: st(ciliac, 2pt))
  }
  curve(((4, 86), (120, 96), (240, 116), (360, 134), (480, 126), (620, 118), (760, 110), (852, 108)),
        stroke: st(rgb("#f08098"), 4pt))
  // 基底膜（上皮与固有层交界）
  curve(((4, 172), (120, 182), (240, 202), (360, 220), (480, 212), (620, 204), (760, 196), (852, 194)),
        stroke: st(rgb("#b04a70"), 4pt))

  // ================= 固有层与黏膜下层（粉红纤维、血管、腺体）=================
  let subm = ((4, 176), (120, 186), (240, 206), (360, 224), (480, 216), (620, 208), (760, 200), (852, 198),
              (852, 470), (4, 470))
  curve(subm, fill: lam, stroke: none, close: true)
  // 纤维纹理（浅粉白波浪线）
  for i in range(9) {
    curve(((10, 210 + i * 28), (140, 218 + i * 30), (300, 232 + i * 28), (480, 226 + i * 30),
           (660, 216 + i * 28), (846, 212 + i * 30)), stroke: st(rgb("#f4c8cc"), 3.4pt))
  }
  // 散在细胞核（深紫点）
  for i in range(60) {
    let px = 16 + calc.rem(i * 67, 820)
    let py = 208 + calc.rem(i * 43, 240)
    circle(px, py, 2.6 + calc.rem(i, 2), fill: nuc, stroke: none)
  }
  // 小血管（圆形管腔，红边）
  for (vx, vy, r) in ((522, 392, 20), (742, 340, 18), (150, 290, 16), (330, 300, 14), (640, 250, 12)) {
    circle(vx, vy, r, fill: rgb("#f8d8d0"), stroke: st(rgb("#b85a68"), 2.4pt))
    circle(vx, vy, r * 0.55, fill: rgb("#e8a8a8"), stroke: none)
  }
  // 浆黏液腺（右下方，成簇的浅色腺泡，含深核）
  let gland = ((610, 404), (668, 384), (704, 400), (690, 446), (640, 452), (606, 432))
  curve(gland, fill: rgb("#f0c8b8"), stroke: st(lamd, 1.6pt), close: true)
  for (gx, gy, r) in ((622, 412, 11), (642, 398, 11), (662, 402, 11), (680, 416, 11), (668, 434, 11),
                      (644, 436, 11), (624, 430, 10)) {
    circle(gx, gy, r, fill: rgb("#fbe8dc"), stroke: st(rgb("#c08878"), 1.4pt))
    circle(gx + 2, gy + 2, 3, fill: nuc, stroke: none)
  }

  // ================= 标注与引线 =================
  // goblet cell
  txt(88, 14, [杯状细胞], size: 9.6pt, anchor: "west")
  draw.line(P(132, 24), P(160, 92), stroke: st(ink, 1.5pt))
  // lumen of trachea
  txt(332, 12, [气管腔], size: 9.6pt, anchor: "west")
  draw.line(P(368, 24), P(368, 96), stroke: st(ink, 1.5pt))
  // cilia
  txt(446, 14, [纤毛], size: 9.6pt, anchor: "west")
  draw.line(P(456, 26), P(396, 168), stroke: st(ink, 1.5pt))
  // pseudostratified columnar epithelia（右侧括线）
  draw.line(P(852, 86), P(862, 86), P(862, 198), P(852, 198), stroke: st(ink, 1.8pt))
  draw.line(P(862, 142), P(872, 142), stroke: st(ink, 1.8pt))
  txt(878, 128, [假复层], size: 9.2pt, anchor: "west")
  txt(878, 146, [柱状上皮], size: 9.2pt, anchor: "west")
  // seromucous gland in submucosa
  txt(712, 464, [浆黏液腺], size: 9.2pt, anchor: "west")
  txt(716, 482, [黏膜下层中], size: 9.2pt, anchor: "west")
  draw.line(P(700, 460), P(664, 424), stroke: st(ink, 1.5pt))
})
