// 图 35.2　骨尖器、贝壳刮削器与双犬首木碗（原图 948×614，照片矢量示意近似）
// 语义：上部两幅特写（左三角形骨尖器，右半圆形贝刮削器），下部为黑色嵌贝双犬首木碗。
#import "_kit_pp.typ": *

#fig(948, 614, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 948, 614, fill: white)

  // 上方两幅特写的小画框
  rect(0, 0, 492, 250, fill: rgb("#f2f2f0"), stroke: st(rgb("#dddddd"), 0.6pt))
  rect(516, 0, 948, 250, fill: rgb("#f2f2f0"), stroke: st(rgb("#dddddd"), 0.6pt))

  // 左上：三角形骨尖器（尖向左）
  let bone = rgb("#e6d2a8")
  let bone-d = rgb("#b49a6a")
  pl(((28, 124), (120, 84), (236, 52), (322, 68), (424, 118), (430, 132), (330, 122), (220, 110), (110, 114)),
     fill: bone, stroke: st(bone-d, 0.9pt), close: true)
  pl(((40, 120), (230, 62), (410, 126)), stroke: st(rgb("#f4e8c9"), 1.6pt))
  for (x, y) in ((250, 78), (300, 96), (380, 112)) {
    ln((x, y), (x + 10, y + 4), stroke: st(rgb("#8a6a3e"), 0.7pt))
  }

  // 右上：半圆形贝壳刮削器（缺口朝下）
  let shell = rgb("#d8c48e")
  let shell-d = rgb("#8d7a4d")
  let shell-l = rgb("#efe3ba")
  let sp = (
    (556, 228), (566, 176), (600, 122), (656, 78), (730, 52), (812, 46), (880, 66),
    (932, 100), (952, 148), (946, 190), (904, 226), (850, 232), (820, 204), (790, 184),
    (754, 196), (726, 230), (680, 238), (620, 240),
  )
  curve(sp, fill: shell, stroke: st(shell-d, 1.1pt), close: true)
  curve(((570, 180), (640, 104), (740, 66), (840, 62), (930, 112), (944, 168)), fill: shell-l, stroke: none, close: true)
  // 贝壳风化纹与暗斑
  for (x, y, w) in ((620, 160, 90), (700, 110, 100), (800, 140, 80), (640, 210, 70), (840, 208, 70)) {
    curve(((x, y), (x + w * 0.5, y - 18), (x + w, y + 6)), stroke: st(shell-d, 0.8pt))
  }
  for (x, y, r) in ((680, 196, 14), (840, 110, 10), (760, 90, 8), (900, 160, 9)) {
    circle(x, y, r, fill: rgb("#6f6444"), stroke: none)
  }

  // ---------- 下部：双犬首木碗 ----------
  let black = rgb("#26231f")
  let black-l = rgb("#3d3831")
  let inlay = rgb("#e9d9b0")
  let wood-d = rgb("#3a2313")
  // 碗身（长椭圆船形）
  let bowl = (
    (212, 392), (330, 342), (500, 320), (660, 344), (760, 360), (800, 400),
    (790, 470), (720, 520), (560, 548), (400, 546), (280, 512), (206, 456),
  )
  curve(bowl, fill: black, stroke: st(rgb("#141210"), 1.2pt), close: true)
  // 碗口（椭圆内腔）
  ellipse(486, 372, 250, 44, fill: rgb("#4c463d"), stroke: st(rgb("#141210"), 1.2pt))
  ellipse(486, 380, 214, 30, fill: rgb("#2a2620"), stroke: none)
  // 底座
  rect(352, 520, 626, 560, fill: rgb("#1c1a17"), stroke: st(rgb("#0e0d0c"), 1pt), radius: 8pt)

  // 碗壁嵌贝纹（两排：半圆 + 十字纹）
  for i in range(0, 9) {
    let x = 310 + i * 44
    let y = 470 - i * 8
    curve(((x, y + 14), (x + 12, y - 12), (x + 26, y + 12)), fill: inlay, stroke: st(rgb("#8d7a4d"), 0.4pt), close: true)
  }
  for i in range(0, 8) {
    let x = 340 + i * 46
    let y = 430 - i * 8
    // 十字形嵌贝
    rect(x, y - 3, x + 22, y + 3, fill: inlay, stroke: none)
    rect(x + 9, y - 9, x + 13, y + 9, fill: inlay, stroke: none)
  }

  // 左犬首（面向左）
  let dog(head, x, y) = {
    // 首、吻、耳
    curve(((x, y), (x + 50, y - 34), (x + 120, y - 24), (x + 146, y + 8), (x + 100, y + 30), (x + 40, y + 34), (x - 8, y + 20)), fill: black-l, stroke: st(rgb("#100f0d"), 1pt), close: true)
    // 长吻
    pl(((x, y + 4), (x - 46, y + 22), (x - 40, y + 36), (x + 12, y + 28)), fill: rgb("#2c2823"), stroke: st(rgb("#100f0d"), 0.9pt), close: true)
    // 耳（上竖）
    pl(((x + 90, y - 26), (x + 122, y - 66), (x + 136, y - 24)), fill: black, stroke: st(rgb("#100f0d"), 1pt), close: true)
    // 眼（贝嵌）
    circle(x + 56, y - 2, 7, fill: inlay, stroke: st(rgb("#8d7a4d"), 0.4pt))
    // 颈领纹
    for j in range(0, 3) {
      rect(x + 132 + j * 16, y - 22, x + 144 + j * 16, y + 24, fill: inlay, stroke: none)
    }
  }
  dog(0, 244, 366)
  dog(0, 700, 356)
  // 左端卷曲的身体/尾（圆盘形）
  ellipse(196, 430, 54, 46, fill: black-l, stroke: st(rgb("#100f0d"), 1pt))
  for i in range(0, 5) {
    ellipse(196 + i * 3, 430, 44 - i * 8, 36 - i * 7, fill: none, stroke: st(inlay, 1.6pt))
  }
  // 右端装饰（小方格纹）
  pl(((784, 388), (860, 380), (884, 424), (824, 456), (778, 440)), fill: black-l, stroke: st(rgb("#100f0d"), 1pt), close: true)
  for i in range(0, 4) {
    for j in range(0, 3) {
      rect(800 + i * 16, 400 + j * 14, 812 + i * 16, 410 + j * 14, fill: inlay, stroke: none)
    }
  }
  // 碗底阴影
  ellipse(470, 566, 240, 16, fill: rgb("#e8e8e6"))
})
