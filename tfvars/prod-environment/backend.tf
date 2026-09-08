bucket = "daws84s-karthikeya-remote-state-prod-environment" # created bucket name
key    = "tfvars-demo-prod" # our wish [ key is the state file, which is storedin side the bucket folder]
region = "us-east-1"
## Enable S3 native state locking
encrypt        = true
use_lockfile   = true # Enable S3 native state locking