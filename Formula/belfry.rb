class Belfry < Formula
  desc "Command-line client for Belfry terminal servers"
  homepage "https://belfry.sstools.co"
  url "https://belfry.sstools.co/downloads/belfry-cli-0.5.0.zip"
  sha256 "9a1f3e7e2ddbe545b17c49d25c02c97a1f25fe65063d9a9538b8d56b94afbf33"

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
