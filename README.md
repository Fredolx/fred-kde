# fred-kde &nbsp; [![bluebuild build badge](https://github.com/fredolx/fred-kde/actions/workflows/build.yml/badge.svg)](https://github.com/fredolx/fred-kde/actions/workflows/build.yml)

## Installation

> [!NOTE]
> If you partition manually when installing Fedora Atomic, you need a separate `/boot` partition (ext4, at least 1 GiB), even on UEFI systems. You also need the usual EFI system partition mounted at `/boot/efi`.

To switch an existing atomic Fedora installation to the latest build:

- Switch to the image:
  ```
  sudo bootc switch ghcr.io/fredolx/fred-kde:latest
  ```
- Reboot to complete the switch:
  ```
  systemctl reboot
  ```

## Local changes to `/etc`

Updates replace each file in `/etc` with the new image's version, unless you changed that file locally.

To change something locally, add a separate file instead of editing one that comes with the image. For example, put SSH settings in `/etc/ssh/sshd_config.d/05-local.conf`. The image's files then keep receiving updates, and your file still takes priority.

List the files in `/etc` that differ from the image (`M` modified, `A` added, `D` deleted):

```bash
sudo ostree admin config-diff
```

Compare your version of a file with the image's current one:

```bash
diff /usr/etc/ssh/sshd_config /etc/ssh/sshd_config
```

To take the image's version, copy it back.
```bash
sudo cp -a /usr/etc/ssh/sshd_config /etc/ssh/sshd_config
```

## ISO

If build on Fedora Atomic, you can generate an offline ISO with the instructions available [here](https://blue-build.org/how-to/generate-iso/#_top). These ISOs cannot unfortunately be distributed on GitHub for free due to large sizes, so for public projects something else has to be used for hosting.

## Verification

These images are signed with [Sigstore](https://www.sigstore.dev/)'s [cosign](https://github.com/sigstore/cosign). You can verify the signature by downloading the `cosign.pub` file from this repo and running the following command:

```bash
cosign verify --key cosign.pub ghcr.io/fredolx/fred-kde
```
