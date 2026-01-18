#!/bin/bash                                                                                              
                                                                                                         
file=$1                                                                                                  
awk '!seen[$0]++' "$file" 