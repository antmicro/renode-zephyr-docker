# Renode-Zephyr-Docker

This Docker image is based on the `ghcr.io/zephyrproject-rtos/ci:main` image maintained by the Zephyr project.

It provides an updated Renode version and allows users to run it both interactively and as part of Twister-based flow.

## Build the Docker image

```
docker build -t renode-zephyr-docker .
```

## Launch the container

```
docker run -it -v "$PWD:/workdir" -w /workdir -e DISPLAY --net=host -v $XAUTHORITY:/root/.Xauthority renode-zephyr-docker:latest /bin/bash
```

Note: current directory will be set as a working directory. If you want to use a different path, replace the `$PWD` value.

## Prepare the Zephyr project

If your working directory already contains a cloned Zephyr setup, you can omit this step.

```
mkdir zephyrproject && cd zephyrproject
west init .
west update
west zephyr-export
```

## Build a demo

In this example we will build the `shell` demo for the `hifive1` target.

```
cd zephyr
west build -p always -b hifive1 samples/subsys/shell/shell_module/
```

## Simulate in Renode

To simulate demo build in previous step, you can use one of the build-in commands in the `west` tool (official Zephyr's meta-tool)

```
west simulate --runner=renode
```

Tip: You can add an extra argument `--renode-arg="--ui"`, which will enable new Renode UI:
```
west simulate --runner=renode --renode-arg="ui"
```


Note: Not every target has defined .resc file so some of them will not work with `west simulate` command.

To list supported targets, search for the `.resc` files available in the Zephyr tree:

```
find . -name "*.resc"
```
