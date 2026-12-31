class Margile < Formula
  include Language::Python::Virtualenv

  desc "Agile boards made of Markdown files, for developers and their AI assistants"
  homepage "https://margile.erwindavid.com"
  url "https://files.pythonhosted.org/packages/cd/c5/cb03f7851da8b4d8f23cacbbe487634574e6e6c62fc4d07044d932261a36/margile-0.7.8.tar.gz"
  sha256 "f3e22b264c9fe2162c73488345ca3f56ac6250dcf8e829d4f42a1d7b34dcd63d"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"margile", "example", "demo"
    assert_match "11 items checked, 0 errors", shell_output("#{bin}/margile check demo")
    system bin/"margile", "init", "project"
    (testpath/"project/board/1 Backlog/AUTH-Login page.md").write "Users can sign in.\n"
    cd "project" do
      system bin/"margile", "move", "Login page", "To Do"
    end
    assert_path_exists testpath/"project/board/2 To Do/AUTH-Login page.md"
  end
end
