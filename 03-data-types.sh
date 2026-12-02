#!/bin/bash

NUM1=10
NUM2=20

SUM=$(($NUM1+$NUM2))
echo "Sum is: $SUM"

########ARRAY#################
MOVIES=("RRR" "PUSHPA" "AOT")
echo "Movies are ${MOVIES[@]}"
echo "First movieis: ${MOVIES[0]}"
echo "Second movie is: ${MOVIES[1]}"
echo "Third movie is: ${MOVIES[2]}"