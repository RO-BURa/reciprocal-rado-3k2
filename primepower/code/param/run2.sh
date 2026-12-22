# usage: sh run2.sh "<spec list>" ; skips classes whose log already exists
for spec in $1; do
  k1=${spec%:*}; fam=${spec#*:}
  log=../../logs/pfam_${fam}_${k1}.log
  [ -e $log ] && continue
  : > $log
  timeout 3000 python3 pfam.py $k1 36 $fam > $log 2>&1
done
