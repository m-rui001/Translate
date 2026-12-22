#import "template.typ": *
#show: book
#cover-page()
#title-page()
#copyright-page()
#include "chapters/00_series.typ"
#toc-page()
#set page(numbering: "1", margin: (left: 2.05cm, right: 2.05cm, top: 2.1cm, bottom: 2.0cm))
#counter(page).update(1)
#include "chapters/00_preface.typ"
