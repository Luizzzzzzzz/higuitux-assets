cd /sources
curl -fL -O "https://www.gnupg.org/ftp/gcrypt/gnupg/gnupg-2.4.8.tar.bz2"
tar -xf gnupg-2.4.8.tar.bz2 &&
cd gnupg-2.4.8

mkdir build &&
cd    build &&

../configure --prefix=/usr        \
             --localstatedir=/var \
             --sysconfdir=/etc    \
             --docdir=/usr/share/doc/gnupg-2.4.8 &&
make -j3 &&

makeinfo --html --no-split -I doc -o doc/gnupg_nochunks.html ../doc/gnupg.texi &&
makeinfo --plaintext       -I doc -o doc/gnupg.txt           ../doc/gnupg.texi &&
make -C doc html

make install &&

install -v -m755 -d /usr/share/doc/gnupg-2.4.8/html            &&
install -v -m644    doc/gnupg_nochunks.html \
                    /usr/share/doc/gnupg-2.4.8/html/gnupg.html &&
install -v -m644    ../doc/*.texi doc/gnupg.txt \
                    /usr/share/doc/gnupg-2.4.8 &&
install -v -m644    doc/gnupg.html/* \
                    /usr/share/doc/gnupg-2.4.8/html

cd /sources
curl -fL -O "https://download.gnome.org/sources/gcr/4.4/gcr-4.4.0.1.tar.xz"
tar -xf gcr-4.4.0.1.tar.xz
cd gcr-4.4.0.1

mkdir build &&
cd    build &&

meson setup --prefix=/usr       \
            --buildtype=release \
            -D gtk_doc=false    \
            -D ssh_agent=false  \
            ..                  &&
ninja -j3
ninja install

cd /sources
curl -fL -O "https://ftp.gnu.org/gnu/libcdio/libcdio-2.1.0.tar.bz2"
curl -fL -O "https://ftp.gnu.org/gnu/libcdio/libcdio-paranoia-10.2+2.0.2.tar.bz2"
tar -xf libcdio-2.1.0.tar.bz2
cd libcdio-2.1.0

sed '/CDIO_LSEEK/s/lseek64/lseek/' -i lib/driver/_cdio_generic.c
./configure --prefix=/usr --disable-static &&
make -j3
make install

tar -xf ../libcdio-paranoia-10.2+2.0.2.tar.bz2 &&
cd libcdio-paranoia-10.2+2.0.2 &&

./configure --prefix=/usr --disable-static &&
make -j3
make install

cd /sources
curl -fL -O "https://ftp.gnu.org/gnu/libidn/libidn2-2.3.8.tar.gz"
tar -xf libidn2-2.3.8.tar.gz
cd libidn2-2.3.8
./configure --prefix=/usr --disable-static &&
make -j3
make install

cd /sources
curl -fL -O "https://github.com/rockdaboot/libpsl/releases/download/0.21.5/libpsl-0.21.5.tar.gz"
tar -xf libpsl-0.21.5.tar.gz
cd libps-0.21.5
mkdir build &&
cd    build &&

meson setup --prefix=/usr --buildtype=release &&

ninja -j3
ninja install

cd /sources
curl -fL -O "https://download.gnome.org/sources/glib-networking/2.80/glib-networking-2.80.1.tar.xz"
tar -xf glib-networking-2.80.1.tar.xz
cd glib-networking-2.80.1

mkdir build &&
cd    build &&

meson setup             \
   --prefix=/usr        \
   --buildtype=release  \
   -D libproxy=disabled \
   .. &&
ninja -j3
ninja install

cd /sources
curl -fL -O "https://download.gnome.org/sources/libsoup/3.6/libsoup-3.6.5.tar.xz"
tar -xf libsoup-3.6.5.tar.xz
cd libsoup-3.6.5

sed 's/apiversion/soup_version/' -i docs/reference/meson.build

mkdir build &&
cd    build &&

meson setup --prefix=/usr          \
            --buildtype=release    \
            --wrap-mode=nofallback \
            ..                     &&
ninja -j3
ninja install

cd /sources
curl -fL -O "https://download.gnome.org/sources/gvfs/1.56/gvfs-1.56.1.tar.xz"
tar -xz gvfs-1.56.1.tar.xz
cd gvfs-1.56.1

mkdir build &&
cd    build &&

meson setup               \
      --prefix=/usr       \
      --buildtype=release \
      -D onedrive=false   \
      -D fuse=false       \
      -D gphoto2=false    \
      -D afc=false        \
      -D bluray=false     \
      -D nfs=false        \
      -D mtp=false        \
      -D smb=false        \
      -D tmpfilesdir=no   \
      -D dnssd=false      \
      -D goa=false        \
      -D google=false     \
      -D systemduserunitdir=no .. &&
ninja -j3
ninja install

cd /sources
