#!/bin/bash

node node_modules/tsx/dist/cli.mjs server/index.ts &
node node_modules/vite/bin/vite.js --host 0.0.0.0 --port 5000
