test_that("exists", {
  expect_type(glossary_add, "closure")

  glossary_popup("hover")
  gloss <- tempfile(fileext = ".yml")
  on.exit(unlink(gloss))
  expect_message(glossary_path(gloss, TRUE))

  expect_error( glossary_add("a", "b", path = NULL) )
  expect_error( glossary_add("a", "b", path = "not_a_file.yml") )

  expect_warning(test <- glossary("new"))
  exp <- "<a class='glossary' title=''>new</a>"
  expect_equal(test, exp)

  glossary_add("new", "Not old")

  test <- glossary("new")
  exp <- "<a class='glossary' title='Not old'>new</a>"
  expect_equal(test, exp)

  # redefine existing definition
  expect_error( glossary_add("new", "Not ancient") )
  glossary_add("new", "Not ancient", replace = TRUE)

  test <- glossary("new")
  exp <- "<a class='glossary' title='Not ancient'>new</a>"
  expect_equal(test, exp)

  # markdown
  definition <- "This is a paragraph with a [link](https://url.com).

And another paragraph before a list:

* Item 1
* Item 2"
  glossary_add("html", definition)

  test <- glossary("html")
  exp <- "<a class='glossary' title='This is a paragraph with a link. | And another paragraph before a list: | Item 1; Item 2'>html</a>"
  expect_equal(test, exp)
})

test_that("glossary_add() matches terms ignoring case", {
  gloss <- tempfile(fileext = ".yml")
  on.exit(unlink(gloss))
  writeLines(c(
    "Capital income: |", "  Income from capital", "",
    "alpha (graphics): |", "  Graphics alpha", "",
    "abc: |", "  A plain term"
  ), gloss)

  # substrings and regex metacharacters are not matches
  glossary_add("API", "Application programming interface", path = gloss)
  glossary_add("alpha", "Threshold", path = gloss)
  glossary_add("a.c", "Dot is literal", path = gloss)
  expect_named(
    yaml::read_yaml(gloss),
    c("Capital income", "alpha (graphics)", "abc", "API", "alpha", "a.c")
  )

  # case variants and surrounding space conflict with existing terms
  expect_snapshot(error = TRUE, {
    glossary_add("ABC", "Another", path = gloss)
  })
  expect_error(
    glossary_add("  Alpha (GRAPHICS) ", "Another", path = gloss),
    "already exists"
  )

  # replace keeps the position and takes the spelling of the new term
  glossary_add("CAPITAL INCOME", "Revised", path = gloss, replace = TRUE)
  res <- yaml::read_yaml(gloss)
  expect_named(
    res,
    c("CAPITAL INCOME", "alpha (graphics)", "abc", "API", "alpha", "a.c")
  )
  expect_equal(trimws(res[["CAPITAL INCOME"]]), "Revised")
})
