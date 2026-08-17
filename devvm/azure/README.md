```
kubectl create configmap devvm-azure-go-templates -n crossplane-system \
--from-file=templates/devvm/devvm-00-common.tmpl \
--from-file=templates/devvm/devvm-01-render-shared.tmpl \
--from-file=templates/devvm/devvm-02-render-vm.tmpl \
--from-file=templates/devvm/devvm-03-render-output.tmpl
```