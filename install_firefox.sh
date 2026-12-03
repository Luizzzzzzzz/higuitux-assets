#!/usr/bin/env bash
set -euo pipefail

FF_VERSION="140.2.0esr"
FF_SRC_DIR_NAME="firefox-140.2.0"
FF_TARBALL="${FF_VERSION}.source.tar.xz"
FF_URL="https://archive.mozilla.org/pub/firefox/releases/${FF_VERSION}/source/${FF_TARBALL}"
FF_MD5="64773387a541a2ed5c1ce9f247469ba3"
SOURCES_DIR="/sources"

# Garante que o script rode como root
if [ "$(id -u)" -ne 0 ]; then
    echo "Erro: execute este script como root." >&2
    exit 1
fi

# Garante /dev/shm montado (evita falha no multiprocessing do Python durante o configure)
mountpoint -q /dev/shm || mount -t tmpfs devshm /dev/shm

# Garante que pkg-config encontre pacotes em /usr/lib64 e /usr/lib
export PKG_CONFIG_PATH="/usr/lib64/pkgconfig:/usr/lib/pkgconfig:/usr/share/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

mkdir -pv "${SOURCES_DIR}"
cd "${SOURCES_DIR}"

# Baixa o código-fonte se ainda não estiver em /sources
if [ ! -f "${FF_TARBALL}" ]; then
    echo "Baixando ${FF_TARBALL}..."
    wget "${FF_URL}" -O "${FF_TARBALL}"
fi

echo "Verificando integridade MD5..."
echo "${FF_MD5}  ${FF_TARBALL}" | md5sum -c -

if [ ! -d "${FF_SRC_DIR_NAME}" ]; then
    echo "Extraindo ${FF_TARBALL}..."
    tar -xf "${FF_TARBALL}"
fi

cd "${SOURCES_DIR}/${FF_SRC_DIR_NAME}"

# Chave API da API de geolocalização conforme BLFS 12.4
echo "AIzaSyDxKL42zsPjbke5O8_rPVpVrLrJ8aeE9rQ" > google-key

# Cria o arquivo mozconfig (BLFS 12.4)
# Se alguma biblioteca recomendada não estiver instalada no sistema, comente a linha --with-system-* correspondente
cat > mozconfig << "EOF"
# Se você instalou wireless-tools e quer geolocalização web, comente a linha abaixo:
ac_add_options --disable-necko-wifi

# Comente a linha abaixo se não quiser usar o Google Location Service (GLS):
ac_add_options --with-google-location-service-api-keyfile=$PWD/google-key

# Descomente se tiver libproxy instalado:
#ac_add_options --enable-libproxy

# Descomente se NÃO tiver PulseAudio e quiser usar ALSA diretamente:
#ac_add_options --enable-audio-backends=alsa

# Comente as opções abaixo caso não tenha instalado as dependências recomendadas no sistema:
ac_add_options --with-system-icu
ac_add_options --with-system-libevent
ac_add_options --with-system-libvpx
ac_add_options --with-system-nspr
ac_add_options --with-system-nss
ac_add_options --with-system-webp

# Descomente se não tiver nasm instalado (e não tiver ffmpeg):
#ac_add_options --disable-av1

ac_add_options --enable-official-branding

# Descomente se precisar de símbolos de debug:
#ac_add_options --disable-strip
#ac_add_options --disable-install-strip
ac_add_options --disable-debug-symbols

# Opções base recomendadas pelo BLFS 12.4:
ac_add_options --prefix=/usr
ac_add_options --enable-application=browser
ac_add_options --disable-crashreporter
ac_add_options --disable-updater
ac_add_options --disable-tests
ac_add_options --enable-rust-simd
ac_add_options --enable-system-ffi
ac_add_options --enable-system-pixman
ac_add_options --with-system-jpeg
ac_add_options --with-system-png
ac_add_options --with-system-zlib

[ "$(uname -m)" != x86_64 ] && ac_add_options --disable-sandbox
ac_add_options --without-wasm-sandboxed-libraries

# Desativa telemetria
unset MOZ_TELEMETRY_REPORTING

mk_add_options MOZ_OBJDIR=@TOPSRCDIR@/firefox-build-dir

# Ajusta remoting name / WMClass para ambientes X11
MOZ_APP_REMOTINGNAME=firefox
EOF

export MACH_BUILD_PYTHON_NATIVE_PACKAGE_SOURCE=none
export MOZBUILD_STATE_PATH="${PWD}/mozbuild"

echo "Compilando o Firefox ${FF_VERSION}..."
./mach build

echo "Instalando o Firefox ${FF_VERSION}..."
./mach install

unset MACH_BUILD_PYTHON_NATIVE_PACKAGE_SOURCE MOZBUILD_STATE_PATH

# Cria o arquivo .desktop e o ícone
mkdir -pv /usr/share/applications /usr/share/pixmaps

MIMETYPE="text/xml;text/mml;text/html;"
MIMETYPE+="application/xhtml+xml;application/vnd.mozilla.xul+xml;"
MIMETYPE+="x-scheme-handler/http;x-scheme-handler/https"

cat > /usr/share/applications/firefox.desktop << EOF
[Desktop Entry]
Encoding=UTF-8
Name=Firefox Web Browser
Comment=Browse the World Wide Web
GenericName=Web Browser
Exec=firefox %u
Terminal=false
Type=Application
Icon=firefox
Categories=GNOME;GTK;Network;WebBrowser;
MimeType=${MIMETYPE}
StartupNotify=true
StartupWMClass=firefox
EOF

unset MIMETYPE
ln -sfv /usr/lib/firefox/browser/chrome/icons/default/default128.png /usr/share/pixmaps/firefox.png

echo "Instalação do Firefox ${FF_VERSION} concluída com sucesso!"
```

### Como usar no Higuitux após subir no GitHub
1. Salve o conteúdo acima como `install-firefox.sh` no seu diretório público de assets no GitHub.
2. No Higuitux, baixe e execute:
   ```bash
   wget -O install-firefox.sh "<URL_RAW_DO_SEU_SCRIPT_NO_GITHUB>" &&
   chmod +x install-firefox.sh &&
   ./install-firefox.sh