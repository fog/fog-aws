# Changelog

## [Unreleased](https://github.com/fog/fog-aws/tree/HEAD)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.33.6...HEAD)

- Raise required\_ruby\_version to >= 3.3, which drops support for Ruby older than 3.3 (costajohnt)

## [v3.33.6](https://github.com/fog/fog-aws/tree/v3.33.6) (2026-12-11)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.33.5...v3.33.6)

**Merged pull requests:**

- perf(aws): allocate less in `Fog::AWS.escape` [\#774](https://github.com/fog/fog-aws/pull/774) ([SimenB](https://github.com/SimenB))
- Apply connection\_options timeouts to credential requests [\#773](https://github.com/fog/fog-aws/pull/773) ([stanhu](https://github.com/stanhu))
- Update rubyzip requirement from ~> 3.6.0 to ~> 3.7.0 [\#772](https://github.com/fog/fog-aws/pull/772) ([dependabot](https://github.com/apps/dependabot))
- Add enable\_put\_object\_content\_md5 option for PutObject requests [\#771](https://github.com/fog/fog-aws/pull/771) ([lyn1dev](https://github.com/lyn1dev))
- Fix Route 53 hosted zone parsers picking up nested Features names [\#770](https://github.com/fog/fog-aws/pull/770) ([geemus](https://github.com/geemus))
- Keep CloudFront distribution ETag current after updates [\#768](https://github.com/fog/fog-aws/pull/768) ([costajohnt](https://github.com/costajohnt))
- Fix IAM list\_policy\_versions pagination fields [\#767](https://github.com/fog/fog-aws/pull/767) ([costajohnt](https://github.com/costajohnt))
- Fix SimpleDB get\_attributes AttributeName params [\#766](https://github.com/fog/fog-aws/pull/766) ([costajohnt](https://github.com/costajohnt))
- Fix RDS cluster Status being overwritten by VPC security group Status [\#765](https://github.com/fog/fog-aws/pull/765) ([costajohnt](https://github.com/costajohnt))

## [v3.33.5](https://github.com/fog/fog-aws/tree/v3.33.5) (2026-10-30)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.33.4...v3.33.5)

- Fetch IAM profile credentials in ECS \#764 (plribeiro3000)

## [v3.33.4](https://github.com/fog/fog-aws/tree/v3.33.4) (2026-09-28)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.33.3...v3.33.4)

- drop codeclimate test reporter, which forced ancient simplecov and broke ci (geemus)

**Merged pull requests:**

- let connection set concurrency for multipart copy \#761 (mshibuya)

- bump rubyzip \#762 (dependabot)


## [v3.33.3](https://github.com/fog/fog-aws/tree/v3.33.3) (2026-08-28)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.33.2...v3.33.3)

**Merged pull requests:**

- fix thread safety of shared Fog::Storage connections [\#759](https://github.com/fog/fog-aws/pull/759) ([stanhu](https://github.com/stanhu))

- fix flaky describe_spot_price_history [\#760](https://github.com/fog/fog-aws/pull/760) ([stanhu](https://github.com/stanhu))

- Bump actions/checkout from 6 to 7 [\#758](https://github.com/fog/fog-aws/pull/758) ([dependabot](https://github.com/apps/dependabot))

- Bump actions/dependency-review-action from 4 to 5 [\#757](https://github.com/fog/fog-aws/pull/757) ([dependabot](https://github.com/apps/dependabot))

- Bump fog/.github/.github/workflows/ci.yml from 1.5.0 to 1.6.0 [\#756](https://github.com/fog/fog-aws/pull/756) ([dependabot](https://github.com/apps/dependabot))

## [v3.33.2](https://github.com/fog/fog-aws/tree/v3.33.2) (2026-04-20)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.33.1...v3.33.2)

**Merged pull requests:**

- bug(aws/storage): include non-standard port in Host header for signature v4 [\#755](https://github.com/fog/fog-aws/pull/755) ([stanhu](https://github.com/stanhu))
- Bump actions/checkout from 5 to 6 [\#753](https://github.com/fog/fog-aws/pull/753) ([dependabot](https://github.com/apps/dependabot))

## [v3.33.1](https://github.com/fog/fog-aws/tree/v3.33.1) (2025-11-03)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.33.0...v3.33.1)

**Closed issues:**

- aws\_credentials\_refresh\_threshold\_seconds gets wiped when credentials are refreshed [\#751](https://github.com/fog/fog-aws/issues/751)
- Frozen string errors in ruby 3.4 [\#745](https://github.com/fog/fog-aws/issues/745)

**Merged pull requests:**

- bug\(aws/storage\): avoid overwriting refresh threshold with nil [\#752](https://github.com/fog/fog-aws/pull/752) ([geemus](https://github.com/geemus))
- Bump github/codeql-action from 3 to 4 [\#749](https://github.com/fog/fog-aws/pull/749) ([dependabot[bot]](https://github.com/apps/dependabot))
- Bump actions/checkout from 4 to 5 [\#748](https://github.com/fog/fog-aws/pull/748) ([dependabot[bot]](https://github.com/apps/dependabot))

## [v3.33.0](https://github.com/fog/fog-aws/tree/v3.33.0) (2025-08-07)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.32.0...v3.33.0)

**Closed issues:**

- Add support for ListObjectsV2 [\#741](https://github.com/fog/fog-aws/issues/741)
- NoMethodError (undefined method `copy\_object' for "close":String\) [\#702](https://github.com/fog/fog-aws/issues/702)

**Merged pull requests:**

- storage headers should be rejected in a case-insensitive way [\#747](https://github.com/fog/fog-aws/pull/747) ([geemus](https://github.com/geemus))
- Update rubyzip requirement from ~\> 2.4.1 to ~\> 3.0.0 [\#746](https://github.com/fog/fog-aws/pull/746) ([dependabot[bot]](https://github.com/apps/dependabot))
- Fix \#741 Added list objects v2 api support [\#744](https://github.com/fog/fog-aws/pull/744) ([Ankk98](https://github.com/Ankk98))
- Update base64 requirement from ~\> 0.2.0 to \>= 0.2, \< 0.4 [\#743](https://github.com/fog/fog-aws/pull/743) ([dependabot[bot]](https://github.com/apps/dependabot))

## [v3.32.0](https://github.com/fog/fog-aws/tree/v3.32.0) (2025-05-27)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.31.0...v3.32.0)

**Closed issues:**

- Add ability to specify s3 restore object tier in post\_object\_restore [\#740](https://github.com/fog/fog-aws/issues/740)

**Merged pull requests:**

- Add ability to specify s3 restore object tier in post\_object\_restore [\#742](https://github.com/fog/fog-aws/pull/742) ([Ankk98](https://github.com/Ankk98))

## [v3.31.0](https://github.com/fog/fog-aws/tree/v3.31.0) (2025-04-21)

[Full Changelog](https://github.com/fog/fog-aws/compare/v3.30.0...v3.31.0)

**Closed issues:**

- Compute.describe\_instance\_status\(\) fails [\#734](https://github.com/fog/fog-aws/issues/734)

**Merged pull requests:**

- Fix Compute.describe\_instance\_status parser [\#735](https://github.com/fog/fog-aws/pull/735) ([kitherill](https://github.com/kitherill))
- Update rubyzip requirement from ~\> 2.3.0 to ~\> 2.4.1 [\#733](https://github.com/fog/fog-aws/pull/733) ([dependabot[bot]](https://github.com/apps/dependabot))



\* *This Changelog was automatically generated by [github_changelog_generator](https://github.com/github-changelog-generator/github-changelog-generator)*
