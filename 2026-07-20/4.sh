#!/bin/bash

#count the orkds in a file

word_count=$( tr -s '[:space:]' '\n' < test.txt | grep -v '^$' | wc -l)

echo " total word is ${word_count}"
