#!/bin/bash                                                                                              
file=$1                                                                                                  
sed -i \                                                                                                 
-e 's/rahul/Prakhar/g' \                                                                                 
-e 's/prakhar/Rahul/g' \                                                                                 
"$file"     