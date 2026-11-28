class Multidig < Formula
  desc "See how far a DNS change has propagated"
  homepage "https://github.com/sratabix/multidig"
  license "GPL-2.0-only"

  on_macos do
    on_arm do
      url "https://github.com/sratabix/multidig/releases/download/v0.0.4/multidig_darwin_arm64"
      sha256 "2444ab5f99adcf836e5f7a2c0873aeff1997b76908bb2bc9d7cdf6ae9a2a869f"
    end
    on_intel do
      url "https://github.com/sratabix/multidig/releases/download/v0.0.4/multidig_darwin_amd64"
      sha256 "a53e6631089cf00fd3bf4453579e9e7594ccf4e7de00561f4ab97d7ac12ad1ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sratabix/multidig/releases/download/v0.0.4/multidig_linux_arm64"
      sha256 "353a1181b6241afe0d91925f5bb1c07f1513374d05e9a36f664280514631f0d6"
    end
    on_intel do
      url "https://github.com/sratabix/multidig/releases/download/v0.0.4/multidig_linux_amd64"
      sha256 "f11f196212847c5508841f11fec70e306945a6237246ecfd78064adc3437e145"
    end
  end

  def install
    bin.install Dir["multidig_*"].first => "multidig"
    (bin/"multidig").chmod 0755
    generate_completions_from_executable(bin/"multidig", "completion")
  end

  test do
    assert_match "multidig #{version}", shell_output("#{bin}/multidig --version")
    assert_match "complete -F _multidig multidig", (bash_completion/"multidig").read
    assert_match "#compdef multidig", (zsh_completion/"_multidig").read
    assert_match "complete -c multidig", (fish_completion/"multidig.fish").read
  end
end
