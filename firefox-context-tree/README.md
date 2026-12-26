# Context Tree has moved

The project is at **https://github.com/pimlock/context-tree/**, and its documentation at https://pimlock.github.io/context-tree/.

**Do not delete this folder.** Versions of the Firefox extension from before the move look for updates at
https://pimlock.github.io/firefox-context-tree/updates.json, and an installed copy can't learn another address.
`updates.json` leads them to a version that knows the new one. `install.sh` runs the script from the new address, and the
pages redirect to the new documentation.

- Never set a custom domain for this site: GitHub would then send every old address there.
- Never create another repository called `firefox-context-tree`.

Nothing here needs changes for a new release, as long as the first entry of `updates.json` is a version with the new
address (or one from addons.mozilla.org) and its file can still be downloaded.

**The exception:** if Mozilla ever disables or blocks the version that is listed first, list a working one before it at
once. Firefox does not install a blocked version, so everyone who still asks here would be stuck.
