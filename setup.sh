#!/bin/bash

# Source the Poky build environment script
# This creates the build directory if it doesn't exist and changes directory into it
source sources/poky/oe-init-build-env build

# Add the necessary layers to bblayers.conf
# We use '|| true' to prevent the script from failing if the layer is already added
echo "Adding layers..."
bitbake-layers add-layer ../sources/meta-openembedded/meta-oe || true
bitbake-layers add-layer ../sources/meta-openembedded/meta-python || true
bitbake-layers add-layer ../sources/meta-openembedded/meta-networking || true
bitbake-layers add-layer ../sources/meta-openembedded/meta-multimedia || true
bitbake-layers add-layer ../sources/meta-raspberrypi || true

# Set the MACHINE in local.conf if it's not already set
if ! grep -q "MACHINE ??= \"raspberrypi4-64\"" conf/local.conf; then
    echo "Configuring local.conf for Raspberry Pi 4..."
    # Comment out the default qemux86-64 selection
    sed -i 's/MACHINE ??= "qemux86-64"/# MACHINE ??= "qemux86-64"/g' conf/local.conf
    
    # Append our machine configuration
    cat <<EOT >> conf/local.conf

# Raspberry Pi 4 Configuration
MACHINE ??= "raspberrypi4-64"
EOT
fi

echo "Setup complete! You can now run 'bitbake core-image-base'"
