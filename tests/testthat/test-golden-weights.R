# Golden tests for get_weights() and update_graph() (migration Part 1).
# Saved files in fixtures/ come from the gMCPLite engine; see make-golden-weights.R.

test_that("get_weights() matches saved output on reference graphs", {
  for (nm in names(golden_graphs())) {
    expected <- readRDS(test_path("fixtures", paste0("golden-weights-", nm, ".rds")))
    expect_equal(get_weights(golden_graphs()[[nm]]), expected, label = nm)
  }
})

test_that("get_weights() scenario text is stable under row order", {
  w <- get_weights(golden_graphs()$study4)
  clauses <- strsplit(w$scenario, " or ")
  expect_true(all(vapply(clauses, function(x) !is.unsorted(x), logical(1))))
})

test_that("get_weights() works for one hypothesis", {
  # TODO(migration Part 1, step 5): known bug, gMCPLite::generateWeights() fails
  # for K = 1. Remove this skip when get_weights() special-cases K = 1.
  skip("Known bug: one-hypothesis graph, fix planned in Part 1 step 5")
  w <- get_weights(list(g = matrix(0, 1, 1), w = 1))
  expect_equal(w$possible_weight, 1)
  expect_equal(w$index, 1)
})

test_that("update_graph() matches graphicalMCP::graph_update()", {
  skip_if_not_installed("graphicalMCP")
  for (nm in names(golden_graphs())) {
    gr <- golden_graphs()[[nm]]
    K <- length(gr$w)
    for (j in seq_len(min(K, 4))) {
      mine <- update_graph(gr, j)
      ref  <- graphicalMCP::graph_update(
        graphicalMCP::graph_create(gr$w, gr$g), j
      )$updated_graph
      expect_equal(as.numeric(mine$w), as.numeric(ref$hypotheses),
                   tolerance = 1e-10, label = paste(nm, "weights, reject", j))
      expect_equal(unname(mine$g), unname(ref$transitions),
                   tolerance = 1e-10, label = paste(nm, "edges, reject", j))
    }
  }
})
