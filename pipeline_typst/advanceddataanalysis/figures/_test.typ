#set page(width: 5cm, height: 4cm, margin: 0pt)
#import "_adakit.typ": *
#let P(x,y) = (x*0.05, -y*0.05)
#context canvas(length: 1cm, {
  draw.rect((0,0), (5,-4), fill: white, stroke: none)
  poly((P(0,0), P(20,20), P(40,10)), stroke: 1pt)
  pt(P(20,20))
  txt(P(50,50), "测试 abc")
})
