#Accepts the following runtime arguments: the first argument is a path to a directory on the filesystem, referred to below as filesdir; the second argument is a text string which will be searched within these files, referred to below as searchstr

#Exits with return value 1 error and print statements if any of the parameters above were not specified

#Exits with return value 1 error and print statements if filesdir does not represent a directory on the filesystem

#Prints a message "The number of files are X and the number of matching lines are Y" where X is the number of files in the directory and all subdirectories and Y is the number of matching lines found in respective files, where a matching line refers to a line which contains searchstr (and may also contain additional content).

#!/bin/bash
if [ $# -ne 2 ]; then
    echo "failed: You must provide exactly two arguments"
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

FILESDIR=$1
SEARCHSTR=$2

if [ ! -d "$FILESDIR" ]; then
    echo "Error: '$FILESDIR' does not represent a valid directory on the filesystem."
    exit 1
fi

X=$(find "$FILESDIR" -type f | wc -l)

Y=$(grep -rh "$SEARCHSTR" "$FILESDIR" | wc -l)

echo "The number of files are $X and the number of matching lines are $Y"
