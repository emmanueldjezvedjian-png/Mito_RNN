files <- list.files("mitoODEdata/data", pattern="^LT.*\\.rda$", full.names=TRUE)
dir.create("data/raw_csv", recursive=TRUE, showWarnings=FALSE)
for (f in files) {
  cdat <- get(load(f))
  nm <- sub("\\.rda$", "", basename(f))
  out <- list()
  for (k in seq_along(cdat)) {
    y <- cdat[[k]]
    if (is.null(y) || !is.matrix(y)) next
    out[[length(out) + 1]] <- data.frame(
      plate_rep = nm, spot = k, t = seq_len(nrow(y)),
      interphase = y[, 1], mitotic = y[, 2], poly = y[, 3], dead = y[, 4])
  }
  if (length(out) > 0) {
    write.csv(do.call(rbind, out),
              gzfile(file.path("data/raw_csv", paste0(nm, ".csv.gz"))),
              row.names = FALSE)
  }
}
cat("fini :", length(files), "fichiers\n")
