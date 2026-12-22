#import "template.typ": *
#show: book
#let fsv(..r) = $#fs(..r)$
#grid(columns: (1.6em, 1fr), column-gutter: 0.3em, align: (left + top, left + top), row-gutter: 0.35em,
  [a.], [Line one \ Line two],
  [b.], block(breakable: false)[#align(center)[$#fs(("pred", "‘come〈subj〉’"), ("subj", fsv(("pred", "‘pro’"))))$]],
  [c.], [C content]
)
