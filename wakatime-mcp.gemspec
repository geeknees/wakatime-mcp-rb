# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "wakatime-mcp"
  spec.version = "0.0.1"
  spec.authors = ["Masumi Kawasaki"]
  spec.email = ["geeknees@gmail.com"]


  spec.summary = "WakaTime MCP server implementation in Ruby"
  spec.description = "A Model Context Protocol server that exposes WakaTime summary tools"
  spec.homepage = "https://github.com/yourusername/wakatime-mcp-rb"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.3.0"

  spec.files = Dir["lib/**/*", "bin/*", "README.md", "LICENSE"]
  spec.bindir = "bin"
  spec.executables = ["wakatime_mcp"]
  spec.require_paths = ["lib"]

  spec.add_dependency "base64", "~> 0.2"

  spec.metadata["rubygems_mfa_required"] = "true"
end
