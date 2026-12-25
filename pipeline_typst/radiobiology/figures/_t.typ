#set page(width: 6cm, height: 4cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#context canvas({
  import draw: *
  rect((0,0),(6,-4), fill: white, stroke:none)
  draw.content((3,-3.5), text(size: 8pt)[测试])
})
#place(top+left, dx: 1cm, dy: 0.5cm, image("_t_img.png", width: 3cm))
