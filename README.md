# UMass Amherst Portal for Geospatial Data

UMAP GeoData is the University of Massachusetts Amherst's [GeoBlacklight](https://geoblacklight.org) instance,
managed and hosted by the University Libraries.

## Development

### Setup

1. Install and configure [mise](https://mise.jdx.dev).

   ```bash
   brew install mise
   # follow any first time setup instructions
   mise settings add idiomatic_version_file_enable_tools java node ruby
   ```

2. Clone the repository.

   ```
   git clone git@github.com:/umass-gis/geoblacklight.git
   cd geoblacklight
   ```

3. Install java, node and ruby via mise.

   ```bash
   mise install
   ```

4. Run the setup script.

   ```bash
   bin/setup
   ```

### Scripts

```bash
bin/dev     # run development server
bin/rspec   # run tests
bin/rubocop # ruby linter
bin/setup   # setup script
```

## Contributing

Bug reports and pull requests are welcome on [GitHub](https://github.com/umass-gis/geoblacklight).

## License

The application is available as open source under the terms of the [Apache 2.0 License](LICENSE).
