from ranger.api.commands import Command
import subprocess
import os


class open_in_editor(Command):

    def execute(self):
        file = self.fm.thisfile

        if file is None:
            return

        if file.is_directory:
            self.fm.enter_dir(file.path)
            return

        pane = os.environ.get("IDE_EDITOR_PANE")

        if not pane:
            self.fm.notify(
                "Editor pane not configured",
                bad=True
            )
            return

        path = file.path.replace("'", "''")

        command = (
            ":execute 'edit ' . "
            "fnameescape('" + path + "')"
        )

        subprocess.run([
            "tmux", "send-keys",
            "-t", pane, "Escape", "Escape"
        ], check=True)

        subprocess.run([
            "tmux", "send-keys",
            "-t", pane, "-l", command
        ], check=True)

        subprocess.run([
            "tmux", "send-keys",
            "-t", pane, "Enter"
        ], check=True)

        subprocess.run([
            "tmux", "select-pane",
            "-t", pane
        ], check=True)

