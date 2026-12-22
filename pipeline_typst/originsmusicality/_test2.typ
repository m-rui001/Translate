#import "template.typ": *
#import "figures.typ": *
#context [
  #for (n, f) in (("1.1", fig1_1), ("1.2", fig1_2), ("1.3", fig1_3), ("1.4", fig1_4), ("1.5", fig1_5)) [
    #n: #measure(f()).width x #measure(f()).height \
  ]
]
