class Margile < Formula
  include Language::Python::Virtualenv

  desc "Agile boards made of Markdown files, for developers and their AI assistants"
  homepage "https://margile.erwindavid.com"
  url "https://files.pythonhosted.org/packages/c9/91/bf8d038785228cb82dd96d9aca18daa9a4610ea404bb1b932223a98a74f1/margile-0.7.9.tar.gz"
  sha256 "19317cb600c7906b0ff33890af10c89ddd135e5744d27784ab7409e2cfa390da"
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
