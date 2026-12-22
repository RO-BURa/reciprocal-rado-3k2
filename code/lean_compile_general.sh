#!/bin/bash
# compile one General module to olean: lc.sh Name
export PATH=$HOME/.elan/bin:$PATH
cd /tmp/lean/proj
timeout 1800 lake env lean -o .lake/build/lib/lean/RecipRado/General/$1.olean -i .lake/build/lib/lean/RecipRado/General/$1.ilean RecipRado/General/$1.lean
