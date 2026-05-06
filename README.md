# cooler
Small source-built container for `cooler`.

## Quick Usage

```bash
# Pull the image
docker pull docker.io/picotainers/cooler:latest

# Run the tool
docker run --rm docker.io/picotainers/cooler:latest --help
```

## Usage with input files

```bash
docker run --rm -v "$(pwd):/data" docker.io/picotainers/cooler:latest --help
```
