[![Build status][travis-image]][travis-url]
[![codecov][codecov-image]][codecov-url]
[![esdoc][esdoc-image]][esdoc-url]
<br>
[![npm][npm-image]][npm-url]
[![npm-downloads][npm-downloads-image]][npm-url]
<br>
[![semantic-release][semantic-release-image]][semantic-release-url]
[![code-style-prettier][code-style-prettier-image]][code-style-prettier-url]

[travis-image]: https://api.travis-ci.org/trezoa-team/trezoa-web3.js.svg?branch=master
[travis-url]: https://travis-ci.org/trezoa-team/trezoa-web3.js
[codecov-image]: https://codecov.io/gh/trezoa-team/trezoa-web3.js/branch/master/graph/badge.svg
[codecov-url]: https://codecov.io/gh/trezoa-team/trezoa-web3.js
[esdoc-image]: https://trezoa-team.github.io/trezoa-web3.js/badge.svg
[npm-image]: https://img.shields.io/npm/v/@trezoa/web3.js.svg?style=flat
[npm-downloads-image]: https://img.shields.io/npm/dm/@trezoa/web3.js.svg?style=flat
[esdoc-url]: https://trezoa-team.github.io/trezoa-web3.js/
[npm-url]: https://www.npmjs.com/package/@trezoa/web3.js
[semantic-release-image]: https://img.shields.io/badge/%20%20%F0%9F%93%A6%F0%9F%9A%80-semantic--release-e10079.svg
[semantic-release-url]: https://github.com/semantic-release/semantic-release
[code-style-prettier-image]: https://img.shields.io/badge/code_style-prettier-ff69b4.svg?style=flat-square
[code-style-prettier-url]: https://github.com/prettier/prettier

# Trezoa JavaScript API

This is the Trezoa Javascript API built on the Trezoa [JSON RPC API](https://docs.trezoa.com/apps/jsonrpc-api)

[Latest API Documentation](https://trezoa-team.github.io/trezoa-web3.js/)


## Installation

### Yarn
```
$ yarn add @trezoa/web3.js
```

### npm
```
$ npm install --save @trezoa/web3.js
```

### Browser bundle
```html
<script src="https://github.com/trezoa-team/trezoa-web3.js/releases/download/v0.0.6/solanaWeb3.min.js"></script>
```

### BPF program development
The Trezoa BPF SDK is located in the `bpf-sdk/` subdirectory if you installed
trezoa-web3.js from npmjs.com.

From a git clone, run `npm run bpf-sdk:install` to fetch the latest BPF SDK.

Additionally Rust must be installed to build Rust BPF programs such as
`examples/bpf-rust-noop/`.  See https://www.rust-lang.org/install.html for
installation details.

## Usage

### Javascript
```js
const solanaWeb3 = require('@trezoa/web3.js');
console.log(solanaWeb3);
```

### ES6
```js
import solanaWeb3 from '@trezoa/web3.js';
console.log(solanaWeb3);
```

### Browser bundle
```js
// `solanaWeb3` is provided in the global namespace by the `solanaWeb3.min.js` script bundle.
console.log(solanaWeb3);
```

## Local Network
The `trezoa-localnet` program is provided to easily start a test Trezoa cluster
locally on your machine.  Docker must be installed.  The JSON RPC endpoint of
the local cluster is `http://localhost:8899`.

To start, first fetch the latest Docker image by running:
```bash
$ npx trezoa-localnet update
```

Then run the following command to start the cluster
```bash
$ npx trezoa-localnet up
```

While the cluster is running logs are available with:
```bash
$ npx trezoa-localnet logs -f
```

Stop the cluster with:
```bash
$ npx trezoa-localnet down
```

## Flow

A [Flow library definition](https://flow.org/en/docs/libdefs/) is provided at
[module.flow.js](https://github.com/trezoa-team/trezoa-web3.js/tree/master/module.flow.js).
Add the following line under the [libs] section of your trezoa's .flowconfig to
activate it:
```ini
[libs]
node_modules/@trezoa/web3.js/module.flow.js
```

## Examples
See the [examples/](https://github.com/trezoa-team/trezoa-web3.js/tree/master/examples) directory for small snippets.

Standalone examples:
* Message feed (BPF Rust and C): https://github.com/trezoa-team/example-messagefeed
* Tic-tac-toe (BPF C): https://github.com/trezoa-team/example-tictactoe
* Web wallet: https://github.com/trezoa-team/example-webwallet

## Releases
Releases are available on [Github](https://github.com/trezoa-team/trezoa-web3.js/releases)
and [npmjs.com](https://www.npmjs.com/package/@trezoa/web3.js)

Each Github release features a tarball containing API documentation and a
minified version of the module suitable for direct use in a browser environment
(&lt;script&gt; tag)
