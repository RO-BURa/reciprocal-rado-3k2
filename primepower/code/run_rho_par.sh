# worker: bash run_rho_par.sh "k1 k2 ..." ; one process per k, memory-capped, 3 h each
cd "$(dirname "$0")"
for k in $1; do
  ( ulimit -v 4000000; timeout 10800 python3 -u rho_lm.py $k $((k+1)) ../data/rho_table_lm.jsonl ) >> ../logs/rho_lm_$k.log 2>&1
  echo "exit $?" >> ../logs/rho_lm_$k.log
done
