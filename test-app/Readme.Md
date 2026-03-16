You can build your cross compiled application as follow:
```bash
build$ bitbake -c populate_sdk tfpi-image 
build$ tmp/deploy/sdk/tfpi-glibc-x86_64-tfpi-image-cortexa72-raspberrypi4-64-toolchain-<version>.sh
build$ cd ../test-app
# previous steps has to be run once
test-app$ cmake --preset target-rpi
test-app$ cmake --build --preset build-target
```