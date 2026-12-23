# AGENTS.md

## Purpose
- Use this file as the operating guide for AI coding agents in this repository.
- Treat `doc/` as the source of truth for architecture and development practices.
- If code changes alter a practice or architecture decision, update the relevant `doc/` page in the same PR.
- 

## Project shape (what runs where)
- This is a Bloomreach (Hippo/brXM) multi-module Maven monorepo; root aggregator is `pom.xml` and inherits defaults from `brxm-defaults.xml`.
- This project is using Enterprise Bloomreach modules, which are not open source; see `cms/pom.xml` and `site/pom.xml` for dependencies.
- 

## Canonical docs to consult first
- `doc/br-default.md` for local runtime, Cargo profiles, distribution builds, and Docker profile usage.
- `doc/unit-test.md` for test style and quality expectations (JUnit 5 + Mockito, behavior-focused tests).
- `doc/how-to/release-process.md` for release execution and operational flow.
- `doc/how-to/commit-yaml-files.md` for Bloomreach YAML ordering caveats.

## Repository architecture (verify against docs + poms)
- Root `pom.xml` aggregates: `repository-data`, `cms-dependencies`, `cms`, `site`, `essentials`.
- `cms/`: CMS webapp and Spring/Bloomreach integrations.
- `site/components/`: Java domain logic, mappers/services, and JAX-RS resources.
- `site/webapp/`: HST webapp packaging and servlet/filter configuration.
- `repository-data/`: HCM/YAML config and content modules (`application`, `development`, `site`, `site-development`).

## Project-specific implementation patterns
- REST resources are wired via HST/CXF config in `site/components/src/main/resources/META-INF/hst-assembly/overrides/spring-plain-rest-api.xml`.
- Request filtering is enforced by `site/components/src/main/java/com/visitscotland/brxm/config/ApiOnlyFilter.java` and `site/webapp/src/main/webapp/WEB-INF/web.xml`.
- Prefer existing services/properties abstractions (`CMSProperties`, `ContentLogger`, value list mappings) over introducing parallel patterns.- 

## Development workflows (use documented defaults)
- Standard local flow: `mvn clean verify` then `mvn -P cargo.run`.
- Run without development data bootstrap when needed: `mvn -P cargo.run,without-development-data`.
- Build distributions with `-Pdist` or `-Pdist-with-development-data`.
- Use release scripts from `ci/` as documented in `doc/how-to/release-process.md`.

## Documentation maintenance rule (mandatory)
- When you detect a mismatch between current code and `doc/`, treat it as actionable technical debt.
- If your change introduces or modifies a high-level practice, architecture choice, or workflow, amend the corresponding file under `doc/` in the same change set.
- In PR notes or commit message, explicitly mention which `doc/` file was updated and why.
- Do not leave new conventions undocumented.

## Guardrails for agent edits
- Do not edit generated artifacts (`**/target/**`, exploded wars, Cargo runtime output) unless explicitly requested.
- Keep changes inside existing module boundaries; avoid cross-module shortcuts that bypass packaging conventions.
- For repository YAML changes, watch for `*.meta:order-before*` conflicts per `doc/how-to/commit-yaml-files.md`.
- Prefer minimal, reversible changes and keep behavior consistent with documented practices.

## Yaml files and conflict resolution
- When editing YAML files, ensure that `*.meta:order-before*` are not repeated or conflicting with other YAML files in the same module.

