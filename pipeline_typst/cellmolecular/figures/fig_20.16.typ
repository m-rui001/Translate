// 图 20.16 RNA 是首个信息存储分子：折叠、特异性与催化（核酶）
#import "_kit.typ": *
#let fs(n) = n * (11.5 / 1178) * 28.3465pt

// 双链茎：两条平行线 + 横档碱基对（labels 为若干 (上,下) 字母）
#let stem(P, x0, y0, x1, y1, w, labels) = {
  let dx = x1 - x0; let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len; let ny = dx / len
  let n = calc.max(labels.len(), 1)
  seg(P(x0 + nx * w, y0 + ny * w), P(x1 + nx * w, y1 + ny * w), lw: 4pt, color: black)
  seg(P(x0 - nx * w, y0 - ny * w), P(x1 - nx * w, y1 - ny * w), lw: 4pt, color: black)
  for k in range(n) {
    let t = (k + 0.5) / n
    let x = x0 + dx * t; let y = y0 + dy * t
    seg(P(x + nx * (w - 2), y + ny * (w - 2)), P(x - nx * (w - 2), y - ny * (w - 2)), lw: 2.5pt, color: black)
    if k < labels.len() {
      let lab = labels.at(k)
      txt(P(x + nx * (w + 15), y + ny * (w + 15)), lab.at(0), size: fs(20), weight: "bold")
      txt(P(x - nx * (w + 15), y - ny * (w + 15)), lab.at(1), size: fs(20), weight: "bold")
    }
  }
}

// 发夹环：半圆弧 + 内部放射短线
#let hairpin(P, cx, cy, r, a0, a1, dir) = {
  arc(P(cx, cy), r, r, a0, a1, lw: 4pt, color: black)
  let n = 7
  for k in range(n) {
    let a = (a0 + (a1 - a0) * (k + 0.5) / n) * 1deg
    let x = cx + r * 0.7 * calc.cos(a)
    let y = cy + r * 0.7 * calc.sin(a)
    seg(P(x, y), P(x + dir * 0 * calc.cos(a) + 14 * calc.cos(a), y + 14 * calc.sin(a)), lw: 2pt, color: black)
  }
}

#fig(1178, 859, (u, P) => {
  let fs(n) = fpt(n, u)
  txt(P(589, 35), "RNA：第一个信息存储分子", size: fs(50), weight: "bold")
  txt(P(589, 85), "形状、特异性、催化", size: fs(42), weight: "bold", style: "italic")
  // ===== 左侧：单发夹折叠 RNA（简化但形态清晰） =====
  // 顶端发夹
  hairpin(P, 190, 190, 55, 180, 360, 1)
  stem(P, 180, 235, 165, 330, 20, (("A", "U"), ("G", "C"), ("C", "G"), ("A", "U")))
  // 左臂
  stem(P, 155, 345, 145, 530, 18, (("C", "G"), ("A", "U"), ("G", "C"), ("C", "G")))
  // 右侧分支（带发夹）
  stem(P, 200, 420, 340, 380, 16, (("G", "C"), ("U", "A"), ("A", "U")))
  hairpin(P, 380, 360, 45, 280, 80, 1)
  // 下方分叉茎（两条）
  stem(P, 150, 550, 115, 720, 18, (("G", "C"), ("A", "U"), ("C", "G"), ("G", "C")))
  hairpin(P, 120, 745, 42, 0, 180, 1)
  stem(P, 215, 545, 260, 725, 18, (("U", "A"), ("C", "G"), ("G", "C"), ("A", "U")))
  hairpin(P, 265, 750, 42, 0, 180, 1)
  // 中段弯折连接
  poly((P(165, 330), P(200, 330), P(225, 345)), lw: 4pt, color: black)
  poly((P(145, 530), P(175, 550), P(215, 545)), lw: 4pt, color: black)
  // 碱基标签
  txt(P(150, 305), "A", size: fs(24), weight: "bold")
  txt(P(230, 305), "U", size: fs(24), weight: "bold")
  // 说明文字（放在底部空白区，避免覆盖）
  txtl(P(620, 430), ("H键可折叠", "RNA 转化为复杂的", "形状。"), size: fs(36), lh: 1.08, weight: "bold")
  // 右侧箭头
  arrow(P(500, 390), P(690, 390), lw: 7pt, color: black, head: 22)
  // 右上说明
  txtl(P(750, 115), ("今天，RNA 称为", "核酶可以催化", "他们自己合成的。"), size: fs(36), lh: 1.06, weight: "bold")
  // 弯曲粗箭头
  bez((P(900, 260), P(880, 330), P(880, 400), P(910, 425)), lw: 6pt, color: black)
  arrow(P(905, 420), P(925, 435), lw: 6pt, color: black, head: 20)
  // 小核酶（简化）
  hairpin(P, 1000, 300, 38, 180, 360, 1)
  stem(P, 990, 338, 980, 400, 14, (("C", "G"), ("A", "U")))
  stem(P, 1010, 400, 1080, 395, 13, (("G", "C"), ("U", "A")))
  hairpin(P, 1115, 390, 30, 280, 60, 1)
  stem(P, 980, 410, 950, 520, 14, (("G", "C"), ("A", "U"), ("U", "A")))
  stem(P, 1000, 415, 1030, 525, 14, (("A", "U"), ("G", "C"), ("G", "C")))
  hairpin(P, 955, 540, 34, 0, 180, 1)
  hairpin(P, 1040, 545, 34, 0, 180, 1)
  // 右下说明
  txtl(P(750, 560), ("...在核糖体中，", "rRNA 催化肽", "键的形成。"), size: fs(36), lh: 1.06, weight: "bold")
})
