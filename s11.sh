#!/bin/bash                                                                                              
                                                                                                         
file=$1                                                                                                  
writefile=$2                                                                                             
while read -r line; do                                                                                   
echo "$line"                                                                                             
done <"$file" > "$writefile"