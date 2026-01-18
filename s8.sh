                                                                                                         
#!/bin/bash                                                                                              
logfile=$1                                                                                               
csvfile=$2                                                                                               
                                                                                                         
awk '{print $1 "," $2}' "$logfile" >> "$csvfile"                                                         
                                                                                                         
                                                                                                         
                                                                                                         
                                                                                                         
                                                             