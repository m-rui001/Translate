// 图 7.1　脑功能激活图（六视图 + t 值色标）
// 原图：figures/7.1.png（749×451）
// 说明：照片/脑成像类子图，采用矢量示意近似：灰色脑轮廓 + 红/橙/黄激活区，
// 六个视图位置、色标（5.6–18）、t 标签与左/右标注均与原图对应。
#import "kit_es.typ": *

// 用若干正弦扰动生成不规则椭圆轮廓
#let blob(P, cx, cy, rx, ry, fill, seed: 0.0, stroke: none) = {
  let pts = ()
  for i in range(48) {
    let a = i * 2 * calc.pi / 48
    let k = 1 + 0.08 * calc.sin(3 * a + seed) + 0.05 * calc.cos(5 * a + seed * 1.7)
    pts.push((cx + rx * k * calc.cos(a), cy + ry * k * calc.sin(a)))
  }
  poly(P, pts, fill: fill, stroke: stroke, width: 0.5)
}

#let W = 749
#let H = 451
#escanvas(W, H, 12cm, (P, u) => {
  let gr = rgb("#d8d8d8")
  let gd = rgb("#a8a8a8")
  let wh = rgb("#f4f4f4")
  let red = rgb("#dd2200")
  let org = rgb("#ff6600")
  let yel = rgb("#ffdd00")

  // ===== 上排左：外侧面（左半球） =====
  blob(P, 120, 105, 105, 62, gr, seed: 0.3)
  blob(P, 115, 120, 78, 45, gd, seed: 1.1)
  blob(P, 80, 150, 55, 32, gr, seed: 2.0)
  blob(P, 150, 85, 60, 34, wh, seed: 0.8)
  // 激活斑块（红/橙/黄）
  blob(P, 160, 95, 48, 38, red, seed: 0.4)
  blob(P, 165, 100, 34, 28, org, seed: 1.3)
  blob(P, 170, 118, 16, 14, yel, seed: 0.9)
  blob(P, 80, 105, 22, 16, red, seed: 2.2)
  blob(P, 55, 125, 12, 9, org, seed: 1.9)

  // ===== 上排中：轴位（左右半球） =====
  blob(P, 302, 95, 44, 82, gr, seed: 0.5)
  blob(P, 368, 95, 44, 82, gr, seed: 1.4)
  blob(P, 302, 145, 26, 30, org, seed: 0.9)
  blob(P, 300, 100, 16, 24, red, seed: 1.1)
  blob(P, 300, 138, 11, 14, yel, seed: 0.4)
  blob(P, 368, 145, 24, 30, red, seed: 1.7)
  blob(P, 372, 150, 14, 20, org, seed: 0.6)
  blob(P, 365, 60, 12, 20, red, seed: 2.1)

  // ===== 上排右：外侧面（右半球） =====
  blob(P, 545, 100, 105, 60, gr, seed: 1.2)
  blob(P, 550, 115, 78, 44, gd, seed: 0.2)
  blob(P, 590, 145, 55, 30, gr, seed: 2.6)
  blob(P, 500, 80, 58, 34, wh, seed: 1.0)
  blob(P, 505, 95, 42, 34, red, seed: 0.7)
  blob(P, 500, 100, 28, 24, org, seed: 1.5)
  blob(P, 495, 118, 13, 12, yel, seed: 0.9)
  blob(P, 590, 95, 24, 16, org, seed: 2.0)
  blob(P, 545, 145, 28, 14, red, seed: 1.3)

  // ===== 下排左：内侧面（左半球） =====
  blob(P, 105, 295, 100, 58, gr, seed: 0.9)
  blob(P, 120, 315, 72, 42, gd, seed: 1.8)
  blob(P, 150, 285, 55, 34, wh, seed: 0.3)
  blob(P, 45, 300, 28, 34, red, seed: 1.1)
  blob(P, 42, 310, 18, 22, org, seed: 0.5)
  blob(P, 38, 322, 10, 11, yel, seed: 1.6)
  blob(P, 80, 300, 16, 12, red, seed: 2.4)
  blob(P, 160, 330, 14, 10, red, seed: 0.8)

  // ===== 下排中：腹面（左右半球） =====
  blob(P, 298, 300, 42, 78, gr, seed: 1.5)
  blob(P, 366, 290, 42, 76, gr, seed: 0.4)
  blob(P, 300, 250, 24, 30, org, seed: 0.9)
  blob(P, 298, 245, 16, 18, yel, seed: 1.8)
  blob(P, 360, 245, 24, 28, red, seed: 2.2)
  blob(P, 364, 250, 14, 18, org, seed: 0.6)
  blob(P, 300, 350, 12, 14, red, seed: 1.2)

  // ===== 下排右：内侧面（右半球） =====
  blob(P, 540, 292, 100, 58, gr, seed: 2.0)
  blob(P, 530, 310, 72, 42, gd, seed: 0.8)
  blob(P, 500, 280, 55, 34, wh, seed: 1.6)
  blob(P, 625, 298, 30, 34, red, seed: 0.5)
  blob(P, 628, 308, 18, 22, org, seed: 1.3)
  blob(P, 632, 318, 9, 10, yel, seed: 0.2)
  blob(P, 595, 275, 18, 12, red, seed: 2.1)
  blob(P, 520, 330, 14, 10, red, seed: 1.0)

  // ===== 右侧色标 =====
  // 由黄（上）经橙到红（下）的渐变色条，用多条色带近似
  let cbx0 = 694
  let cbx1 = 718
  let cby0 = 140
  let cby1 = 315
  let n = 24
  for i in range(n) {
    let t = 1 - i / (n - 1)
    let (rr, gg) = if t < 0.5 {
      (int(calc.round(255)), int(calc.round(176 + 45 * (t * 2))))
    } else {
      (int(calc.round(255)), int(calc.round(51 + 125 * ((t - 0.5) * 2))))
    }
    let col = rgb(rr, gg, 0)
    let ya = cby1 - (cby1 - cby0) * i / n
    let yb = cby1 - (cby1 - cby0) * (i + 1) / n
    draw.rect(P(cbx0, ya), P(cbx1, yb), fill: col, stroke: none)
  }
  draw.rect(P(cbx0, cby0), P(cbx1, cby1), fill: none, stroke: (paint: black, thickness: 0.6pt))
  T(P, 690, 128, "18", size: 11, anchor: "east")
  T(P, 738, 225, "t", size: 12, anchor: "west")
  T(P, 690, 345, "5.6", size: 11, anchor: "east")

  // 左 / 右 标注
  T(P, 44, 420, "左", size: 11)
  T(P, 630, 420, "右", size: 11)
})
