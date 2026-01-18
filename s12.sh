#!/bin/bash                                                                                              
ip a | grep "inet" | awk '{print $1 $2}'                                                                 
                                                                                                         
host="8.8.8.8"                                                                                           
ping -c 3 "$host"                                                                                        
if [ $? -eq 0 ]; then                                                                                    
echo "connected"                                                                                         
else                                                                                                     
echo "not connected"                                                                                     
fi         