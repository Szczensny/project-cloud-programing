# cloud-programming

This repository contains the example of deploing the webapplication in AWS enviroment using Elastic Container Service. 

## Building docker image
To run this project docker image is necesary to create and upload to the repository the docker image of the application. Currenty one image is publicly avaliable on:
https://hub.docker.com/r/szczensnypl/cloud-programming

If you want to build it yourself then please use the commands below:
```
docker build -t <<docker hub username>>/<<docker hub repo>>:<<image tag>> .

docker push <<docker hub username>>/<<docker hub repo>>:<<image tag>>
```

In case of usage your own generated image make sure to adjust:

* in ecs_task_definition.tf in line 11 the image path in docker hub

In case of using different framework to serve the webpage in addiction adjust:

* In ecs_service.tf in line 11 container port to one used by your application
* in ecs_task_definition.tf in line 15 & 16 ports used by your application
* in lb.tf in line 48 port used by your application
* in sg_group.tf in line 9 & 11 port used by your application.

## Using terraform

To use tarraform files first you need to have intalled and configured aws cli on your computer
https://aws.amazon.com/cli/
and terraform it self
https://developer.hashicorp.com/terraform

In the example I was using authorization data in the enviromet varialbes in the Makefile.
```
export AWS_ACCESS_KEY_ID=
export AWS_SECRET_ACCESS_KEY=
```

After configuring it you can use simple commands to run the project

```
tf_init -> prepare terraform & download depentencies
tf_plan -> Prepare plan for changes in the infrastructure
tf_apply -> To apply the change in the infrastruture
tf_destroy -> remove all infrastructure.
```
