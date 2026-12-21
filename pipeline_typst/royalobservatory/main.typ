#import "template.typ": *
#show: book

#cover-page()
#title-page()
#copyright-page()

#include "chapters/frontmatter.typ"

#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/intro.typ"
#pagebreak(weak: true)
#include "chapters/ch1.typ"
#pagebreak(weak: true)
#include "chapters/ch2.typ"
#pagebreak(weak: true)
#include "chapters/ch3.typ"
#pagebreak(weak: true)
#include "chapters/ch4.typ"
#pagebreak(weak: true)
#include "chapters/conclusion.typ"
#pagebreak(weak: true)
#include "chapters/bibliography.typ"
#pagebreak(weak: true)
#include "chapters/index.typ"
