class Margile < Formula
  include Language::Python::Virtualenv

  desc "Agile boards made of Markdown files, for developers and their AI assistants"
  homepage "https://margile.erwindavid.com"
  url "https://files.pythonhosted.org/packages/47/e0/b2890765ca564458126afcd52178e093385f53ec5a6e64f45828c3133ca2/margile-0.8.0.tar.gz"
  sha256 "354e5d356567a292b92bf739a02eb8516b0b58bf1c0e2ac74851cd5c0c48071b"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"margile", "example", "demo"
    assert_match "11 items checked, 0 errors", shell_output("#{bin}/margile check demo")
    system bin/"margile", "init", "project"
    touch testpath/"project/board/_Epics/AUTH.md"
    (testpath/"project/board/1 Backlog/AUTH-Login page.md").write "Users can sign in.\n"
    cd "project" do
      system bin/"margile", "move", "Login page", "To Do"
    end
    assert_path_exists testpath/"project/board/2 To Do/AUTH-Login page.md"
  end
end
