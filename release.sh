#!/bin/bash


rm -rf release
mkdir release
mkdir release/j2me_miyoo
mkdir release/menu

mkdir release/j2me_miyoo/jvm
cp -r phoneme_advanced_mr2/cdc/build/linux-arm-generic/bin release/j2me_miyoo/jvm/

cp -r phoneme_advanced_mr2/cdc/build/linux-arm-generic/lib/ release/j2me_miyoo/jvm/


mkdir release/j2me_miyoo/dist
cp -r midpath/dist/  release/j2me_miyoo/

#rename files
SOFILES=release/j2me_miyoo/dist/*.so
for f in $SOFILES
do
  cp $f ${f%%.*}_g.so
done

cp -r midpath/bin/ release/j2me_miyoo/
cp -r midpath/configuration/ release/j2me_miyoo/
cp ./j2me_miyoo release/menu
cp ./icon.png release/j2me_miyoo/
cp ./INSTALL.txt release
cd release
zip j2me_miyoo.zip -r *
