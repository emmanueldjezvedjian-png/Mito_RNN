#!/bin/bash
set -e
cd "$(dirname "$0")"

# 1. si les donnees traitees sont deja la (venues de git), on ne fait rien
if [ -f data/processed/task1.npz ]; then
  echo "task1.npz deja present, rien a faire."
  exit 0
fi

# 2. telecharger et extraire le paquet R
if [ ! -d mitoODEdata ]; then
  curl -L -O https://bioconductor.org/packages/3.12/data/experiment/src/contrib/mitoODEdata_1.26.0.tar.gz
  tar xzf mitoODEdata_1.26.0.tar.gz
fi

# 3. R, seulement s'il manque
command -v Rscript >/dev/null || conda install -y -c conda-forge r-base

# 4. exporter les series temporelles en CSV
[ -d data/raw_csv ] || Rscript export.R

echo "OK. Lance maintenant la cellule de reconstruction dans le notebook."
