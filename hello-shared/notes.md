# Notes
Required deliverable file for the assignment. Contains which toolchain was used, which commands where run to generate the deliverables, and problems encountered during the assignment.

## Toolchain (Bootlin)
[Bootlin](https://toolchains.bootlin.com/downloads/releases/toolchains/aarch64/tarballs/aarch64--glibc--stable-2024.05-1.tar.xz) was used for this assignment as it was the toolchain demonstrated during the course.

## Commands
1. Clean command (through the log-helper.sh script): `make clean`
2. Build command (through the log-herlper.sh script): `make`
3. file command: `file hello libmessage.so 2>&1 | tee build.log`
4. readelf command: `aarch64-linux-readelf -d hello 2>&1 | tee readelf.log`

## Problems
### Development on NixOS
This was expected, but still necessary. Since I went through this assignment on a NixOS system and did not want to pollute my actual system, I had to create a flake to run with nix develop. I essentially did all the environment setup in this flake:
- Installed make
- Installed gcc
- Downloaded the Bootlin toolchain
- Added the Bootlin toolchain to the shell's PATH envrionment variable

Once this was done, running `nix develop` in the nix directory spawns the dev shell and allows me to work in an environment built for the assignment. See [flake.nix](../nix/flake.nix).

### Unclear deliverable structure
Although the teachers did briefly talk about it, many things remain unclear on how to structure the deliverables given that they will be reviewed by an automated system:
- What tag is expected?
- Does the repo need to have a certain structure? (e.g. completely flat with all files at the repo's root)
- What format should the command list have?
