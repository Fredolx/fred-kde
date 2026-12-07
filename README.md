# fred-kde &nbsp; [![bluebuild build badge](https://github.com/fredolx/fred-kde/actions/workflows/build.yml/badge.svg)](https://github.com/fredolx/fred-kde/actions/workflows/build.yml)

See the [BlueBuild docs](https://blue-build.org/how-to/setup/) for quick setup instructions for setting up your own repository based on this template.

After setup, it is recommended you update this README to describe your custom image.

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

The `latest` tag will automatically point to the latest build. That build will still always use the Fedora version specified in `recipe.yml`, so you won't get accidentally updated to the next major version.

## ISO

If build on Fedora Atomic, you can generate an offline ISO with the instructions available [here](https://blue-build.org/how-to/generate-iso/#_top). These ISOs cannot unfortunately be distributed on GitHub for free due to large sizes, so for public projects something else has to be used for hosting.

## Verification

These images are signed with [Sigstore](https://www.sigstore.dev/)'s [cosign](https://github.com/sigstore/cosign). You can verify the signature by downloading the `cosign.pub` file from this repo and running the following command:

```bash
cosign verify --key cosign.pub ghcr.io/fredolx/fred-kde
```
