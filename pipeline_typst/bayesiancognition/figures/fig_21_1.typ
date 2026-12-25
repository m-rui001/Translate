// 图 21.1 —— Kanizsa 风格的黑色圆与半圆构图（原图 707×699）
// 仅由实心圆与半圆组成，白色“看不见的正方形”把被截断的半圆知觉为完整黑圆。
#import "_kit.typ": *
#let W = 707
#let H = 699
#let K = kit(W, H, wcm: 11.5)
#let (circle, rect) = (K.circle, K.rect)
#set page(width: 11.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let blk = rgb("#222222")
    let circles = ((48,100,36),(136,80,14),(304,94,34),(366,170,26),(446,160,26),(566,76,36),(596,152,34),(140,230,32),(382,244,24),(330,268,22),(486,246,46),(648,120,12),(562,196,14),(508,250,14),(374,286,14),(346,350,34),(470,400,38),(594,360,36),(220,370,26),(468,424,10),(286,488,24),(300,600,24),(500,580,34),(600,634,24),(66,430,32),(140,440,32),(42,316,10),(70,520,30))
    for (x, y, r) in circles { circle(x, y, r, fill: blk, stroke: none) }
    // 半圆/扇形（被白方块截断）
    let half(x, y, r, dir) = {
      // 标准半圆：dir 0=右半, 1=左半, 2=上半, 3=下半
      let pts = range(0, 25).map(i => {
        let t = i / 24.0
        if dir == 0 { let a = -calc.pi / 2 + calc.pi * t; (x + r * calc.cos(a), y + r * calc.sin(a)) }
        else if dir == 1 { let a = calc.pi / 2 + calc.pi * t; (x + r * calc.cos(a), y + r * calc.sin(a)) }
        else if dir == 2 { let a = calc.pi * t; (x + r * calc.cos(a), y - r * calc.sin(a)) }
        else { let a = calc.pi * t; (x + r * calc.cos(a), y + r * calc.sin(a)) }
      })
      (K.polygon)(pts, fill: blk, stroke: none)
    }
    // 左上大扇形、上中半圆、左中半圆、右中半圆、左下、下中、右下
    half(170, 190, 56, 0); half(430, 110, 50, 3); half(130, 300, 34, 0)
    half(520, 300, 58, 1); half(190, 520, 52, 0); half(350, 520, 50, 2); half(600, 460, 80, 1)
    half(64, 560, 44, 0); half(600, 576, 44, 1)
  })
}
