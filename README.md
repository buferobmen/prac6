# Journal Bloom Rails

Minimal Ruby on Rails app for an editorial-style blog homepage.

## What's inside

- `HomeController#index` as the root page
- magazine-style homepage layout
- styles served through `propshaft`

## Run on Windows

1. Install gems:

```powershell
bundle install
```

2. Start the server with one of these commands:

```powershell
.\start.ps1
```

or

```powershell
.\start.cmd
```

3. Open:

```text
http://127.0.0.1:3000
```

## Notes

- The project includes `bin/rails`, which Rails expects for app boot.
- The Windows launch scripts clear `RUBYOPT` before boot in case Ruby was started with incompatible options.
