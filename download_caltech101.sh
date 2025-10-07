#!/bin/bash

wget https://data.caltech.edu/records/mzrjq-6wc02/files/caltech-101.zip
unzip caltech-101.zip -d ./data
rm caltech-101.zip
mv ./data/caltech-101 ./data/caltech101
tar -xzf ./data/caltech101/101_ObjectCategories.tar.gz -C ./data/caltech101/
rm ./data/caltech101/101_ObjectCategories.tar.gz
rm -rf ./data/__MACOSX