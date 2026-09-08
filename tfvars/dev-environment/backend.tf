bucket = "daws84s-karthikeya-remote-state-dev-environment" # created bucket name
key    = "tfvars-demo-dev-env" # our wish [ key is the state file, which is storedin side the bucket folder]
region = "us-east-1"
## Enable S3 native state locking
encrypt        = true
use_lockfile   = true # Enable S3 native state locking