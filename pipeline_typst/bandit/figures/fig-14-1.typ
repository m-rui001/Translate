// =====================================================================
// 图 14.1 —— 英文字母表（含空格）的霍夫曼编码
// 原图：figures/fig-14-1.png（487×449）
// 三组“字母 | 编码”表：左组 10 行（空格与 E..R），中组 10 行（L..G），
// 右组 7 行（B..Z）。字母列为浅灰底、编码列为灰底。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 487
#let H = 449
#let WCM = 9.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let letfill = rgb("#ececec")
#let codefill = rgb("#c2c2c2")

// 三组数据：(字母, 编码)
#let block1 = (
  ("space", "111"), ("E", "010"), ("T", "1101"), ("A", "1011"), ("O", "1001"),
  ("I", "1000"), ("N", "0111"), ("S", "0011"), ("H", "0010"), ("R", "0001"),
)
#let block2 = (
  ("L", "10101"), ("D", "01101"), ("C", "00001"), ("U", "00000"), ("F", "110011"),
  ("M", "110010"), ("W", "110001"), ("Y", "101001"), ("P", "101000"), ("G", "011001"),
)
#let block3 = (
  ("B", "011000"), ("V", "1100000"), ("K", "11000011"), ("X", "110000100"),
  ("J", "1100001011"), ("Q", "11000010101"), ("Z", "11000010100"),
)

// 绘制一组表格：x0 为左边界，xmid 为字母列与编码列的分界，x1 为右边界，ymax 为底边
#let block(x0, xmid, x1, ymax, rows) = {
  let rh = (ymax - 28) / rows.len()
  for (i, row) in rows.enumerate() {
    let (letter, code) = row
    let y0 = 28 + i * rh
    let y1 = y0 + rh
    // 底色
    rect(x0, y0, xmid, y1, fill: letfill, stroke: none)
    rect(xmid, y0, x1, y1, fill: codefill, stroke: none)
    // 文字
    let lab = if letter == "space" { [ ] } else { letter }
    txt((x0 + xmid) / 2, (y0 + y1) / 2 + 0.5, lab, size: 9.5pt)
    txt((xmid + x1) / 2, (y0 + y1) / 2 + 0.5, code, size: 9.5pt)
  }
  // 横线
  for i in range(rows.len() + 1) {
    let y = 28 + i * rh
    ln((x0, y), (x1, y), stroke: st(ink, 0.9pt))
  }
  // 竖线
  ln((x0, 28), (x0, ymax), stroke: st(ink, 0.9pt))
  ln((xmid, 28), (xmid, ymax), stroke: st(ink, 0.9pt))
  ln((x1, 28), (x1, ymax), stroke: st(ink, 0.9pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  block(28, 67, 140, 419, block1)
  block(140, 177, 270, 419, block2)
  block(270, 306, 458, 302, block3)
})
