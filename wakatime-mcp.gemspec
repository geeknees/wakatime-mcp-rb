# frozen_string_literal: true

require_relative "lib/wakatime_mcp"

Gem::Specification.new do |spec|
  spec.name = "wakatime-mcp"
  spec.version = WakatimeMcp::VERSION
  spec.authors = ["Masumi Kawasaki"]
  spec.email = ["geeknees@gmail.com"]

  spec.summary = "WakaTime MCP server implementation in Ruby"
  spec.description = "A Model Context Protocol server that exposes WakaTime summary tools via stdio. " \
                     "Provides wakatime_summaries and wakatime_today tools for querying your coding activity."
  spec.homepage = "https://github.com/geeknees/wakatime-mcp-rb"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.3.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"
  spec.metadata["documentation_uri"] = "#{spec.homepage}/blob/main/README.md"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = Dir.glob(%w[
    lib/**/*
    bin/*
    README.md
    LICENSE
    CHANGELOG.md
  ])
  spec.bindir = "bin"
  spec.executables = ["wakatime_mcp"]
  spec.require_paths = ["lib"]

  spec.add_dependency "base64", "~> 0.2"
  spec.add_dependency "mcp-rb", "~> 0.3"
end
