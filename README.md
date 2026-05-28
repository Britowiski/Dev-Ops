# Terraform + AWS + Docker Compose 🚀

This is a hands-on project I built to practice Infrastructure as Code (IaC) and cloud automation. The goal here is simple: instead of clicking around the AWS console, I wrote Terraform code to spin up a complete network from scratch and deploy a web server running Docker.

## What this builds

The code provisions a fully isolated network on AWS and boots an EC2 instance. The best part is the `user_data` script: as soon as the machine boots, it automatically installs Docker, creates a `docker-compose.yml` file, and spins up an Nginx container. No manual SSH required.

```text
[ Internet ] ---> [ IGW ] ---> [ VPC ] ---> [ Public Subnet ] ---> [ EC2 + Docker (Nginx) ]
```

## Project Structure

I tried to keep things organized following best practices, splitting the code into different files instead of a giant `main.tf`:

* **`providers.tf`**: Tells Terraform we are using AWS and locks the provider version.
* **`variables.tf`**: Keeps the configuration flexible (like setting the AWS region).
* **`data.tf`**: Dynamically grabs the latest Ubuntu 22.04 AMI ID so we don't have to hardcode it.
* **`main.tf`**: The core file. It handles the VPC, Subnet, Internet Gateway, Route Table, Security Group (opening port 80), and the EC2 instance itself.
* **`outputs.tf`**: Prints out the public IP at the end so we can easily test the site in the browser.

## How to run it yourself

If you want to spin this up on your own AWS account, make sure you have Terraform installed and your AWS CLI configured (`aws configure`).

### 1. Initialize Terraform
Downloads the AWS provider plugins.
```bash
terraform init
```

### 2. Check the plan
See what Terraform is about to create.
```bash
terraform plan
```

### 3. Build it
Apply the code and build the infrastructure.
```bash
terraform apply
```
*(Type `yes` when prompted)*

Once it's done, Terraform will output the public IP of the server. Wait a minute or two for the boot script to finish installing Docker in the background, then open that IP in your browser. You should see the Nginx welcome page!

## Don't forget to clean up 🧹

To avoid getting billed by AWS for resources left running, tear everything down when you're done studying:
```bash
terraform destroy
```
