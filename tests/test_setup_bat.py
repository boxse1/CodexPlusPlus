from pathlib import Path


def test_setup_bat_offers_install_and_uninstall_choices():
    text = Path("setup.bat").read_text(encoding="utf-8")

    assert "Codex++" in text
    assert "[1]" in text and "install" in text.lower()
    assert "[2]" in text and "uninstall" in text.lower()
    assert "[3]" in text and "update" in text.lower()
    assert "pip install -e ." in text
    assert "codex_session_delete setup" in text
    assert "codex_session_delete remove" in text
    assert "codex_session_delete update" in text
    assert "Start Codex++ now?" in text
    assert "pause" in text.lower()


def test_one_click_launcher_bootstraps_and_launches_codex_plus_plus():
    text = Path("Codex++.bat").read_text(encoding="utf-8")

    assert "Codex++ Launcher" in text
    assert "python -m venv" in text
    assert "pip install -e ." in text
    assert "pythonw.exe" in text
    assert "codex_session_delete launch" in text
    assert ".codex-plus-plus-installed" in text
