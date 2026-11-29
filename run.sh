#!/bin/bash
# Curitiba 04 de Dezembro de 2025 / atualizado em 29 de Novembro de 2026 (v44).
# Editor: Jeverson D. Silva   ///@JCGAMESCLASSICOS...
# Instalação switch [eden, sudachi, ryujinx, suyu ,yuzu] batocera.linux.
#   v44 ou mais nova -> instalador v44 (release v44 deste repositório)
#   v40 / v41        -> instalação original abaixo

VERSAO=$(cut -d' ' -f1 /usr/share/batocera/batocera.version 2>/dev/null | grep -oE '^[0-9]+' | head -1)
if [ -n "$VERSAO" ] && [ "$VERSAO" -ge 44 ]; then
    echo "Batocera v$VERSAO detectado: usando o instalador v44..."
    curl -fsL https://github.com/JeversonDiasSilva/switch-2025/releases/download/v44/install-switch-v44.sh | bash
    exit $?
fi

################################################################################
# Instalação original (v40 / v41)


clear
mkdir -p /userdata/roms/switch
mkdir -p /userdata/system/.local/share/applications
mkdir -p .dev
echo "BAIXANDO APLICAÇÃO" # bold verde limão
wget -c https://github.com/JeversonDiasSilva/switch-2025/releases/download/v1.0/SWITCH-40-FULL -O "/tmp/switch" > /dev/null 2>&1

if [ ! -d /userdata/system/.dev/apps/.dep ]; then
    clear
    mkdir -p /userdata/system/.dev/apps/.dep
    echo "INSTALANDO E CONFIGURANDO"
    wget -c https://github.com/JeversonDiasSilva/releses/releases/download/v1.0.0/DEPENDENCIAS -O "/tmp/DEPENDENCIAS"
    unsquashfs -d /userdata/system/.dev/apps/.dep "/tmp/DEPENDENCIAS"
    chmod -R 777 /userdata/system/.dev/apps/.dep
    cp /userdata/system/.dev/apps/.dep/xdotool /usr/bin
    rm -f "/tmp/DEPENDENCIAS"
fi

cp /userdata/system/.dev/apps/.dep/xdotool /usr/bin
echo "INSTALANDO E CONFIGURANDO"
unsquashfs -d /userdata/system/switch/ /tmp/switch > /dev/null 2>&1
rm -f "/tmp/switch"
chmod -R 777 /userdata/system/switch
mv /userdata/system/switch/bios/switch /userdata/bios
rm -rf /userdata/system/switch/bios
mv -f /userdata/system/switch/bin/es_systems_switch.cfg /userdata/system/configs/emulationstation
mv /userdata/system/switch/bin/* /usr/bin
cp /userdata/system/switch/extra/eden/eden.desktop /userdata/system/.local/share/applications
cp /userdata/system/switch/extra/sudachi/extra/sudachi.desktop /userdata/system/.local/share/applications
cp /userdata/system/switch/extra/Ryujinx-Avalonia.desktop /userdata/system/.local/share/applications
cp /userdata/system/switch/extra/Ryujinx.desktop /userdata/system/.local/share/applications
cp /userdata/system/switch/extra/Ryujinx-LDN.desktop /userdata/system/.local/share/applications
cp /userdata/system/switch/extra/yuzuEA.desktop /userdata/system/switch/extra/yuzu.desktop /userdata/system/.local/share/applications
#cp /userdata/system/.local/share/applications
#cp /userdata/system/.local/share/applications
sleep 5
pcmanfm "menu://applications/"



batocera-save-overlay 150

echo "Finalizando em 10 segundos"
sleep 10
clear
echo "Instalar as keys e firmwares"
echo "Estão na pasta /userdata/bios/switch"
echo "v21.0.0"