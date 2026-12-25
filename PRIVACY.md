# DomainDeck privacy policy

Last updated: 25 December 2026

DomainDeck checks the health of websites: speed, certificate, security, mail
protection and DNS. It is made by szabolevi98 (info@levente.net) and is open
source under the GNU AGPL-3.0: https://github.com/szabolevi98/domaindeck

## In short

DomainDeck collects nothing. It has no account, no analytics, no advertising,
no crash reporting and no server of its own. The sites you check and watch are
stored only on your phone.

## What is stored, and where

Everything below is stored only on your device, in the app's private storage:

- **The sites you watch**, with the result of their last check and their last
  60 scores. Values of cookies a site sends are thrown away at once; only
  their names and settings are kept.
- **Monitoring results**: the background checks of the last 30 days.
- **Settings**: the theme, the language and how often to check.

A site you check but do not watch is not stored. A report you share as a PDF is
made on the phone and goes only where you send it.

App backups are turned off, so this data is not copied to Google Drive or any
other backup. Uninstalling the app deletes all of it.

## Network connections

DomainDeck connects only to:

- **The sites you check or watch**, asking for their front page the way a
  browser would, without signing in or sending any data about you. Like any
  website you open, they see your IP address.
- **Cloudflare (cloudflare-dns.com)**, to look up the DNS records of the site
  you check, over an encrypted connection; **Google (dns.google)** when
  Cloudflare does not answer. They receive the domain name being checked and
  your IP address, and nothing else. Their own policies apply:
  https://developers.cloudflare.com/1.1.1.1/privacy/public-dns-resolver/ and
  https://developers.google.com/speed/public-dns/privacy
- **1.1.1.1, 8.8.8.8 and 9.9.9.9**, only when a site cannot be reached, to tell
  whether the phone itself is offline. The app opens a connection and closes it
  at once without sending any data.

No data is sent to the developer.

## Permissions

- **Internet and network state**: to check the sites.
- **Notifications**: to tell you when a watched site goes down or comes back,
  or when its certificate is about to run out.
- **Run in the background and at startup**: for the checks of the sites you
  watch, which Android schedules at most every 15 minutes.

## Children

DomainDeck is a tool for people who run websites and is not directed at
children.

## Changes

Changes to this policy are published at this address, with a new date at the
top. Its history is in the project's Git repository.

## Contact

Questions about this policy: info@levente.net
