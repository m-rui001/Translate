// =====================================================================
// 图 3.4 —— 皮肤损害类型（Types of Skin Lesions）：8 个皮肤三维剖面块
// 原图：3.4.png（720×384）
// 上行：crust（痂）、cyst（囊肿）、macule（斑疹）、papule（丘疹）
// 下行：pustule（脓疱）、ulcer（溃疡）、vesicle（水疱）、wheal（风团）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 384
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let epi = rgb("#f4c4b4")
#let epi-d = rgb("#d09480")
#let derm = rgb("#c8d8d8")
#let derm-d = rgb("#8aa0a4")
#let fat = rgb("#f4e2a0")
#let fat-d = rgb("#c8a860")
#let sidec = rgb("#f0d4b0")
#let side-d = rgb("#b89468")
#let vesic = rgb("#c8e0ec")
#let vesic-d = rgb("#6a9ab8")
#let pus = rgb("#f0d868")
#let pus-d = rgb("#b89a30")
#let lesionred = rgb("#d85048")
#let lesionred-d = rgb("#9a2a24")

// 皮肤块（x,y 为左上基准点），kind 指定损害类型
#let skinblock(x, y, kind) = {
  // ---- 顶面（表皮多边形）----
  let top = ((x + 8, y + 34), (x + 30, y + 4), (x + 134, y + 4), (x + 112, y + 34))
  pl(top, fill: epi, stroke: st(epi-d, 1.4pt), close: true)
  // 顶面高光
  curve(((x + 34, y + 12), (x + 80, y + 8), (x + 122, y + 10)), stroke: st(rgb("#fae0d4"), 4pt))

  // ---- 正左面（三层：表皮 / 真皮 / 皮下脂肪）----
  let lx0 = x + 8
  let lx1 = x + 112
  let ly0 = y + 34
  let ly1 = y + 128
  // 表皮层（浅粉）
  pl(((lx0, ly0), (lx1, ly0), (lx1, ly0 + 16), (lx0, ly0 + 18)), fill: epi, stroke: st(epi-d, 1.2pt), close: true)
  // 真皮层（浅蓝灰）
  pl(((lx0, ly0 + 18), (lx1, ly0 + 16), (lx1, ly0 + 68), (lx0, ly0 + 70)), fill: derm, stroke: st(derm-d, 1.2pt), close: true)
  // 皮下脂肪层（黄色 + 脂肪小叶圆）
  pl(((lx0, ly0 + 70), (lx1, ly0 + 68), (lx1, ly1), (lx0, ly1 + 2)), fill: fat, stroke: st(fat-d, 1.2pt), close: true)
  for i in range(6) {
    let fx = lx0 + 12 + i * 16
    circle(fx, ly0 + 86 + 4 * calc.sin(i * 1.3), 8, fill: rgb("#f8ecc0"), stroke: st(fat-d, 1pt))
  }
  // 真皮内血管（红/蓝细线）与腺体
  for (x0, x1, col) in ((lx0 + 14, lx0 + 30, rgb("#d85050")), (lx0 + 60, lx0 + 88, rgb("#4a78c8")),
                         (lx0 + 90, lx0 + 106, rgb("#d85050"))) {
    curve(((x0, ly0 + 64), (x0 + 6, ly0 + 44), (x1, ly0 + 30), (x1 - 4, ly0 + 24)), stroke: st(col, 1.8pt))
    circle(x1 - 4, ly0 + 24, 3, fill: col, stroke: none)
  }
  // 真皮浅层波浪（乳头层）
  curve(((lx0, ly0 + 22), (lx0 + 20, ly0 + 18), (lx0 + 44, ly0 + 22), (lx0 + 70, ly0 + 18), (lx1, ly0 + 20)),
        stroke: st(epi-d, 1.4pt))

  // ---- 右侧面（透视侧面）----
  pl(((lx1, ly0), (x + 134, y + 4), (x + 134, y + 98), (lx1, ly1)),
     fill: sidec, stroke: st(side-d, 1.2pt), close: true)
  // 侧面色带
  pl(((lx1, ly0 + 18), (x + 134, y + 22), (x + 134, y + 34), (lx1, ly0 + 18)),
     fill: rgb("#e8b8a8"), stroke: none, close: true)
  pl(((lx1, ly0 + 70), (x + 134, y + 40), (x + 134, y + 98), (lx1, ly1)),
     fill: rgb("#f0dca0"), stroke: none, close: true)

  // ---- 顶面 / 剖面损害 ----
  let cx = x + 62
  if kind == "crust" {
    // 红褐色痂：不规则结痂隆起
    let p = ((cx - 30, y + 20), (cx - 24, y + 8), (cx - 8, y + 3), (cx + 14, y + 6), (cx + 28, y + 14),
             (cx + 24, y + 24), (cx + 8, y + 30), (cx - 14, y + 28))
    curve(p, fill: rgb("#c05a40"), stroke: st(rgb("#7a2a18"), 1.6pt), close: true)
    curve(((cx - 16, y + 12), (cx, y + 18), (cx + 16, y + 12)), stroke: st(rgb("#e08a70"), 2pt))
  } else if kind == "cyst" {
    // 皮下灰蓝色囊肿（大椭圆，半透明感）
    let p = range(28).map(i => {
      let t = i / 28 * 2 * calc.pi
      (cx + 46 * calc.cos(t), y + 28 + 24 * calc.sin(t))
    })
    curve(p, fill: rgb("#d8e4e8"), stroke: st(rgb("#8aa0b0"), 2pt), close: true)
    let p2 = range(24).map(i => {
      let t = i / 24 * 2 * calc.pi
      (cx + 34 * calc.cos(t), y + 28 + 17 * calc.sin(t))
    })
    curve(p2, fill: rgb("#b8c8d0"), stroke: st(rgb("#7a90a0"), 1.4pt), close: true)
    curve(((cx - 20, y + 20), (cx - 6, y + 14), (cx + 12, y + 16)), stroke: st(rgb("#eef4f6"), 4pt))
  } else if kind == "macule" {
    // 斑疹：顶面平坦的灰褐色色素斑
    let p = range(22).map(i => {
      let t = i / 22 * 2 * calc.pi
      (cx + 26 * calc.cos(t), y + 22 + 13 * calc.sin(t))
    })
    curve(p, fill: rgb("#8a6a5a"), stroke: none, close: true)
    let p2 = range(18).map(i => {
      let t = i / 18 * 2 * calc.pi
      (cx + 15 * calc.cos(t), y + 22 + 7 * calc.sin(t))
    })
    curve(p2, fill: rgb("#6a4a3a"), stroke: none, close: true)
  } else if kind == "papule" {
    // 丘疹：小而坚实的肤色隆起
    circle(cx, y + 20, 19, fill: rgb("#f2b8a8"), stroke: st(rgb("#c88878"), 1.6pt))
    circle(cx - 4, y + 15, 10, fill: rgb("#fae0d4"), stroke: none)
    curve(((cx - 18, y + 30), (cx, y + 38), (cx + 18, y + 30)), stroke: st(rgb("#c88878"), 1.6pt))
  } else if kind == "pustule" {
    // 脓疱：黄色脓液充盈的隆起
    circle(cx, y + 22, 34, fill: rgb("#f6e4b0"), stroke: st(rgb("#c8b060"), 2pt))
    circle(cx, y + 22, 26, fill: pus, stroke: st(pus-d, 1.4pt))
    circle(cx - 8, y + 12, 10, fill: rgb("#fbf4c8"), stroke: none)
    // 周围红晕
    curve(((cx - 38, y + 34), (cx, y + 52), (cx + 38, y + 34)), stroke: st(rgb("#e0a090"), 6pt))
  } else if kind == "ulcer" {
    // 溃疡：表皮与真皮缺损形成凹坑
    let crater = ((cx - 42, y + 32), (cx - 34, y + 16), (cx - 10, y + 12), (cx + 14, y + 12),
                  (cx + 38, y + 18), (cx + 44, y + 34), (cx + 30, y + 48), (cx + 8, y + 62),
                  (cx - 16, y + 62), (cx - 34, y + 48))
    curve(crater, fill: rgb("#e87868"), stroke: st(rgb("#a8483a"), 2pt), close: true)
    // 坑底更深的红色
    let bottom = ((cx - 26, y + 40), (cx - 8, y + 34), (cx + 16, y + 34), (cx + 28, y + 44),
                  (cx + 12, y + 54), (cx - 10, y + 54))
    curve(bottom, fill: rgb("#c8503a"), stroke: st(rgb("#8a3020"), 1.4pt), close: true)
    // 剖面延伸（在正面的表皮/真皮上画出向下凹陷）
    pl(((x + 40, y + 34), (x + 84, y + 34), (x + 78, y + 62), (x + 46, y + 62)),
       fill: rgb("#e87868"), stroke: st(rgb("#a8483a"), 1.6pt), close: true)
    // 凹坑底高光
    curve(((cx - 12, y + 44), (cx, y + 40), (cx + 12, y + 44)), stroke: st(rgb("#f0a090"), 3pt))
  } else if kind == "vesicle" {
    // 水疱：薄壁、内含清亮液体的浅蓝小泡
    let dome = ((cx - 34, y + 28), (cx - 30, y + 12), (cx - 14, y + 4), (cx + 8, y + 4), (cx + 26, y + 10),
                (cx + 34, y + 22), (cx + 32, y + 30), (cx - 32, y + 30))
    curve(dome, fill: vesic, stroke: st(vesic-d, 2pt), close: true)
    curve(((cx - 22, y + 14), (cx - 6, y + 8), (cx + 14, y + 10)), stroke: st(rgb("#eef8fc"), 4pt))
    // 底部红晕
    curve(((cx - 36, y + 32), (cx, y + 40), (cx + 36, y + 32)), stroke: st(rgb("#e8a096"), 4pt))
  } else if kind == "wheal" {
    // 风团：顶面平坦隆起的淡粉色水肿斑块
    let p = range(30).map(i => {
      let t = i / 30 * 2 * calc.pi
      (cx + 40 * calc.cos(t), y + 20 + 16 * calc.sin(t))
    })
    curve(p, fill: rgb("#f8d0c0"), stroke: st(rgb("#e0a090"), 1.8pt), close: true)
    let p2 = range(24).map(i => {
      let t = i / 24 * 2 * calc.pi
      (cx + 28 * calc.cos(t), y + 19 + 10 * calc.sin(t))
    })
    curve(p2, fill: rgb("#fbe4d8"), stroke: st(rgb("#e8b8a8"), 1.2pt), close: true)
  }
  // ---- 底部文字 ----
  let kn = ("crust": "痂", "cyst": "囊肿", "macule": "斑疹", "papule": "丘疹", "pustule": "脓疱", "ulcer": "溃疡", "vesicle": "水疱", "wheal": "风团")
  txt(cx, y + 142, kn.at(kind), size: 8.8pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(355, 12, [皮肤病变类型], size: 10.5pt, weight: "bold")

  // 上行
  skinblock(30, 28, "crust")
  skinblock(205, 28, "cyst")
  skinblock(380, 28, "macule")
  skinblock(555, 28, "papule")
  // 下行
  skinblock(30, 214, "pustule")
  skinblock(205, 214, "ulcer")
  skinblock(380, 214, "vesicle")
  skinblock(555, 214, "wheal")
})
