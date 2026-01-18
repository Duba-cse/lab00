#!/bin/bash                                                                                              
dir=$1                                                                                                   
n=$2                                                                                                     
find "$dir" | while read -r line ; do                                                                    
du -k "$line" | awk -v n="$n" ' $1>n {print $2}'                                                         
done    