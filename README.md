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

2. Install and configure mysql.

   ```bash
   brew install mysql
   brew services start mysql
   ```

   You'll likely want a local admin user to simplify login.

   ```bash
   sudo mysql -u root
   ```

   ```sql
   CREATE USER '<YOUR_USER_ACCOUNT>'@'localhost' IDENTIFIED BY '';
   GRANT ALL PRIVILEGES ON *.* TO '<YOUR_USER_ACCOUNT'@'localhost' WITH GRANT OPTION;
   FLUSH PRIVILEGES;
   EXIT;
   ```

3. Clone the repository.

   ```
   git clone git@github.com:/umass-gis/geoblacklight.git
   cd geoblacklight
   ```

4. Install java, node and ruby via mise.

   ```bash
   mise install
   ```

5. Run the setup script.

   ```bash
   bin/setup
   ```

### Scripts

```bash
bin/rails geoblacklight:server # run development server
bin/rspec                      # run tests
bin/rubocop                    # ruby linter
bin/setup                      # setup script
```

## Contributing

Bug reports and pull requests are welcome on [GitHub](https://github.com/umass-gis/geoblacklight).

## License

The application is available as open source under the terms of the [Apache 2.0 License](LICENSE).
