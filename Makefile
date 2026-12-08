.PHONY: help cluster-status validate deploy status delete

NAMESPACE := mini-nortelog
KUSTOMIZE_DIR := k8s/overlays/local

help:
	@echo "Comandos disponibles:"
	@echo "  make cluster-status  - Estado del cluster"
	@echo "  make validate        - Validar manifiestos"
	@echo "  make deploy          - Desplegar NorteLog"
	@echo "  make status          - Estado de la aplicacion"
	@echo "  make delete          - Eliminar NorteLog"

cluster-status:
	kubectl get nodes

validate:
	kubectl kustomize $(KUSTOMIZE_DIR)

deploy:
	kubectl apply -k $(KUSTOMIZE_DIR)

status:
	kubectl get all -n $(NAMESPACE)

delete:
	kubectl delete -k $(KUSTOMIZE_DIR)
