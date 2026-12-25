class Belfry < Formula
  desc "Command-line client for Belfry terminal servers"
  homepage "https://belfry.sstools.co"
  url "https://belfry.sstools.co/downloads/belfry-cli-0.4.1.zip"
  sha256 "3a82a05b4ad0913d244ad2c00c63b93ace66a10dff6be189a678b33b2ddcc5d7"

  livecheck do
    url "https://belfry.sstools.co/downloads/belfry-cli.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sequoia

  def install
    bin.install "belfry"
  end

  test do
    assert_match "belfry #{version}", shell_output("#{bin}/belfry --version")
  end
end
