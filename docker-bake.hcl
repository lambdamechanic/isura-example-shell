variable "base_tag" {
  default = "isura-example-shell/base:latest"
}

variable "agent_base_context" {
  default = "target:base"
}

group "default" {
  targets = [
    "base",
    "agent-shell",
  ]
}

# Base image with bd, tmux, and a non-root agent user.
target "base" {
  context    = "."
  dockerfile = "docker/base/Dockerfile"
  tags       = ["${base_tag}"]
  platforms  = ["linux/amd64"]
}

# Shared settings for agent layers.
target "agent-common" {
  context    = "."
  platforms  = ["linux/amd64"]
  depends_on = ["base"]
  contexts = {
    base = "${agent_base_context}"
  }
  args = {
    BASE_IMAGE = "base"
  }
}

# Minimal shell agent used by isura dispatch.
target "agent-shell" {
  inherits   = ["agent-common"]
  dockerfile = "docker/agents/shell.Dockerfile"
  tags       = ["isura-example-shell/agent-shell:latest"]
}
