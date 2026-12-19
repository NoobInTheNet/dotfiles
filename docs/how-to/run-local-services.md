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

## Inference

On Apple Silicon, install [oMLX](https://github.com/jundot/omlx) separately. Check that
`omlx serve --help` lists `--base-path` and `--headless`. Stop any other instance using the
same port. Choose a trusted executable and set its absolute path in your Home Manager profile.

```nix
{
  imports = [ dotfiles.homeModules.omlx ];
  dotfiles.omlx.executable = "/opt/homebrew/bin/omlx";
  dotfiles.omlx.port = 8000;
}
```

The login job directs oMLX to `omlx` under the XDG state directory. The application owns the
settings, models and cache there. Supply a model you trust under its `models` directory and
check `http://127.0.0.1:8000/v1/models` after activation. Review model licenses separately.

Headless mode still exposes the administration API. Use this profile only on a Mac where you
trust the other local users and processes. Do not forward the port. Removing the import and
applying the configuration stops the job and leaves the models in place.
