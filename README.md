# Deploying to Docker Swarm

1. Login to Docker Hub  
   > **`docker login`** (get username and password or personal access token from hub.docker.com)

2. Build the Docker image  
   > **`docker build -t your-dockerhub-username/blog-app:latest .`**  
   *(the `.` means Dockerfile is in the current directory)*

3. Push the image to Docker Hub  
   > **`docker push your-dockerhub-username/blog-app:latest`**

4. Initialize Docker Swarm (only on manager)  
   > **`docker swarm init`**

5. Deploy the stack to Swarm  
   > **`docker stack deploy -c stack.yaml blog-app`**  
   *(you need to copy the `stack.yaml` and `.env` file from local to server, or create it using `nano stack.yaml` inside the home directory and then run this command from the  same directory where stack.yaml is)*

6. Check the services running  
   > **`docker service ls`**

7. Check the logs of blog-server  
   > **`docker service logs blog-app_blog-server`**  
   *(where `blog-app` is the stack name and `blog-server` is the service name)*

8. Access the application on browser  
   > http://server-ip:3001

---

# How to Connect Servers on Swarm Network

1. Get the servers running and SSH into them.

2. Run Docker Swarm init on the server you want to make manager  
   > **`docker swarm init`**

3. After running the above command, you will get a command which you need to run on all other servers (or you can run `docker swarm join-token worker` to get that command again)  
   > **`docker swarm join --token <token> <manager-ip>:2377`**

4. Before that, make sure that your servers have the necessary ports open for Swarm communication:
   - TCP port 2377 for cluster management communications  
   - TCP/UDP port 7946 for communication among nodes  
   - UDP port 4789 for overlay network traffic  
   - (Optional) TCP port 3001 for your app
