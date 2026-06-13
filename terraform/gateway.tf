resource "aws_security_group" "gateway" {
  name        = "${var.project_name}-gateway-sg"
  description = "Gateway na frente da API"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTP publico"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description     = "Gateway acessa API"
    from_port       = var.api_port
    to_port         = var.api_port
    protocol        = "tcp"
    security_groups = [aws_security_group.api.id]
  }

  tags = {
    Name = "${var.project_name}-gateway-sg"
  }
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "gateway" {
  name  = "${var.project_name}-gateway"
  image = docker_image.nginx.image_id

  networks_advanced {
    name    = docker_network.app.name
    aliases = ["gateway"]
  }

  ports {
    internal = 80
    external = var.gateway_port
  }

  upload {
    file = "/etc/nginx/conf.d/default.conf"

    content = <<-EOF
      server {
        listen 80;

        location / {
          resolver 127.0.0.11 ipv6=off;
          set $api http://api:${var.api_port};
          proxy_pass $api;

          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }
      }
    EOF
  }

  depends_on = [
    docker_container.rds,
    aws_instance.api
  ]
}
