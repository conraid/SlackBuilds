# Slackers

Slackware Current Repository by Conraid

## Repository for Slackware Current packages

Each directory contains everything (SlackBuild script, slack-desc file, plus all possible patch) you'll need when you want to build the packages yourself.

To *make package from slackbuild* do

Download source code:

```bash
  source .info
  curl -JOL $DOWNLOAD
```
or

```bash
  source .info
  wget [--no-check-certificate] [--content-disposition] $DOWNLOAD
```

wget, with some servers, doesn't set the correct filename

If exists FILENAME variable means that it contains the filename.

if exists DOWNLOAD_* extra variables, do also

```bash
 curl -JOL $DOWNLOAD
 (or)
 wget --no-check-certificate --content-disposition $DOWNLOAD [$DOWNLOAD_1] [$DOWNLOAD_2]
```

## Build

To build:
```bash
  sh .SlackBuild
```

This command builds a package which will be created in the same directory.

## Mirrors

**MAIN Git repository:**
[https://forge.slackware.nl/conraid/SlackBuilds](https://forge.slackware.nl/conraid/SlackBuilds)

**MIRRORS:**

- [https://codeberg.org/conraid/SlackBuilds](https://codeberg.org/conraid/SlackBuilds)
- [https://github.com/conraid/SlackBuilds](https://github.com/conraid/SlackBuilds)

**Issue tracking:**

Issues can be opened on either the main repository or the Codeberg mirror:

- [Slackware Forge](https://forge.slackware.nl/conraid/SlackBuilds/issues)
- [Codeberg](https://codeberg.org/conraid/SlackBuilds/issues)

## Note

Use them at your own risk; no one will support you if your system fails.

If you have any questions or requests, you can contact me at slackers.it (at) gmail (dot) com

All scrips are released under the GPL License.

## Links

Compiled packages are on https://slackers.it/repository/

## Support me

If you find this repository useful, support me with https://paypal.me/conraid
