# Regenerates tests/testthat/fixtures/golden-weights-*.rds.
# Run ONLY on purpose, from the package root, with the current gMCPLite engine:
#   pkgload::load_all(); source("tests/testthat/fixtures/make-golden-weights.R")
# Review any change in the saved files by eye before committing.
source("tests/testthat/helper-golden-graphs.R")
for (nm in names(golden_graphs())) {
  saveRDS(
    get_weights(golden_graphs()[[nm]]),
    file.path("tests/testthat/fixtures", paste0("golden-weights-", nm, ".rds"))
  )
}
