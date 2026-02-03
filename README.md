# Inception
42 Inception

A system administration project using Docker to set up a small infrastructure composed of different services. The goal is to virtualize several services using Docker containers, managed by `docker-compose`, to build a complete LEMP stack.

## Overview

This project sets up a multi-container architecture running on a virtual machine. Each service runs in its own dedicated container, and they communicate via a dedicated Docker network.

## Architecture

The infrastructure consists of the following services:

* **NGINX:** The entry point to the infrastructure. It handles HTTPS connections (TLSv1.2/TLSv1.3) and proxies requests to WordPress.
* **WordPress:** The CMS running on PHP-FPM, serving the dynamic content.
* **MariaDB:** The database backend storing WordPress data.
* **Volumes:** Persistent storage for the WordPress database and website files to ensure data survives container restarts.

### Network
All containers are connected via a user-defined Docker network, ensuring isolation and internal communication.
