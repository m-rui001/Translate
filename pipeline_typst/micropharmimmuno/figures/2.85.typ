// =====================================================================
// 图 2.85 —— 克雅病(Creutzfeldt–Jakob disease, CJD)：
//   (a) 脑 MRI 轴位像：正常脑 vs CJD 脑（皮层/基底节信号增高）；
//   (b) 脑组织切片：正常脑组织 vs CJD 患者脑组织的海绵状病变(空泡)
// 原图：2.85.jpg（934×444）；影像/显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 934
#let H = 444
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

// 脑轴位 MRI 示意（cx, cy：脑中心；brighter: CJD 皮层信号增高）
#let brainmri(cx, cy, w: 190, h: 300, cjd: false) = {
  // 黑色背景
  draw.rect(P(cx - w / 2 - 6, cy - h / 2 - 4), P(cx + w / 2 + 6, cy + h / 2 + 4), fill: rgb("#0a0a0a"), stroke: none)
  // 头部轮廓（灰色头皮）
  let outer = ()
  for i in range(36) {
    let a = i / 36 * 360deg
    outer.push((cx + (w / 2) * calc.cos(a), cy + (h / 2) * calc.sin(a)))
  }
  curve(outer, fill: rgb("#8a8a8a"), stroke: none, close: true)
  // 脑实质
  let brain = ()
  for i in range(36) {
    let a = i / 36 * 360deg
    brain.push((cx + (w / 2 - 12) * calc.cos(a), cy + (h / 2 - 14) * calc.sin(a)))
  }
  curve(brain, fill: if cjd { rgb("#a8a8a0") } else { rgb("#c8c8c0") }, stroke: st(rgb("#2a2a2a"), 1.4pt), close: true)
  // 纵裂与脑室
  draw.line(P(cx, cy - h / 2 + 16), P(cx, cy + 20), stroke: st(rgb("#3a3a3a"), 2.4pt))
  draw.line(P(cx, cy + 40), P(cx, cy + h / 2 - 18), stroke: st(rgb("#3a3a3a"), 2.2pt))
  // 侧脑室（蝴蝶形暗区）
  curve(((cx - 34, cy - 20), (cx - 16, cy - 32), (cx - 4, cy - 18), (cx, cy - 4), (cx + 4, cy - 18),
         (cx + 16, cy - 32), (cx + 34, cy - 20), (cx + 26, cy + 8), (cx + 4, cy + 8), (cx, cy - 2),
         (cx - 4, cy + 8), (cx - 26, cy + 8)),
        fill: rgb("#2a2a2a"), stroke: st(rgb("#1a1a1a"), 1.2pt), close: true)
  // 皮层脑沟（弯曲细线，左右对称分布）
  for sx in (-1, 1) {
    for i in range(7) {
      let yy = cy - h / 2 + 60 + i * 32
      let xx = cx + sx * (w / 2 - 26)
      curve(((xx - sx * 4, yy), (xx - sx * 22, yy - 8), (xx - sx * 40, yy + 4), (xx - sx * 56, yy - 4)),
            stroke: st(rgb("#5a5a56"), 2.2pt))
      curve(((xx - sx * 34, yy + 14), (xx - sx * 50, yy + 8), (xx - sx * 62, yy + 18)),
            stroke: st(rgb("#5a5a56"), 1.8pt))
    }
  }
  // 基底节（中央两侧灰质团）
  for sx in (-1, 1) {
    curve(((cx + sx * 22, cy - 14), (cx + sx * 40, cy - 10), (cx + sx * 40, cy + 22), (cx + sx * 24, cy + 26)),
          fill: if cjd { rgb("#e0e0d8") } else { rgb("#9a9a92") }, stroke: st(rgb("#4a4a4a"), 1.2pt), close: true)
  }
  // 小脑（下方中线后部）
  curve(((cx - 30, cy + 96), (cx, cy + 108), (cx + 30, cy + 96), (cx + 20, cy + 122), (cx - 20, cy + 122)),
        fill: rgb("#b8b8b0"), stroke: st(rgb("#4a4a4a"), 1.2pt), close: true)
  // CJD：皮层带状高信号（亮）
  if cjd {
    for sx in (-1, 1) {
      for i in range(6) {
        let yy = cy - h / 2 + 80 + i * 30
        let xx = cx + sx * (w / 2 - 30)
        curve(((xx, yy), (xx - sx * 16, yy - 6), (xx - sx * 30, yy + 2)), stroke: st(rgb("#f4f4e8"), 4pt))
      }
    }
    // 高信号基底节区
    circle(cx - 31, cy + 8, 9, fill: rgb("#f4f4e8"), stroke: none)
    circle(cx + 31, cy + 8, 9, fill: rgb("#f4f4e8"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 两幅脑 MRI =================
  brainmri(112, 224, w: 200, h: 310, cjd: false)
  brainmri(380, 224, w: 200, h: 310, cjd: true)
  txt(112, 412, [正常脑], size: 9.8pt)
  txt(380, 412, [CJD 患者脑], size: 9.8pt)
  txt(230, 436, [(a)], size: 9.4pt)

  // ================= (b) 脑组织切片（上：正常；下：CJD 海绵状病变）=================
  // ---- 上图：正常脑组织（粉褐色神经毡 + 细胞核网格）----
  draw.rect(P(560, 2), P(930, 146), fill: rgb("#e0c0b8"), stroke: none)
  for i in range(140) {
    let px = 564 + calc.rem(i * 23, 360)
    let py = 6 + calc.rem(i * 17, 136)
    let rr = 3 + calc.rem(i, 3) * 1.6
    circle(px, py, rr, fill: rgb("#d09a90"), stroke: st(rgb("#a86a60"), 0.9pt))
    if calc.rem(i, 3) == 0 {
      circle(px + 2, py - 1, 1.4, fill: rgb("#7a4a68"), stroke: none)
    }
  }
  // 细血管（红色细线）
  for i in range(5) {
    curve(((570, 14 + i * 28), (650, 20 + i * 26), (740, 12 + i * 28), (840, 22 + i * 26), (926, 14 + i * 26)),
          stroke: st(rgb("#b85a50"), 1.6pt))
  }
  txt(745, 172, [正常脑组织], size: 9.8pt)

  // ---- 下图：CJD 脑组织（粉红背景 + 大量白色海绵状空泡 + 深染核）----
  draw.rect(P(560, 216), P(930, 360), fill: rgb("#e8a8b8"), stroke: none)
  for i in range(70) {
    let px = 566 + calc.rem(i * 47, 356)
    let py = 222 + calc.rem(i * 29, 132)
    let rr = 4 + calc.rem(i * 7, 5) * 2.4
    // 空泡（白色圆，细边）
    circle(px, py, rr, fill: rgb("#fdf6f4"), stroke: st(rgb("#c88898"), 1pt))
  }
  // 散在紫蓝色细胞核
  for i in range(80) {
    let px = 566 + calc.rem(i * 31 + 11, 354)
    let py = 224 + calc.rem(i * 43 + 7, 130)
    circle(px, py, 2 + calc.rem(i, 2), fill: rgb("#8a3a7a"), stroke: none)
  }
  // 小血管
  for i in range(4) {
    curve(((580, 250 + i * 26), (670, 244 + i * 28), (770, 256 + i * 24), (920, 248 + i * 28)),
          stroke: st(rgb("#c04a60"), 2pt))
  }
  txt(745, 382, [脑组织中海绵样病变], size: 9.4pt)
  txt(745, 398, [CJD 患者的], size: 9.4pt)
  txt(745, 436, [(b)], size: 9.4pt)
})
