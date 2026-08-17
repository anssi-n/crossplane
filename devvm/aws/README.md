```
kubectl create configmap devvm-aws-go-templates -n crossplane-system \
--from-file=templates/devvm-00-common.tmpl \
--from-file=templates/devvm-01-network.tmpl \
--from-file=templates/devvm-02-secutiry-group.tmpl \
--from-file=templates/devvm-03-ec2.tmpl \
--from-file=templates/devvm-04-output.tmpl 
```