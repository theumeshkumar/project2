#!/usr/bin/env
docker kill `docker ps | grep -i myphpapp| awk '{ print $1}'` || echo ' no running myphp app'
docker rm `docker ps -a | grep -i myphpapp| awk '{ print $1}'`|| echo ' no stooped myphp app'
docker rmi myphpapp:latest || echo ' no stooped myphp app'
