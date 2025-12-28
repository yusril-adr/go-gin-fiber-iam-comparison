<p align="center">
  <a href="http://go.dev/" target="blank"><img src="image.png" width="500" alt="Go Logo" /></a>
</p>

# Go Gin vs Fiber - IAM Performance Comparison

A load testing project to benchmark and compare performance between [go-gin-iam](https://github.com/yusril-adr/go-gin-iam) and [go-fiber-iam](https://github.com/yusril-adr/go-fiber-iam) frameworks. This project measures requests per second (RPS) for identical IAM (Identity and Access Management) implementations across different Go web frameworks.

## Prerequisites

- [wrk](https://github.com/wg/wrk) - Modern HTTP benchmarking tool
  ```bash
  # macOS
  brew install wrk

  # Ubuntu/Debian
  sudo apt-get install wrk

  # Build from source
  git clone https://github.com/wg/wrk.git
  cd wrk
  make
  ```

- Either [go-gin-iam](https://github.com/yusril-adr/go-gin-iam) or [go-fiber-iam](https://github.com/yusril-adr/go-fiber-iam) running locally

## Project Structure

```
.
├── config.sh              # Benchmark configuration
├── run.sh                 # Main benchmark runner script
├── env.lua                # Environment variables (tokens)
├── makefile               # Simple make wrapper
└── endpoints/             # Lua scripts for each endpoint
    ├── health.lua
    └── iam/
        ├── auth/
        │   ├── sign_in.lua
        │   ├── renew_token.lua
        │   └── profile.lua
        └── user/
            ├── create_user.lua
            └── pagination_user.lua
```

## Configuration

Edit `config.sh` to customize benchmark parameters:

```bash
BASE_URL=http://localhost:3000  # Target server URL
DURATION=30s                     # Test duration
THREADS=4                        # Number of threads
CONNECTIONS=10                   # Number of connections
```

### Authentication Tokens

Update `env.lua` with valid access and refresh tokens from your IAM service:

```lua
local env = {
  accessToken = "your-access-token-here",
  refreshToken = "your-refresh-token-here"
}

return env
```

To obtain tokens, sign in to your IAM service and extract the tokens from the response.

### Role ID Configuration

The create user endpoint requires a valid role ID. Update `endpoints/iam/user/create_user.lua` with a role ID that exists in your IAM system:

```lua
{
  "name": "admin_%s",
  "email": "admin_%s@admin.com",
  "password": "Rahasia123!",
  "role_ids": ["ec4d37b8-57b7-406c-8fd4-aa28c7480ffd"]  // Update this role ID
}
```

You can obtain valid role IDs by querying your IAM system's roles endpoint or database.

## Tested Endpoints

This benchmark suite tests the following endpoints:

- **Health Check** - `GET /health`
- **Sign In** - `POST /api/v1/iam/auth/sign-in`
- **Refresh Token** - `GET /api/v1/iam/auth/renew-token`
- **Profile** - `GET /api/v1/iam/auth/profile`
- **Create User** - `POST /api/v1/iam/users`
- **User Pagination** - `GET /api/v1/iam/users`

## Usage

1. Start your IAM service (go-gin-iam or go-fiber-iam):
   ```bash
   # In your IAM project directory
   go run main.go
   ```

2. Update `config.sh` with the correct `BASE_URL` if different from `http://localhost:3000`

3. Update `env.lua` with valid authentication tokens

4. Run the benchmarks:
   ```bash
   make run
   ```

   Or directly:
   ```bash
   chmod +x run.sh
   ./run.sh
   ```

5. Review the output for each endpoint's performance metrics:
   - Requests/sec (RPS)
   - Latency statistics
   - Transfer rate
   - Error rate

### Comparing Frameworks

To compare Gin vs Fiber:

1. Run benchmarks against go-gin-iam:
   ```bash
   # config.sh
   BASE_URL=http://localhost:3000
   ```
   ```bash
   make run > gin-results.txt
   ```

2. Run benchmarks against go-fiber-iam:
   ```bash
   # config.sh
   BASE_URL=http://localhost:3001  # or your Fiber port
   ```
   ```bash
   make run > fiber-results.txt
   ```

3. Compare the results from both output files

## License

This project is licensed under the BSD 3-Clause License. See [LICENSE.md](LICENSE.md) for details.

---

**Author:** Yusril Adriansyah P.
