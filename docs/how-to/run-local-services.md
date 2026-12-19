# Run local services on macOS

## Search

Import `dotfiles.homeModules.searxng`. Set `dotfiles.searxng.port` if another process uses
port 8888. After activation, open `http://127.0.0.1:8888` or check the job with
`launchctl print "gui/$(id -u)/org.nix-community.home.searxng"`.

The user agent starts Waitress at login. Each start replaces `searxng/settings.yml` under the
XDG state directory with a private file and a fresh signing secret. Old signed links can expire.
Keep your own settings outside that directory. The service uses POST for searches, but the
selected engines still receive queries. Other processes on the Mac can reach the listener.

Remove the import and apply your host configuration to unload the job. Inspect the remaining
state before deciding whether to remove it.
