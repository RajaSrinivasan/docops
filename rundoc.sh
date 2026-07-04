#!/bin/bash
docker run -it \
  --mount type=bind,source=$HOME/Workspace,target=/ws \
  --rm -p 2223:22 docops:latest