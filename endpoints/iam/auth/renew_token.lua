local env = require("../../../env")

wrk.headers["Content-Type"] = "application/json"

wrk.method = "GET"
wrk.path   = "/api/v1/iam/auth/renew-token"
wrk.body   = nil
wrk.headers["Authorization"] = "Bearer " .. env.refreshToken
