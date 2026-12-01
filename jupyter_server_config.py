import os

c = get_config()  # noqa: F821

token = os.environ.get("JUPYTER_TOKEN", "").strip()
if not token:
    raise RuntimeError("JUPYTER_TOKEN is required.")

c.ServerApp.token = token
c.ServerApp.password = ""
c.ServerApp.root_dir = "/root"          # whole home visible, not just /work
c.ServerApp.terminals_enabled = True
c.ServerApp.allow_root = True
c.ServerApp.allow_remote_access = True
c.ServerApp.quit_button = False
# NOTE: jpserver_extensions is intentionally NOT overridden, so all
# default extensions (terminals, notebook shim, etc.) stay enabled.
