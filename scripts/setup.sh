#!/bin/bash

set -e

if [ -f /run/secrets/GITHUB_PAT ]; then
    GITHUB_PAT=$(cat /run/secrets/GITHUB_PAT)
    export GITHUB_PAT
fi

if [ -n "$GITHUB_PAT" ]; then
    echo "GITHUB_PAT is set (length=$(echo -n "$GITHUB_PAT" | wc -c))"
else
    echo "GITHUB_PAT NOT set"
fi

# system: apt.txt, tools
bash install-apt.sh
bash tools.sh

# JAGS 5 from source (CRAN's rjags needs it; apt has JAGS 4)
bash rjags_sys.sh

# R: CRAN (cran.txt), rProject, TinyTeX, source builds, GitHub (github.txt)
bash install-cran.sh
bash rproject_sys.sh
bash rproject.sh
bash tinytex.sh
bash dynr.sh
bash torch.sh
bash install-github.sh

# Mplus demo, container metadata
bash mpdemo.sh
bash custom.sh

# every package in cran.txt and github.txt loads
bash check.sh

bash post.sh
