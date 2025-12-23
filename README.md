# Raspberry Pi 4 Cross-Compilation Docker Image
```sh
docker build -t rpi4-cross .
```

To run the Docker container and mount your current directory:
```sh
docker run --rm -it -v "$(pwd)":/workspace rpi4-cross
```

