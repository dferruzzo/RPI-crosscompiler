# Raspberry Pi 4 Cross-Compilation Docker Image

## Build

```sh
docker build --build-arg USER_ID=$(id -u) --build-arg GROUP_ID=$(id -g) --build-arg USERNAME=$(whoami) -t rpi4-cross --load .
```

## Run

To run the Docker container and mount your current directory:
```sh
docker run --rm -it --name rpi4-cross -v "$PWD:/workspace" dferruzzo/rpi4-cross:v1.0 
```

