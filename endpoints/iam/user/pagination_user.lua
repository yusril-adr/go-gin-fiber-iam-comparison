local env = require("../../../env")

wrk.headers["Content-Type"] = "application/json"

wrk.method = "GET"
wrk.path   = "/api/v1/iam/users?page=1&per_page=10"
wrk.body   = nil
wrk.headers["Authorization"] = "Bearer " .. env.accessToken
