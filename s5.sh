#!/bin/bash                                                                                              
file=$1                                                                                                  
awk '{ for (i=1;i<=NF;i++) print$i }' "$file" | sort | uniq -c  |sort -nr   