class Vurvey < Formula
  desc "Terminal client for the Vurvey API"
  homepage "https://vurvey.com"
  version "0.24.9"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/vurvey-cli-releases/v0.24.9/vurvey_0.24.9_darwin_arm64.tar.gz"
      sha256 "7e40a1ff4b7ad09a435a58e606acc7b798cd5c87ce99c65d23328c8b4fd3b518"
    else
      url "https://storage.googleapis.com/vurvey-cli-releases/v0.24.9/vurvey_0.24.9_darwin_amd64.tar.gz"
      sha256 "17cb875a554f3f62f19b1fd6c0799a7d3e71e55c5b537628ee4b22185931abb6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://storage.googleapis.com/vurvey-cli-releases/v0.24.9/vurvey_0.24.9_linux_arm64.tar.gz"
      sha256 "aed100578c81861a31c0b5733dca9598eff2eeb9c3ba5f7cf2c9bccfb61c2432"
    else
      url "https://storage.googleapis.com/vurvey-cli-releases/v0.24.9/vurvey_0.24.9_linux_amd64.tar.gz"
      sha256 "63478d10c4e72b7aeea30061219e779b94cfdb9381eb2de1c939501d051ff9ff"
    end
  end

  def install
    bin.install "vurvey"
  end

  test do
    assert_match "vurvey version", shell_output("#{bin}/vurvey --version")
  end
end
