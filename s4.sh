#!/bin/bash                                                                                              
file=$1                                                                                                  
grep -E -o "[0-9]{10}" "$file"                                                                           
grep -E -o "[a-zA-Z0-9._/+-]+@[a-zA-Z0-9._]+\.[a-zA-Z]{2,}" "$file"  