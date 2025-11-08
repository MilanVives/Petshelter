Create a 3 basic tier app in the MERN stack. 

The app is a simple Pet shelter app, where you can see the pets in the shelter, add one, edit one or remove one. Pet info is very basic and contains a picture of the pet. 

The Node API contains only the very basic CRUD endpoints not protected. 

The goal is to first use this app to create Docker images, then run it with docker compose and then later on with kubernetes. 

This is why the app should use different environments for the app especially for the mongo db connection string, when ran locally, when ran with docker compose and the kubernetes.

With kubernetes we will use secrets and configmap for the mongo url and user and password. 

Also create the Readme.md file with explainations about the project
