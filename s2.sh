#!/bin/bash                                                                                              
dir=$1                                                                                                   
time=$(date +%H_%M_%S)                                                                                   
for file in "$dir"/*; do                                                                                 
if [ -f "$file" ]; then                                                                                  
        name="${file%.*}"                                                                                
        ext="${file##*.}"                                                                                
        mv "$file" "${name}_${time}.${ext}"                                                              
fi                                                                                                       
done    