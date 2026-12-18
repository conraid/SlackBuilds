#!/bin/sh

if [ "$#" -eq 0 ]; then
    exec kew
else
    exec kew play "$@"
fi
