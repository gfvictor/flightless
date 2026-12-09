# Journal

## 2026.12.08 - Power and Networking

First real work on `linux-lab`: made sure it behaves like a server, not a laptop that happens to be running a Linux distro.

Closing the lid used to suspend the machine by defult (pointless for something meant to run headless on a shelf). Fixed by setting `HandleLidSwitch=ignore` (plus the docked/external-power variants) in `/etc/systemd/logind.conf` and restarting `systemd-logind`. Tested by closing the lid on AC Power and confirming SSH stayed up.

Static IP was already handled via netplan defore I started this log - the machine reconnects to the same address on every reboot, which matters since the rest of this setup (SSH, firewall rules) assumes a stable address.

## 2026.12.08 - SSH hardening, and real gotcha

Goal: SSH should only accept key-based auth, no password, no root login.

Edited `/etc/ssh/sshd_config`:
```bash
PasswordAuthentication no
PubkeyAuthentication yes
PermitRootLogin no
```
Restarted `ssh`, tested from a second terminal on my main machine = key-only login worked fine.

Later, while debugging an unrelated terminfo issue, I accindentally SSH'd from outside `linux-lab` back into itself and
got a password prompt - which shouldn't have been possible anymore. Checked the effective config (not just the file)
with: `sudo sshd -T | grep -iE "passwordauthentication|kbdinteractiveauthitentication|permitrootlogin"` and found
`passwordauthentication yes` - my edit hadn't actually taken effect.
Root cause: Ubuntu Server's installer had dropped a `PasswordAuthentication yes` override into
`/etc/ssh/sshd_config.d/50-cloud-init.conf`, and that file gets included *before* the rest of `sshd_config` is parsed. In OpenSSh, the first occurence of a directive wins, so that drop-in silently overrode my later edit in the main file.

Fixed it in the actual file that was winning, restarted `ssh`, and confirmed with `sshd -T` again. This time,
`passwordauthentication no`, for real. Also checked `cloud-init status` to make sure it wouldn't regenerate that file on
next boot: it reported `disabled`, so the fix sticks.

Lesson: always verify *effective* sshd config with `sshd -T`, not just grep the file you edited. Ubuntu's `sshd_config.d/` drop-ins can silently win.

## 2026.12.09 - Firewall and small quality-of-life thing

Installed and enabled `ufw`, default-deny inbound, default-allow outbound, with only `OpenSSH` allowed in:
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow OpenSSH
sudo ufw enable
```
confirmed with `ufw status verbose`.

Also added a battery percetage indicator to my bash prompt (`~/.bashrc`), since this is laptop hardware and I want to
know its charge state at a glance without a separate command.

## 2026.12.09 - Neovim config, the wrong way and the right way

Tried linking my personal Neovim config (cloned earlier from my private dotfiles repo) into place with: `ln
~/Files/dotfiles/nvim/ ~/.config/nvim` which failed immediately: `hard link not allowed for directory` - I'd left off
the `-s` flag, so `ln` tried to create a hard link instead of a symlink, and directories can't be hard-linked.

Turned out the actual config file I'd cloned earlier was corrupted, so even after fixing the command this needed
re-checking. Final working version:
```bash
ln -s ~/Files/dotfiles/nvim ~/.config/nvim
readlink -f ~/.config/nvim
```
Confirmed the symlink resolves to the real absolute path before opening `nvim` again.
