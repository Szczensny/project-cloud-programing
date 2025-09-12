export AWS_REGION=eu-central-1
export AWS_ACCESS_KEY_ID=
export AWS_SECRET_ACCESS_KEY=


test:
	echo $AWS_SECRET_ACCESS_KEY

tf_init:
	terraform -chdir=tf init

tf_plan:
	terraform -chdir=tf plan

tf_apply:
	terraform -chdir=tf apply -auto-approve

tf_destroy:
	terraform -chdir=tf destroy -auto-approve

tf_g:
	terraform -chdir=tf graph