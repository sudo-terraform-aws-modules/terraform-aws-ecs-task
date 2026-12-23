# Changelog

All notable changes to this module are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the module uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [2.0.0] - 2026-12-23

### Added

- `network_mode`, `requires_compatibilities`, `volumes` (including EFS) and `tags` variables
- `task_definition_arn_without_revision`, `family` and `revision` outputs
- Examples, unit tests and CI from the SUDO module template

### Changed

- **Breaking:** `container_definitions` must be a JSON array; use `container_definition_json_list` from the ecs-container module
- **Breaking:** requires Terraform >= 1.3.0 and AWS provider >= 6.0.0
- Resources are renamed to `this`, with `moved` blocks to preserve state

[Unreleased]: https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-task/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-task/releases/tag/v2.0.0
