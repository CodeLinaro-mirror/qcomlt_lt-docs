#/bin/sh
source "$1"
perl -p -e 's/##(\w+)##/$ENV{$1}/eg' < $2 > $3

