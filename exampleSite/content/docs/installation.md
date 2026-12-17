---
title: "Installation"
date: 2025-12-07
weight: 10
description: "How to install the Shiloh theme."
---

## Requirements

- Hugo 0.158.0 or later (extended edition)
- Go 1.21+ (for Hugo modules)
- bun (or npm) to install the theme's packages, and Node.js to run the Tailwind CLI

## Using Hugo Modules

Add the theme as a module in your `hugo.yaml`:

```yaml
module:
  imports:
    - path: github.com/jwhumphries/shiloh
```

Then run:

```bash
hugo mod get -u
```

## Using Git Submodule

Clone the theme into your `themes` directory:

```bash
git submodule add https://github.com/jwhumphries/shiloh.git themes/shiloh
```

Add to your `hugo.yaml`:

```yaml
theme: shiloh
```

## Manual Installation

Download the theme and extract it to `themes/shiloh`.

## Configuration

The theme relies on Hugo pipes to build and compile CSS and JS. You must update your site configuration with the following required settings.

### Build Environment

The theme's `package.hugo.json` brings in Tailwind CSS v4, daisyUI and its other packages. From your site root, generate `package.json` and install it:

```bash
hugo mod npm pack
bun install --linker hoisted
```

Install `node_modules` in the site root: Hugo only reads packages below the site's working directory. With bun, use the hoisted linker, because Hugo rejects packages under bun's default `node_modules/.bun/` store. Hugo still needs Node.js 22 or later: it starts `node` itself to run the Tailwind CLI, with options bun does not support.

### Security Policy

Hugo 0.172 and later no longer allow `tailwindcss` to run by default. Allow it in `config/_default/security.toml`:

```toml
[exec]
  allow = ['^(dart-)?sass$', '^go$', '^git$', '^node$', '^postcss$', '^tailwindcss$']
```

### Build Configuration

Add the following to your configuration (e.g., `hugo.toml` or `config/_default/build.toml`) to enable build stats and cache busting:

```toml
[buildStats]
  enable = true

[[cachebusters]]
  source = 'assets/notwatching/hugo_stats\.json'
  target = 'css'

[[cachebusters]]
  source = '(postcss|tailwind)\.config\.js'
  target = 'css'
```

### Module Mounts

Add the following mounts to your configuration (e.g., `hugo.toml` or `config/_default/module.toml`) to handle build stats and fonts:

```toml
[[mounts]]
  disableWatch = true
  source = 'hugo_stats.json'
  target = 'assets/notwatching/hugo_stats.json'

# Fontsource font mounts
[[mounts]]
  source = 'node_modules/@fontsource-variable/fira-code/files'
  target = 'static/fonts/fira-code'

[[mounts]]
  source = 'node_modules/@fontsource-variable/lora/files'
  target = 'static/fonts/lora'

[[mounts]]
  source = 'node_modules/@fontsource-variable/fraunces/files'
  target = 'static/fonts/fraunces'
```

Note: Adjust the `source` paths for the fonts depending on where your `node_modules` are located relative to your site root.
