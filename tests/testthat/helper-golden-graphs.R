# Reference graphs for the gMCPLite -> graphicalMCP migration (Part 1).
golden_graphs <- function() {
  study4 <- list(
    g = rbind(c(0, .5, .5, 0), c(.5, 0, 0, .5), c(0, 0, 0, 1), c(0, 0, 1, 0)),
    w = c(.5, .5, 0, 0)
  )
  list(
    example_study  = load_config_from_repository("example_study")$graph,
    dualEP_study   = load_config_from_repository("dualEP_study")$graph,
    platform_study = load_config_from_repository("platform_study")$graph,
    study4         = study4
  )
}
