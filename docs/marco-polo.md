# Marco and Polo

These host configurations are incomplete. Do not use their images as a travel
router or exit node: Marco has no access point, tunnel kill switch, client DNS,
or captive portal, and Polo does not automatically advertise an exit node.
The touchscreen interface, secret provisioning, network isolation tests, and
hardware validation are also pending.

The manually dispatched `Build travel router images` workflow builds each
host on an ARM runner and uploads its compressed image and SHA-256 checksum as
workflow artifacts. It does not publish a release. Tailscale must be registered
separately on each device; no authentication keys are included in the image.

Local evaluation and builds require a Linux aarch64 builder:

```sh
nix build .#nixosConfigurations.marco.config.system.build.sdImage --out-link result-marco
nix build .#nixosConfigurations.polo.config.system.build.sdImage --out-link result-polo
ls -lh result-marco/sd-image/ result-polo/sd-image/
```

The Zero 2 W USB Ethernet boot path, Pi 5 DSI display, enclosure clearance, and
both wireless interfaces require physical testing before use.
