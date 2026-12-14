The TF will deploy a lambda function alsoing with with associated resources, there is a pipiline in place that will deplopy the infra and nodejs app, the pipeline will only deploy once working branch is merged into main. Current flow is below. 

Client () → HTTPS → API Gateway → Lambda → RDS SQL Server


Future work:
Create domain and route53 rather than using api gw url. TLS certs?
Infra testing -  checkov
App testing - trivy, unit tests
Monitoring, logging and alerting
RDS scaling, more readers over diff AZs
Branch protection, PR needs approval
GHA to AWS auth
API hardening, throttling, auth. 
Store secret in secret manager rather than GHA env var. 


How to run: You can run via pipeline or run locally, if ran locally it will ask for the DB PWD, you can set it then, if ran via pipeline it will run without pwd prompt as its stores as a env var

Local: terraform plan --destroy -var-file="tfvars/dev.tfvars", if happy with plan then "terraform apply --destroy -var-file="tfvars/dev.tfvars" make sure you run TF init first
