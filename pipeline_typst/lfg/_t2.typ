#import "template.typ": *
#show: book
#canvas(length: 1cm, {
  draw.content((1,1), text(size: 8pt, [左对齐]), anchor: "west")
  draw.content((1,0.5), text(size: 8pt, [居中]))
})
