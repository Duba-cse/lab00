#!/bin/bash                                                                                              
threshold=20                                                                                             
usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')                                                     
if [ "$usage" -gt "$threshold" ]; then                                                                   
        echo "greater than threshold"                                                                    
else                                                                                                     
        echo "lesser then threshold"                                                                     
fi 