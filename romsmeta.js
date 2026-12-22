/* romsmeta.js
 * Copy metadata for the ROM collection from an existing ra3 host.
 * We don't copy the files; use pullroms.sh for that first.
 * I promise this will be easier under ra4.
 */
 
const fs = require("fs");
//const http = require("http"); // Node has `fetch()` now, so we shouldn't need the http unit. Hooray!

/* Before running this, ensure both ra3 servers are running.
 * On the remote source: romassist --dbroot=$(PWD)/data --htdocs=$(PWD)/src/www --no-update --public-port=2600
 * On this host: romassist --dbroot=$(PWD)/data --no-update
 * `make run-bg` should do it for both.
 */
const REMOTE_HOST = "192.168.1.82";
const REMOTE_PORT = 2600;
const LOCAL_PORT = 2600;

let localGames = [];
let remoteGames = [];

/* Fetch both lists.
 * We're going to download the entire content of both databases. A little heavy-handed.
 */
fetch(`http://localhost:${LOCAL_PORT}/api/game?index=0&count=10000&detail=blobs`).then(rsp => {
  if (!rsp.ok) throw rsp;
  return rsp.json();
}).then(rsp => {
  console.log(`local games: ${JSON.stringify(rsp)}`);
}).catch(e => {
  console.log(`Failed to fetch local games from localhost:${LOCAL_PORT}.`, e);
  process.exit(1);
});
