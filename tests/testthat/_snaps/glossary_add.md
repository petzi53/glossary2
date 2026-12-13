# glossary_add() matches terms ignoring case

    Code
      glossary_add("ABC", "Another", path = gloss)
    Condition
      Error in `glossary_add()`:
      ! The term "abc" already exists and is defined as "A plain term
      "
      Set replace = TRUE to replace

