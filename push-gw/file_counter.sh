#!/bin/bash

DIR=/tmp

for i in {1..3}; do
    touch "${DIR}/push-test${i}" 2>/dev/null
done

RESULT=$(ls ${DIR}/push-* 2>/dev/null | wc -l)
END="$(date +%s)"

cat > "${DIR}/pushfiles.prom.$$" << EOF
node_pushfiles_total $RESULT
node_pushfiles_last_run_seconds $END
EOF

mv "${DIR}/pushfiles.prom.$$" "${DIR}/pushfiles.prom"

cat "${DIR}/pushfiles.prom"