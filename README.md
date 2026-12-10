# PYD1 with MoCI

OpenWrt 25.12.6 for the Jio JIDU6801, with MoCI 0.2.0 as the default web
interface. PYD1 boots OpenWrt after the stock boot chain and stores the
writable overlay in NAND.

## Installation

Requires a stock JIDU6801 with root shell access. The installer checks board
and firmware compatibility before writing. It prompts before deleting a
legacy `openwrt` volume if UBI2 needs more space.

> [!CAUTION]
> The MoCI edition is a preview pending a JIDU6801 hardware trial.
> Use the stock installer archive from this repository.

1. Download the archive and its SHA-256 file. Verify the archive and copy it
   to `/tmp` on the router. [Release assets](https://github.com/dexapro-on-lexapro/pyd1-jidu6801-moci/releases/tag/pyd1-moci-25.12.6-preview.1)
2. From the stock root shell, run:

   ```sh
   cd /tmp
   tar -xzf pyd1-jidu6801-moci-openwrt-25.12.6-preview.1.tar.gz
   sh pyd1-install/install-stock.sh
   ```

3. After reboot, open `https://192.168.1.1/` for MoCI. LuCI is available at
   `/cgi-bin/luci/` for first-time password setup and recovery.

Add `--check` to the installer command for a read-only preflight. See the
[deployment and recovery notes](docs/DEPLOYMENT.md#nand-backed-openwrt-root).

## Build

Use a Linux build host with Docker, the OpenWrt 25.12.6 Filogic ImageBuilder,
and the verified PYD1 Preview 2 installer. The recipe verifies both inputs,
adds the pinned MoCI APK, and packages the RAM recovery and NAND images.

```sh
mkdir -p dist
bash openwrt/build-release.sh /path/to/imagebuilder.tar.zst \
  /path/to/pyd1-preview.2.tar.gz dist
```

[PYD1 Preview 2](https://github.com/dexapro-on-lexapro/pyd1-jidu6801/releases/tag/pyd1-openwrt-25.12.6-preview.2) · [OpenWrt build inputs](https://downloads.openwrt.org/releases/25.12.6/targets/mediatek/filogic/)

## Credits

- HudsonGraeme and contributors developed MoCI. [MoCI 0.2.0](https://github.com/HudsonGraeme/MoCI/releases/tag/0.2.0)
- DeX maintains PYD1 and led the JIDU6801 hardware validation. AK Sharma
  published the PSCI handoff that underpins PYD1. Kamal Bura documented the
  board and NAND layout. [PYD1 and upstream credits](https://github.com/dexapro-on-lexapro/pyd1-jidu6801/blob/pyd1-openwrt-25.12.6-preview.2/README.md#credits)
