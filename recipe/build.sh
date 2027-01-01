#!/bin/bash

mkdir -p ${HOME}/.R
tee ${HOME}/.R/Makevars << EOF
CC17=${CC}
EOF

export DISABLE_AUTOBREW=1
${R} CMD INSTALL --build . ${R_ARGS}
