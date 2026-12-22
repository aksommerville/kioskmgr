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
const REMOTE_PATH_PREFIX = "/home/andy";
const LOCAL_PATH_PREFIX = "/home/andy";

let localGames = [];
let remoteGames = [];

/* Fetch both lists.
 * We're going to download the entire content of both databases. A little heavy-handed.
 */
fetch(`http://localhost:${LOCAL_PORT}/api/game?index=0&count=10000&detail=blobs`).then(rsp => {
  if (!rsp.ok) throw rsp;
  return rsp.json();
}).then(rsp => {
  console.log(`Got metadata for ${rsp.length} local games.`);
  localGames = rsp;
  return fetch(`http://${REMOTE_HOST}:${REMOTE_PORT}/api/game?index=0&count=10000&detail=blobs`);
}).then(rsp => {
  if (!rsp.ok) throw rsp;
  return rsp.json();
}).then(rsp => {
  console.log(`Got metadata for ${rsp.length} games from ${REMOTE_HOST}.`);
  remoteGames = rsp;
}).catch(e => {
  console.log(`Failed to fetch games metadata.`, e);
  process.exit(1);

/* With both lists in hand, decide which games need metadata installed.
 * We're not syncing data here, just filling in gaps in the local.
 */
}).then(() => {
  for (const remoteGame of remoteGames) {
  
    // Search for this game in our DB by path. Optionally swap out a prefix.
    let localPath = remoteGame.path;
    if (REMOTE_PATH_PREFIX !== LOCAL_PATH_PREFIX) {
      if (!remoteGame.path.startsWith(REMOTE_PATH_PREFIX)) {
        throw new Error(`${remoteGame.path}: Expected prefix ${JSON.stringify(REMOTE_PATH_PREFIX)}`);
      }
      localPath = LOCAL_PATH_PREFIX + remoteGame.path.substring(REMOTE_PATH_PREFIX.length);
    }
    let localGame = localGames.find(g => g.path === localPath);
    if (localGame) {
      console.log(`--- ${localPath}`);
      continue;
    }
    console.log(`>>> ${localPath}`);
  }
}).catch(e => {
  console.log(`Error updating local database.`, e);
  process.exit(1);
});
