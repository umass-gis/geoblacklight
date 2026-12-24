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

## Deployment

Deployment is handled with [kamal](https://kamal-deploy.org) and has some additional setup requirements.

### Setup

Aside from a standard development environment, you will need:

1. An authenticated github cli instance

   ```bash
   brew install gh
   gh auth login
   ```

2. The production credentials key (get it from a maintaner of the repository)

   ```bash
   echo "the-key-you-were-given" > config/credentials/production.key
   ```
   
### Deploying

Images are automatically built via github actions and pushed to the github container registry when the main branch
is updated. Once this is complete:

1. Bring your locally cloned repository up to date

   ```bash
   git checkout main
   git pull
   ```

2. Run the deploy script

   ```bash
   bin/deploy
   ```

### Accessories

The production instance runs solr as a kamal accessory, which is managed separately from the main application. It will
not be affected by standard deployment workflows.

After a minor solr update, a simple reboot should suffice but after a major update, a rebuild might be necessary.
Take extra care with it as changes will cause downtime.

## Contributing

Bug reports and pull requests are welcome on [GitHub](https://github.com/umass-gis/geoblacklight).

## License

The application is available as open source under the terms of the [Apache 2.0 License](LICENSE).
