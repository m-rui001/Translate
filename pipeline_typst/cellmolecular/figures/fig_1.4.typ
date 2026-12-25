// =====================================================================
// 图 1.4 —— 细菌的结构（Structure of a Bacterium）
// 原图：figures/fig_1.4.jpeg（1326×400）
// A：透射电镜横切面（标出 cell membrane / cell wall / nucleoid）；
// B：扫描电镜伪彩菌落与 1 µm 比例尺；
// C：细菌结构示意图（capsule、cell membrane、cell wall、inclusion body、
//    DNA (in nucleoid)、pili、flagella、ribosomes）。
// 说明：A/B 为电镜照片，用灰阶/彩色矢量纹理示意近似，标签与结构位置一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1326
#let H = 400
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 总标题
  txt(600, 38, [细菌的结构], size: 14pt, weight: "bold")

  // ================= A：透射电镜横切面 =================
  rect(8, 75, 412, 386, fill: rgb("#d3d3d3"), stroke: st(rgb("#888888"), 0.8pt))
  // 菌体横切面（不规则椭圆，边缘细胞壁/膜）
  let outer = ()
  for t in range(48) {
    let a = t * 360 / 48 * 1deg
    let rr = 1 + 0.035 * calc.sin(a * 5)
    let x = 210 + (188 * rr) * calc.cos(a)
    let y = 225 + (138 * rr) * calc.sin(a)
    outer.push((x, y))
  }
  poly(outer, close: true, fill: rgb("#6b6b6b"), stroke: st(rgb("#2a2a2a"), 3pt))
  // 细胞壁内的浅色层（细胞膜）
  let inner = ()
  for t in range(48) {
    let a = t * 360 / 48 * 1deg
    let rr = 1 + 0.03 * calc.sin(a * 4)
    let x = 210 + (176 * rr) * calc.cos(a)
    let y = 225 + (126 * rr) * calc.sin(a)
    inner.push((x, y))
  }
  poly(inner, close: true, fill: rgb("#c9c9c9"), stroke: st(rgb("#efefef"), 2.2pt))
  // 胞质颗粒
  for i in range(900) {
    let a = rnd(i) * 360 * 1deg
    let rr = calc.sqrt(rnd(i + 7))
    let x = 210 + 165 * rr * calc.cos(a)
    let y = 225 + 116 * rr * calc.sin(a)
    circle(x, y, 0.8 + rnd(i + 13) * 1.1, fill: rgb("#4a4a4a"))
  }
  // 中央类核（浅色纤维区）
  for j in range(9) {
    let q = ()
    for t in range(22) {
      let x = 120 + t * 8.5
      let y = 190 + j * 9 + 8 * calc.sin(t * 0.8 + j * 1.4)
      q.push((x, y))
    }
    poly(q, stroke: st(rgb("#e6e6e6"), 1.6pt))
  }
  // 标注（白色粗体 + 引线）
  txt(16, 152, [细胞膜], size: 8.5pt, weight: "bold", fill: white, anchor: "west")
  ln((95, 162), (82, 196), stroke: st(white, 1pt))
  txt(228, 318, [拟核], size: 8.5pt, weight: "bold", fill: white, anchor: "west")
  ln((286, 305), (286, 280), stroke: st(white, 1pt))
  txt(30, 360, [细胞壁], size: 8.5pt, weight: "bold", fill: white, anchor: "west")
  ln((90, 350), (118, 320), stroke: st(white, 1pt))

  // ================= B：扫描电镜伪彩菌落 =================
  rect(420, 75, 806, 386, fill: rgb("#20160f"), stroke: st(rgb("#888888"), 0.8pt))
  // 底衬粗糙颗粒
  for i in range(500) {
    let x = 422 + rnd(i + 200) * 382
    let y = 77 + rnd(i + 301) * 307
    circle(x, y, 1.4 + rnd(i + 11) * 2.2, fill: rgb("#5b4631"))
  }
  // 成簇的短杆菌（粉褐伪彩）
  let rods = ((478, 160, -18), (530, 150, 8), (585, 142, -12), (640, 158, 15),
              (705, 172, -22), (750, 210, 10), (472, 232, 25), (528, 235, -15),
              (590, 228, 12), (650, 250, 22), (720, 268, -18), (470, 305, -8),
              (525, 315, 16), (590, 318, -20), (655, 330, 10), (720, 340, 28))
  for (cx, cy, ang) in rods {
    let a = ang * 1deg
    let ca = calc.cos(a); let sa = calc.sin(a)
    let pts = ()
    for (dx, dy) in ((-26, -9), (26, -9), (34, 0), (26, 9), (-26, 9), (-34, 0)) {
      pts.push((cx + dx * ca - dy * sa, cy + dx * sa + dy * ca))
    }
    poly(pts, close: true, fill: rgb("#c98e6e"), stroke: st(rgb("#7a4a34"), 1pt))
    // 高光
    ln((cx - 20 * ca, cy - 20 * sa), (cx + 18 * ca, cy + 18 * sa), stroke: st(rgb("#e6b79b"), 2.4pt))
  }
  // 比例尺 1 µm
  ln((742, 344), (800, 344), stroke: st(white, 2.6pt))
  txt(771, 330, [1 µm], size: 9pt, weight: "bold", fill: white)

  // ================= C：细菌结构示意图 =================
  rect(816, 75, 1318, 386, fill: white, stroke: st(rgb("#777777"), 0.8pt))
  // 菌体轮廓：胶囊外层
  draw.rect(P(880, 138), P(1200, 322), radius: 88 * u, fill: rgb("#c8d4dc"), stroke: st(rgb("#5b7a94"), 1.6pt))
  // 细胞壁（中层）
  draw.rect(P(894, 152), P(1186, 308), radius: 74 * u, fill: rgb("#e6edf2"), stroke: st(rgb("#3f6785"), 2.2pt))
  // 细胞膜（内层）
  draw.rect(P(904, 162), P(1176, 298), radius: 64 * u, fill: rgb("#f6e6b8"), stroke: st(rgb("#3f6785"), 1.8pt))
  // 菌毛：四周短毛
  for i in range(34) {
    let t = i / 33
    let x = 885 + t * 310
    ln((x, 138), (x + 3, 124), stroke: st(rgb("#7a8a96"), 1.1pt))
    ln((x, 322), (x - 2, 336), stroke: st(rgb("#7a8a96"), 1.1pt))
  }
  for i in range(8) {
    let y = 158 + i * 21
    ln((880, y), (866, y + 4), stroke: st(rgb("#7a8a96"), 1.1pt))
    ln((1200, y), (1214, y - 3), stroke: st(rgb("#7a8a96"), 1.1pt))
  }
  // 鞭毛：右端两条波浪
  let flag(x0, y0, len, amp, ph) = {
    let q = ()
    for t in range(30) {
      let s = t / 29
      q.push((x0 + s * len, y0 + amp * calc.sin(s * 7.0 + ph)))
    }
    poly(q, stroke: st(rgb("#3c5a72"), 1.8pt))
  }
  flag(870, 250, -52, 10, 0)
  flag(870, 274, -52, 10, 1.8)
  // 内部：核区 DNA 丝团
  let dna = ((988, 236), (1010, 204), (1048, 196), (1080, 214), (1102, 244),
             (1080, 272), (1046, 280), (1012, 266), (998, 240), (1030, 218),
             (1066, 232), (1086, 252), (1058, 262), (1030, 250), (1040, 234))
  poly(dna, stroke: st(rgb("#1d3f78"), 2pt))
  // 包涵体（灰色圆斑）
  circle(1160, 210, 14, fill: rgb("#adb6bd"), stroke: st(rgb("#7a858d"), 1pt))
  circle(1185, 246, 10, fill: rgb("#adb6bd"), stroke: st(rgb("#7a858d"), 1pt))
  circle(1140, 275, 9, fill: rgb("#adb6bd"), stroke: st(rgb("#7a858d"), 1pt))
  // 核糖体（小点）
  for i in range(70) {
    let x = 918 + rnd(i + 600) * 240
    let y = 176 + rnd(i + 700) * 106
    circle(x, y, 1.5, fill: rgb("#b04a3a"))
  }
  // 标注与引线（全部位于示意图框内，避免出页/重叠）
  txt(858, 96, [荚膜], size: 8.5pt)
  ln((878, 106), (894, 140), stroke: st(ink, 0.8pt))
  txt(1070, 94, [细胞膜], size: 8.5pt)
  ln((1052, 106), (1040, 128), stroke: st(ink, 0.8pt))
  txt(1260, 150, [细胞壁], size: 8.5pt)
  ln((1224, 160), (1192, 176), stroke: st(ink, 0.8pt))
  txt(1200, 256, [包涵体], size: 8.5pt)
  ln((1180, 246), (1156, 220), stroke: st(ink, 0.8pt))
  txt(1140, 330, [DNA（在拟核中）], size: 8.5pt)
  ln((1108, 320), (1050, 284), stroke: st(ink, 0.8pt))
  txt(1175, 362, [核糖体], size: 8.5pt)
  ln((1132, 352), (1074, 300), stroke: st(ink, 0.8pt))
  txt(830, 300, [菌毛], size: 8.5pt, anchor: "west")
  ln((862, 294), (868, 284), stroke: st(ink, 0.8pt))
  txt(830, 362, [鞭毛], size: 8.5pt, anchor: "west")
  ln((868, 346), (876, 294), stroke: st(ink, 0.8pt))
})
