# Miyoo J2ME

## Usage & Device installation

See [INSTALL.txt](INSTALL.txt)

## Building project

Required tools

* MiyooCFW SDK (only dynamic toolchains currently, due to libsdljava.so linkage)
* Java SE Development Kit 6u45

### Ubuntu JDK installation (x64)
Warning: This steps require running in sudo:
```
Download jdk-6u45-linux-x64.bin file from oracle.com (or repo.huaweicloud.com/java/jdk/6u45-b06/)

Make the downloaded bin file executable:
chmod +x jdk-6u45-linux-x64.bin

Extract the bin file;
./jdk-6u45-linux-x64.bin

Create a folder called "jvm" inside /usr/lib if it does not already exist:
mkdir /usr/lib/jvm

Rename and move the extracted folder to the jvm folder:
mv jdk1.6.0_45 /usr/lib/jvm/

To install the Java source run the following commands:
update-alternatives --install /usr/bin/java java /usr/lib/jvm/jdk1.6.0_45/bin/java 1
update-alternatives --install /usr/bin/javac javac /usr/lib/jvm/jdk1.6.0_45/bin/javac 1
update-alternatives --install /usr/bin/javah javah /usr/lib/jvm/jdk1.6.0_45/bin/javah 1
update-alternatives --install /usr/bin/javaws javaws /usr/lib/jvm/jdk1.6.0_45/bin/javaws 1
update-alternatives --install /usr/bin/jar jar /usr/lib/jvm/jdk1.6.0_45/bin/jar 1

To make this default java:
 
update-alternatives --config java
update-alternatives --config javac
update-alternatives --config javah
update-alternatives --config javaws
update-alternatives --config jar

To verify Java has installed correctly run this command.
java -version
```

### Compiling
Warning: doesn't work in parallel make
```
make -C "phoneme_advanced_mr2/cdc/build/linux-arm-generic"
cd midpath && ./build.sh && cd -
./release.sh

This is the output:
./release/miyoo-j2me.zip
```

## Authors
```
Porting to Bittboy: pthalin (github.com/pthalin)
Changes (Nokia OTT, expand resolutions): EddieChris (https://github.com/EddieChris)
Icon by: MediaDesign (https://www.deviantart.com/mediadesign)
```
