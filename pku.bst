% gbt7714-numerical.bst (simplified clean version for LaTeX BibTeX)
% GB/T 7714-2015 numerical style (simplified implementation)
% Suitable for Chinese academic thesis (PKU style common variant)

ENTRY
  { address
    author
    booktitle
    chapter
    edition
    editor
    howpublished
    institution
    journal
    key
    month
    note
    number
    organization
    pages
    publisher
    school
    series
    title
    type
    volume
    year
    doi
    url
    eprint
  }
  {}
  { label }

INTEGERS { output.state before.all mid.sentence after.sentence }

FUNCTION {init.state.consts}
{ #0 'before.all :=
  #1 'mid.sentence :=
  #2 'after.sentence :=
}

STRINGS { s t }

FUNCTION {output.nonnull}
{ 's :=
  output.state mid.sentence =
    { ", " * write$ }
    { output.state before.all =
        'write$
        { ". " * write$ }
      if$
    }
  if$
  s
}

FUNCTION {output.check}
{ 't :=
  duplicate$ empty$
    { pop$ "" }
    { output.nonnull }
  if$
}

FUNCTION {fin.entry}
{ add.period$
  write$
  newline$
}

FUNCTION {article}
{ output.bibitem
  author output.check
  title output.check
  journal output.check
  year output.check
  volume output.check
  number output.check
  pages output.check
  fin.entry
}

FUNCTION {book}
{ output.bibitem
  author output.check
  editor output.check
  title output.check
  publisher output.check
  year output.check
  fin.entry
}

FUNCTION {inproceedings}
{ output.bibitem
  author output.check
  title output.check
  booktitle output.check
  year output.check
  pages output.check
  publisher output.check
  fin.entry
}

FUNCTION {misc}
{ output.bibitem
  author output.check
  title output.check
  howpublished output.check
  year output.check
  note output.check
  fin.entry
}

FUNCTION {default.type} { misc }

READ
EXECUTE {init.state.consts}
ITERATE {call.type$}

FUNCTION {begin.bib}
{ preamble$
  "\begin{thebibliography}{99}" write$ newline$
}

FUNCTION {end.bib}
{ "\end{thebibliography}" write$ newline$
}

EXECUTE {begin.bib}
ITERATE {call.type$}
EXECUTE {end.bib}
