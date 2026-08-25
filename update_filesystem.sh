#!/usr/bin/env bash

kubectl delete configmap devvm-azure-go-templates -n crossplane-system
kubectl delete configmap devvm-aws-go-templates -n crossplane-system
kubectl delete configmap k8s-aws-go-create-cluster-templates -n crossplane-system
kubectl delete configmap k8s-aws-go-configure-cluster-templates -n crossplane-system
kubectl delete configmap k8s-azure-go-create-cluster-templates -n crossplane-system
kubectl delete configmap k8s-azure-go-configure-cluster-templates -n crossplane-system
kubectl create configmap k8s-aws-go-create-cluster-templates -n crossplane-system \
--from-file=kubernetescluster/aws/templates/create_cluster/k8s-create-cluster-00-common.tmpl \
--from-file=kubernetescluster/aws/templates/create_cluster/k8s-create-cluster-01-render-network.tmpl \
--from-file=kubernetescluster/aws/templates/create_cluster/k8s-create-cluster-02-render-roles.tmpl \
--from-file=kubernetescluster/aws/templates/create_cluster/k8s-create-cluster-03-render-eks.tmpl \
--from-file=kubernetescluster/aws/templates/create_cluster/k8s-create-cluster-04-render-addons.tmpl \
--from-file=kubernetescluster/aws/templates/create_cluster/k8s-create-cluster-05-render-nodegroups.tmpl
kubectl create configmap k8s-aws-go-configure-cluster-templates -n crossplane-system \
--from-file=kubernetescluster/aws/templates/configure_cluster/k8s-configure-cluster-00-common.tmpl \
--from-file=kubernetescluster/aws/templates/configure_cluster/k8s-configure-cluster-01-helm-provider-config.tmpl \
--from-file=kubernetescluster/aws/templates/configure_cluster/k8s-configure-cluster-02-helm-releases.tmpl
kubectl create configmap k8s-azure-go-create-cluster-templates -n crossplane-system \
--from-file=kubernetescluster/azure/templates/create_cluster/k8s-create-cluster-00-common.tmpl \
--from-file=kubernetescluster/azure/templates/create_cluster/k8s-create-cluster-01-render-network.tmpl \
--from-file=kubernetescluster/azure/templates/create_cluster/k8s-create-cluster-02-render-aks.tmpl
kubectl create configmap k8s-azure-go-configure-cluster-templates -n crossplane-system \
--from-file=kubernetescluster/azure/templates/configure_cluster/k8s-configure-cluster-00-common.tmpl \
--from-file=kubernetescluster/azure/templates/configure_cluster/k8s-configure-cluster-01-helm-provider-config.tmpl \
--from-file=kubernetescluster/azure/templates/configure_cluster/k8s-configure-cluster-02-helm-releases.tmpl
kubectl create configmap devvm-aws-go-templates -n crossplane-system \
--from-file=devvm/aws/templates/devvm-00-common.tmpl \
--from-file=devvm/aws/templates/devvm-01-render-network.tmpl \
--from-file=devvm/aws/templates/devvm-02-render-security-group.tmpl \
--from-file=devvm/aws/templates/devvm-03-render-ec2.tmpl \
--from-file=devvm/aws/templates/devvm-04-render-output.tmpl
kubectl create configmap devvm-azure-go-templates -n crossplane-system \
--from-file=devvm/azure/templates/devvm-00-common.tmpl \
--from-file=devvm/azure/templates/devvm-01-render-shared.tmpl \
--from-file=devvm/azure/templates/devvm-02-render-vm.tmpl \
--from-file=devvm/azure/templates/devvm-03-render-output.tmpl
TARGET_DEPLOY=$(kubectl get deploy -n crossplane-system -o name | grep upbound-function-go-templating)
kubectl scale $TARGET_DEPLOY -n crossplane-system --replicas=0
sleep 2
kubectl scale $TARGET_DEPLOY -n crossplane-system --replicas=1
